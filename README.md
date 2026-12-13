# The Skool – MYH decisions 2025

In this lab I used SQL and DuckDB to look at which YH programs MYH approved and rejected in the 2025 application round. The idea is to help The Skool figure out what to apply for next time, mainly within Data/IT.

The data comes from [MYH](https://www.myh.se/yrkeshogskolan/resultat-ansokningsomgangar/resultat-for-program) (Tabell 3, 1184 applications).

## How to run

```bash
duckdb the_skool.duckdb < sql/00_load_data.sql
```

Then run any file in `sql/01_eda/` (task 1) or `sql/02_datadrivna_beslut/` (task 2) the same way.

## What I found

Data/IT is a tough field to get approved in. It had 220 applications but only 31 were approved, about 14 % compared to 39 % overall.

![Applications per field](images/1a_per_omrade.png)
![Approved per field](images/1b_beviljade.png)

Most Data/IT programs are on-site. Only about a quarter are remote, which is low compared to most other fields.

![Remote vs on-site](images/1h_distans_bunden.png)

Putting "AI" in the program name doesn't seem to help. Only 2 of 48 AI programs were approved, compared to about 40 % for everything else. I used regex here to match "AI" as a whole word.

![AI programs](images/2_01_ai.png)

Nackademin is the biggest player in Data/IT, with 525 approved seats. That's more than twice as many as anyone else. I used a window function to rank the top 3 providers in each field.

![Top 3 providers](images/2_02_topp3.png)

There are 13 counties where MYH approved programs but nothing in Data/IT, for example Jönköping, Uppsala and Örebro. That could be where The Skool has a chance. I found these with `EXCEPT`.

![Counties without Data/IT](images/2_03_lan.png)

## Good to know

The data only covers the 2025 round, so there might be older Data/IT programs still running in those counties. I also left out "Flera kommuner" when looking at counties, since it isn't a county.

## Presentation

Slides: 
Video: