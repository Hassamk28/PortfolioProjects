# Microsoft 365 and SharePoint Restructuring

**Role:** Planned and carried out the restructure as the sole administrator  
**Tools:** SharePoint Online, Microsoft 365 groups, Entra ID, PnP PowerShell  

> Case study for a nonprofit. Site names, URLs and tenant details are left out. The script in this folder is a sanitized example, not the production version.

## The problem

Files were spread across about 30 legacy SharePoint sites, alongside dozens of Microsoft 365 groups that nobody used anymore. It was hard to know where a file belonged or who should have access to it.

## What I built

- **Department sites in a hub-and-spoke model.** Each department has its own site, connected to a central hub.
- **Permissions through Entra ID security groups.** Access follows group membership instead of being set person by person.
- **A scripted migration.** I moved content from about 30 legacy sites with PnP PowerShell.
- **A cleanup.** I deleted about 52 inactive Microsoft 365 groups.

```mermaid
flowchart LR
    OLD[About 30 legacy sites] --> SCRIPT[PnP PowerShell migration]
    SCRIPT --> A
    SCRIPT --> B
    SCRIPT --> C
    subgraph NEW[New structure]
        HUB[Hub site] --- A[Department site]
        HUB --- B[Department site]
        HUB --- C[Department site]
    end
    SG[Entra ID security groups] -->|permissions| NEW
```

## How the migration stayed safe

| Feature | Why |
|---|---|
| Paginated scans | Reads large libraries in chunks instead of all at once |
| Throttling retries | Waits and tries again when Microsoft 365 slows requests down |
| CSV logging | Leaves a record of what happened to every file |
| Safe re-runs | Skips finished files, so a stopped run can pick up where it left off |
| Post-move verification | Confirms each file arrived before it counts as done |

A short version of this pattern is in [example/Copy-LibrarySanitized.ps1](example/Copy-LibrarySanitized.ps1).

## Result

Each department now has one clear home for its files. Access is managed through groups, and about 52 unused groups are gone.

## What I learned

- Build the new structure first, then move, then delete. Cleaning up first is how files get lost.
- A migration script will get interrupted. Making it safe to run twice matters more than making it fast.
- Group-based permissions take longer to plan, but they make every later staff change simpler.
