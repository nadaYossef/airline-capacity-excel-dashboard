# KPI definitions (one definition per KPI, used everywhere)

Data: BTS T-100 Domestic Segment (All Carriers). One row = one carrier + origin + destination + aircraft type + service class + month.
Scope used in the dashboard: **CLASS = F** (scheduled passenger service) and **SEATS > 0**.

| KPI | Formula | Why defined this way |
|---|---|---|
| Passengers | `SUM(PASSENGERS)` | people who actually flew |
| Seats offered | `SUM(SEATS)` | capacity the airline put on sale |
| Departures | `SUM(DEPARTURES_PERFORMED)` | flights actually flown (not just scheduled) |
| **Load factor** | `SUM(PASSENGERS) / SUM(SEATS)` | **ratio of sums**, never the average of row ratios (a 10-seat row would count as much as a 150,000-seat row) |
| Seats per departure | `SUM(SEATS) / SUM(DEPARTURES_PERFORMED)` | aircraft size; shows "up-gauging" |
| Passengers per departure | `SUM(PASSENGERS) / SUM(DEPARTURES_PERFORMED)` | demand per flight |
| YoY change | `(this period - same period last year) / same period last year` | same month vs same month, so seasonality cancels out |
| Median route passengers | `MEDIAN` over routes (not rows) | the data is heavily skewed: mean is ~6x the median |

## Latest complete month
BTS withholds the newest ~3 months for US carriers in the combined table. The dashboard shows a "Data through" date and never compares an incomplete month with a full month last year, or it would show a fake collapse.

## Route diagnosis rule (the "why did it drop?" column)
Compare a route in the chosen year with the year before. Thresholds live on the `Lists` sheet so they can be changed.

| Passengers change | Seats change | Reading |
|---|---|---|
| ≤ -5% | between -2% and +inf | **Demand fell** (airline kept the seats) |
| ≤ -5% | ≤ -5% | **Capacity cut** (airline removed seats, so people had fewer options) |
| ≤ -5% | -5% to -2% | **Both** (mild cut plus weaker demand) |
| > -5% | any | not flagged as losing |
