<#
SANITIZED EXAMPLE. This is not the production script.
All names are made up. It shows the pattern: paginated scan, throttling
retries, CSV log, safe re-runs, and a check after every copy.
Tested with stand-in PnP commands, not against a live tenant.

It copies files and leaves the originals alone. Delete the source only
after you have reviewed the log.

Example (preview first with -WhatIf):
  ./Copy-LibrarySanitized.ps1 -SourceSite https://contoso.sharepoint.com/sites/OldSite `
    -TargetSite https://contoso.sharepoint.com/sites/NewSite `
    -ClientId <your-app-id> -WhatIf
#>
[CmdletBinding(SupportsShouldProcess)]
param(
    [Parameter(Mandatory)] [string] $SourceSite,
    [Parameter(Mandatory)] [string] $TargetSite,
    [Parameter(Mandatory)] [string] $ClientId,
    [string] $Library = 'Shared Documents',
    [string] $ListTitle = 'Documents',
    [string] $LogPath = './copy-log.csv',
    [int] $PageSize = 500,
    [int] $MaxTries = 5
)
$ErrorActionPreference = 'Stop'

# Wait and retry when Microsoft 365 throttles. Any other error stops right away.
function Invoke-WithRetry {
    param([scriptblock] $Action)
    for ($try = 1; $true; $try++) {
        try { return & $Action }
        catch {
            $throttled = $_.Exception.Message -match '429|503|throttl'
            if (-not $throttled -or $try -ge $MaxTries) { throw }
            Start-Sleep -Seconds ([math]::Pow(2, $try))
        }
    }
}

function Write-Log {
    param($Source, $Status, $Detail)
    [pscustomobject]@{
        Time = (Get-Date -Format s); Source = $Source; Status = $Status; Detail = $Detail
    } | Export-Csv -Path $LogPath -Append -NoTypeInformation -WhatIf:$false
}

# Safe re-runs: remember every file that already passed verification.
$done = @{}
if (Test-Path $LogPath) {
    Import-Csv $LogPath | Where-Object Status -eq 'Verified' | ForEach-Object { $done[$_.Source] = $true }
}

$src = Connect-PnPOnline -Url $SourceSite -ClientId $ClientId -Interactive -ReturnConnection
$dst = Connect-PnPOnline -Url $TargetSite -ClientId $ClientId -Interactive -ReturnConnection
$srcRoot = ([uri]$SourceSite).AbsolutePath.TrimEnd('/') + "/$Library"
$dstRoot = ([uri]$TargetSite).AbsolutePath.TrimEnd('/') + "/$Library"

# PageSize reads the library in chunks, so large libraries don't fail.
$items = Invoke-WithRetry {
    Get-PnPListItem -List $ListTitle -PageSize $PageSize -Connection $src
}

foreach ($item in $items) {
    if ("$($item.FileSystemObjectType)" -ne 'File') { continue }   # skip folders
    $from = [string]$item['FileRef']
    if ($done.ContainsKey($from)) { continue }          # finished in an earlier run

    $relative = $from.Substring($srcRoot.Length).TrimStart('/')
    $to = "$dstRoot/$relative"
    if (-not $PSCmdlet.ShouldProcess($from, "Copy to $to")) { continue }

    try {
        $relFolder = $relative -replace '/?[^/]+$', ''
        $folder = "$Library/$relFolder".TrimEnd('/')
        $targetFolder = "$dstRoot/$relFolder".TrimEnd('/')
        Invoke-WithRetry { Resolve-PnPFolder -SiteRelativePath $folder -Connection $dst } | Out-Null
        Invoke-WithRetry {
            Copy-PnPFile -SourceUrl $from -TargetUrl $targetFolder `
                -Overwrite -Force -Connection $src
        } | Out-Null

        # Check that the file arrived. Office files can change size slightly
        # when SharePoint updates their properties, so a size difference is
        # logged for review instead of being called a failure.
        $copy = Invoke-WithRetry { Get-PnPFile -Url $to -AsFileObject -Connection $dst }
        if ($null -eq $copy) { throw 'File not found after copy' }
        if ([long]$copy.Length -eq [long]$item['File_x0020_Size']) { Write-Log $from 'Verified' $to }
        else { Write-Log $from 'Review' "Size differs: $to" }
    }
    catch { Write-Log $from 'Failed' $_.Exception.Message }
}
