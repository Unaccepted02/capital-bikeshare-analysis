# Capital Bikeshare | Who rides on working days?

In 2012, Washington, DC recorded **1,619 casual rentals per day on weekends and holidays**, compared with **740 on working days**. Registered riders showed the opposite pattern. A single average for the whole system hides that difference.

![Daily rentals split by rider type and year. Registered rentals were higher on working days and casual rentals were higher on weekends and holidays in both years.](results/demand.png)

## What the numbers suggest

- **Plan by rider type.** In 2012, total rentals averaged 8.6% more on working days, while casual rentals were 2.19 times as high on weekends and holidays. Test separate day-type baselines before using an overall daily average for planning.
- **Account for growth.** Daily rentals rose from 3,406 in 2011 to 5,600 in 2012, a 64.4% increase. Comparing day types within each year keeps that growth from obscuring the pattern.
- **Treat rare weather cautiously.** Weather code 3 averaged 1,803 rentals across only 21 days. Code 1 averaged 4,877 across 463 days. Season and year could explain part of this difference.

The data cover 731 consecutive days and 3,292,679 rentals. Each row represents one day. Rentals can include repeat trips by the same person. Station-level inventory and hourly trip data would be needed to recommend where and when to move bikes.

## Reproduce the analysis

Run these commands from the repository root with R 4.4.1 or a compatible version. Only standard R packages are needed.

~~~sh
Rscript --vanilla tests.R
Rscript --vanilla analysis.R
~~~

[Validation](validate.R) checks all 16 fields for missing values, verifies the daily calendar and category codes, checks normalised measurements and reconciles casual plus registered rentals against the total. [Tests](tests.R) also challenge those checks with six deliberately corrupted copies of the input.

[Analysis](analysis.R) divides rental totals by the observed days in each group. Working days exclude weekends and holidays. The two rider counts sum to the target, so using them as predictors of same-day totals would leak the answer.

| Output | Question |
| --- | --- |
| [Annual](results/annual.csv) | How quickly did average daily demand grow? |
| [Monthly](results/monthly.csv) | How did demand vary over 24 months? |
| [Rider segments](results/segments.csv) | How did the rider mix differ by day type? |
| [Weather](results/weather.csv) | How much evidence supports each weather comparison? |

## Data credit

Hadi Fanaee-T (2013), [Bike Sharing](https://doi.org/10.24432/C5W894), UCI Machine Learning Repository. The daily data in [day.csv](data/day.csv) are distributed under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). The summaries and chart are derived from the daily data. See the [dataset documentation](https://archive.ics.uci.edu/dataset/275/bike+sharing+dataset) for definitions and weather codes.
