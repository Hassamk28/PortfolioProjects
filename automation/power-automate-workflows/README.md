# Power Automate Workflows

**Role:** Designed and built the workflows  
**Status:** Live  
**Tools:** Power Automate, Microsoft 365, SharePoint, Excel, Jotform  

> Case study for a nonprofit. No form fields, client data, staff data, URLs or flow exports are included.

## The problem

Several routine jobs depended on someone remembering every step: setting up a new employee, closing an account when someone leaves, filing an intake form, and pulling together a morning update. Missed steps are easy when it's all manual.

## What I built

### 1. Onboarding and offboarding

Onboarding handles account provisioning, license assignment and the new employee's welcome documents. Offboarding includes converting the mailbox to a shared mailbox, so the team keeps access to it.

```mermaid
flowchart LR
    subgraph ON[Onboarding]
        N[New employee] --> A[Create account] --> L[Assign license] --> D[Prepare welcome documents]
    end
    subgraph OFF[Offboarding]
        X[Employee leaves] --> S[Convert to shared mailbox]
    end
```

### 2. Client intake

A submitted form becomes a filed document and a tracking row, with no retyping.

```mermaid
flowchart LR
    J[Jotform submission] --> H[HTTP trigger] --> API[API call]
    API --> PDF[PDF filed in SharePoint]
    API --> ROW[Row logged in Excel]
```

### 3. Daily morning briefing

A scheduled flow prepares a briefing for the CEO every morning.

## Result

These jobs now follow the same steps each time. Intake forms are filed and logged without anyone copying information by hand.

## What I learned

- Write out the manual process before building the flow. The gaps show up on paper first.
- Offboarding deserves as much care as onboarding, because a missed step there is harder to notice.
- Keep each flow small enough that someone else could follow it.
