# Data issues found (checked on the 2019 file; re-checked for each year loaded)

| Issue | Evidence (2019) | Decision |
|---|---|---|
| Too big for one Excel sheet if kept raw | 395,552 rows x 45 columns per year (1,722,686 raw rows for the 4 years loaded; Excel limit 1,048,576) | aggregate before loading |
| Heavy skew | passengers: mean 2,076 vs median 322, p99 20,420, max 86,623 | report medians for "typical route"; never average row ratios |
| Many zero rows | 18.1% of rows have 0 passengers; 12.2% have 0 seats | keep zero rows out of route tables; they are positioning/charter legs |
| Non-passenger classes mixed in | CLASS F carries 818.7M of ~821M passengers; L, G, P are charter/cargo | filter to CLASS = F |
| Impossible rows | 7 rows have passengers but 0 seats; 26 rows have passengers > seats | excluded from load factor, counted in the log |
| No missing values | 0 empty cells in 45 columns | none needed (checked, not assumed) |
| Seat-based, not mile-based load factor | the table has seats and passengers per leg, not seat-miles | our load factor is lower than the industry's published (mile-based) figure; stated on the README, compare only within this workbook |
| Operating carrier, not brand | regional airlines (e.g. SkyWest, Republic, Envoy) appear under their own names | stated on the dashboard; top 15 carriers kept, rest "Other carriers" |
| Newest months missing | BTS withholds last ~3 months for US carriers | "latest complete month" rule |

## Rows kept per year

| Year | Raw rows | Dropped: not scheduled passenger (CLASS != F) | Dropped: zero seats | Dropped: passengers > seats | Kept | Months present |
|---|---|---|---|---|---|---|
| 2019 | 395,552 | 93,983 | 446 | 8 | 301,115 | 1-12 (12 months) |
| 2023 | 427,427 | 106,241 | 842 | 27 | 320,317 | 1-12 (12 months) |
| 2024 | 440,939 | 99,133 | 801 | 29 | 340,976 | 1-12 (12 months) |
| 2025 | 458,768 | 99,570 | 556 | 13 | 358,629 | 1-12 (12 months) |

The kept rows are summed to 816 monthly rows (carrier x year x month) and 52,482 route rows (carrier x airport pair), which are the `Data_Monthly` and `Data_Routes` sheets in the workbook.
