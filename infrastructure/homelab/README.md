# Personal Homelab

**Status:** In progress  
**Tools:** Proxmox VE, Debian, Docker, Home Assistant, Immich, AdGuard Home, Tailscale  

I'm building this at home to learn virtualization and networking by running real services. The first goal is to replace cloud photo storage with a photo server I control.

> Addresses, hostnames and account details are left out on purpose.

## Where it stands

| Piece | Status |
|---|---|
| Proxmox on a repurposed Acer desktop | Running |
| Home Assistant in its own VM | Running |
| Docker VM on Debian | Running |
| Immich for self-hosted photos | Running with test data only |
| AdGuard Home in Docker | Running |
| Tailscale for remote access | Running |
| NAS storage | Planned |
| Jellyfin for media | Planned |
| UniFi router with VLANs | Planned |
| Offsite backup and a tested restore | Planned |

```mermaid
flowchart TD
    REMOTE[Phone or laptop away from home] -->|Tailscale| DOCKER
    subgraph PVE[Proxmox on a repurposed Acer]
        HA[Home Assistant VM]
        subgraph DOCKER[Docker VM on Debian]
            IMM[Immich, test data only]
            DNS[AdGuard Home]
        end
    end
    DOCKER -.->|planned| NAS[NAS storage]
    DOCKER -.->|planned| JELLY[Jellyfin]
```

## Decisions and why

| Decision | Why |
|---|---|
| Proxmox with separate VMs | If one system breaks, the others keep running. I can take a snapshot before a risky change. |
| A full VM for Docker instead of a container | Immich runs more reliably in a full VM. |
| Tailscale for remote access | I can reach my services without opening ports on the router. |
| Test photos only for now | There is no NAS or backup yet, so nothing important goes on it. |

## Next: splitting the network

The home network is flat today. The plan is to split it into four VLANs once the new router is in.

| Network | What lives there | Can reach |
|---|---|---|
| Main | Phones and laptops | Everything it needs to manage |
| Homelab | Servers and storage | Smart home devices, for Home Assistant |
| IoT | Smart home devices | Internet, plus a few specific exceptions |
| Guest | Visitors | Internet only |

## Problems I hit and fixed

| Problem | Cause | Fix |
|---|---|---|
| Proxmox was unreachable after moving the server home | It still had the old network's address and gateway | Set an address and gateway that match the home network |
| Updates failed with a name lookup error | No working DNS server was set | Added DNS servers in Proxmox |
| The Home Assistant VM would not start on the Acer | The VM asked for an AES processor feature the new host did not offer | Changed the VM's CPU type to `host` |

## Result so far

I moved the whole setup from an older Lenovo to the Acer by moving the Proxmox drive. The VMs came with it, so I didn't have to rebuild them.

## What I learned

- Check the address, subnet and gateway first. That explained most of my early connection problems.
- A mirrored drive is not a backup. Real photos stay off this server until a restore test passes.
- Writing down each change and why I made it makes the next fix faster.
