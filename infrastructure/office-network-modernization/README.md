# Office Network and Camera Modernization

**Role:** Planned the project, chose the platform, and installed the core equipment  
**Status:** Live  
**Tools:** UniFi gateway, UniFi PoE switching, UniFi cameras, cellular internet failover  

> Case study for a nonprofit office. Models, counts, locations, addressing and security settings are left out on purpose.

## The problem

The office ran on network and camera gear from several vendors. Each piece had its own way of being managed, and I'm the only IT person. I wanted one system I could run by myself, and equipment that could move with us to a future building.

## What I built

- Chose UniFi as the single platform for the gateway, switching and cameras.
- Staged and set up the equipment before installation, so less had to be worked out on site.
- Installed the gateway and the PoE switch, and cleaned up the network rack.
- Replaced older cameras with UniFi cameras.
- Planned cellular internet failover, which is now live as a backup connection.

```mermaid
flowchart TD
    ISP[Primary internet] --> GW[UniFi gateway]
    CELL[Cellular failover] -.->|backup| GW
    GW --> SW[UniFi PoE switch]
    SW --> DEV[Office devices]
    SW --> CAM[UniFi cameras]
```

## Who did what

| Work | Me | MSP |
|---|---|---|
| Platform choice and planning | Yes | |
| Staging and setup before installation | Yes | |
| Gateway and switch installation | Yes | |
| Rack cleanup | Yes | |
| Camera replacement | Yes | |
| Firewall configuration | | Yes |
| Cable run for one camera | | Yes |

## Result

The gateway, switching and cameras now sit on one platform with one place to manage them, and the office has a cellular backup if the main internet connection goes down. The rack is easier to trace and work on, and the equipment was chosen so it can move to a new building.

## What I learned

- Staging equipment first makes install day calmer. Problems show up on a desk instead of in a live rack.
- PoE simplifies camera work, because one cable carries both power and data.
- It helps to agree early on who owns which piece. I kept the hardware and the plan, and the MSP handled the firewall configuration.
