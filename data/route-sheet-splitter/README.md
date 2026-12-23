# Route Sheet Splitter

**Role:** Wrote the script  
**Tools:** Python, pypdf  

> Case study for Meals on Wheels Collin County. Real route sheets contain private information, so none are shown here. The script in this folder is a sanitized example that makes its own fake PDF.

## The problem

Drivers need only their own route sheet. Splitting a combined PDF by hand for 91 routes is slow, and it's easy to put a page in the wrong file.

## What I built

A Python script that splits route sheets into separate files, covering **91 routes**.

```mermaid
flowchart LR
    P[Combined PDF] --> T[Read the route on each page] --> G[Group pages by route] --> F[One PDF per route] --> C[Check the page count]
```

[example/split_routes_sanitized.py](example/split_routes_sanitized.py) shows the general approach on a made-up PDF.

```
pip install pypdf reportlab
python split_routes_sanitized.py
```

## Result

Route sheets for 91 routes are split by a script instead of by hand.

## What I learned

- Stop when a page can't be matched to a route. A missing page is worse than an error message.
- Count the pages going in and coming out. It's a simple check that catches most mistakes.
- Small scripts like this one can save more daily effort than a big project.
