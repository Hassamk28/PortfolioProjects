# Device Management

**Role:** Set up and manage the organization's laptops and iPads  
**Tools:** Microsoft Intune, Windows Autopilot, compliance policies  

> Case study for a nonprofit. Policy settings, device counts and account details are left out.

## The problem

Staff work on laptops, and case workers use iPads in the field. With one IT person, setting up each device by hand doesn't scale, and every device needs to end up configured the same way.

## What I built

**Laptops**
- Management through Microsoft Intune.
- Autopilot re-provisioning, so a laptop can be reset and set up for its next user without a manual rebuild.

**iPads for field case workers**
- Automated enrollment, so the iPad comes under management during setup.
- App assignment, so the right apps are installed for the job.
- Compliance policies, so each iPad is checked against the same rules.

```mermaid
flowchart LR
    LAP[Laptop] -->|Autopilot| INT[Microsoft Intune]
    IPAD[iPad] -->|Automated enrollment| INT
    INT --> APPS[Apps assigned]
    INT --> COMP[Compliance checked]
    APPS --> READY[Ready for staff]
    COMP --> READY
```

## Result

Laptops and iPads are managed from one place. Devices follow a repeatable setup process instead of a manual one, which matters when one person supports everyone.

## What I learned

- Test with one device from start to finish before rolling anything out to a group.
- Field staff need the iPad to work the first time they open it, so the setup experience matters as much as the policy.
- Reusing a laptop is much easier when the reset process is planned before you need it.
