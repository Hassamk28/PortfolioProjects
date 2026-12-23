# 2025 Meal Delivery Analysis

**Role:** Did the analysis  
**Tools:** Python, pandas  
**Period:** Calendar year 2025 (January to December, not the fiscal year)  

> Case study for Meals on Wheels Collin County. No client records or real exports are included. The script in this folder is a sanitized example that makes up its own data.

## The problem

A full year of delivery records is too large and too detailed to read row by row. Turning it into clear totals takes consistent cleaning first.

## What I built

A Python and pandas analysis of **447,923 home-delivered meals across 28+ cities** in calendar year 2025.

```mermaid
flowchart LR
    R[Delivery records] --> C[Clean and standardize] --> G[Group and total] --> CHECK[Check totals against the source] --> S[Summary]
```

[example/analyze_meals_sanitized.py](example/analyze_meals_sanitized.py) shows the general approach on made-up data: standardize city names, total by city and month, then confirm the totals still match the source.

```
pip install pandas
python analyze_meals_sanitized.py
```

## Result

One clear picture of a full year of home-delivered meals, by city, from a process that can be run again.

## What I learned

- Clean the city names before counting. One city spelled two ways looks like two cities.
- Always check the grouped total against the raw total. It catches dropped rows early.
- Put the time period on every number. Calendar year and fiscal year totals are not interchangeable.
