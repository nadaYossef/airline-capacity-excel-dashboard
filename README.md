# Airline Capacity vs Demand: an Excel dashboard

**When a US airline route loses passengers, did people stop flying, or did the airline remove seats?**

A manager reacts differently to each answer, so this workbook puts capacity (seats offered) and demand (passengers) side by side for any carrier and any pair of years, and labels each losing route as *demand fell*, *capacity cut* or *both*.

## What it found

Data: US Bureau of Transportation Statistics, T-100 Domestic Segment (All Carriers), scheduled passenger service, years 2019, 2023, 2024, 2025.

| View | Passengers | Seats offered | Load factor | Reading |
|---|---|---|---|---|
| All carriers, 2025 vs 2024 | 845.2M, **-1.3%** | 1,066.5M, **+1.1%** | 79.3%, **-2.0 pts** | airlines added seats while fewer people flew |
| Spirit, 2025 vs 2024 | 28.7M, **-28.1%** | 37.0M, **-23.9%** | 77.5%, **-4.5 pts** | shrank deliberately: its biggest losing routes are capacity cuts |
| Southwest, 2025 vs 2019 | 165.8M, **+2.0%** | 223.2M, **+10.9%** | 74.3%, **-6.4 pts** | passengers held up, but seats grew far faster |

The same airline can look healthy on passengers and weak on load factor. That only shows when capacity and demand are on one screen.

## How to use it

Open `workbook/Airline_Capacity_Dashboard.xlsx` in desktop Excel, go to **Dashboard**, and change the three yellow dropdowns: **Carrier**, **Year**, **Compare with**. Everything recalculates: four KPI cards across the top, two charts on the left, and on the right a load-factor heat map and the ten routes that lost the most passengers, with a reading for each.

## What is inside

- `workbook/`: the finished workbook (7 sheets: README, Dashboard, Calc, Data_Monthly, Data_Routes, Lists, Log)
- `vba/modDashboard.bas`: macros that write one PDF per carrier and recalculate-and-log
- `data_raw/`: the four yearly BTS downloads, exactly as received (zipped CSV)
- `docs/`: KPI definitions, the data problems found, and the rows kept per year

## How it works, in short

- **Data flows one way:** `Data + Lists -> Calc -> Dashboard`. A wrong number has one place to be traced.
- **Why the data is summarised before loading:** one year is about 395,000 rows x 45 columns; four years is 1.7 million, over Excel's 1,048,576-row limit (Excel would cut the extra rows silently). Only scheduled passenger service is kept, impossible rows are dropped, and the rest is summed to 816 monthly rows and 52,482 route rows. Every dropped row is counted in `docs/data_issues.md`.
- **Load factor is a ratio of sums** (`SUM(passengers) / SUM(seats)`), never an average of row ratios, which would let a 10-seat leg count as much as a 150,000-seat route.
- **Typical route = median, not mean.** Passengers per route are heavily skewed (mean about 6x the median in 2019).
- **Ranking without sorting:** a helper column gives each losing route a key (passengers lost plus a tiny row-number tie-breaker); the dashboard reads `LARGE(key, 1..10)`.

## Verified

For four different dropdown combinations, the workbook's passengers, seats and load factor match the same figures computed separately from the data, to the exact passenger (for example all carriers 2025 = 845,241,918). The Dashboard and Calc sheets contain no formula errors.

## Limits (read before quoting a number)

- **Seat-based load factor**, not the mile-based figure airlines publish. Compare it with itself across years and carriers, not with an industry number.
- **Operating carrier, not brand:** regional airlines flying for a major show under their own names. The top 15 carriers by passengers are kept by name; the rest are "Other carriers".
- **Four years only.** 2020-2022 are left out on purpose so pandemic years do not dominate the comparisons.
- **Routes are airport pairs**, not city markets, and are undirected (JFK-LAX = LAX-JFK).
- *Demand fell / capacity cut* is a rule of thumb with adjustable thresholds (sheet `Lists`), not a statistical test. It says what happened, not why.
- **The workbook ships as `.xlsx`.** The macros are in `vba/modDashboard.bas`; to use them, import the module (Alt+F11, File, Import) and save as `.xlsm`.

## Data source

US Bureau of Transportation Statistics, [TranStats](https://www.transtats.bts.gov), table *T-100 Domestic Segment (All Carriers)*. Public US government data. The four yearly downloads (2019, 2023, 2024, 2025) are stored unchanged in `data_raw/`.
