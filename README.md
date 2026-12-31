# S&P 500 SQL Portfolio

Analysis of 2.7 million rows of S&P 500 stock market data (2000–2026) in PostgreSQL, covering data quality, daily price moves and stock rankings.

**Tools:** PostgreSQL, SQL, Git
**Status:** in progress

## What this project shows

- Data quality checks: missing values, date range and trading days per stock
- Window functions: `LAG`, `LEAD`, `ROW_NUMBER`, `RANK` and running totals
- Common table expressions (CTEs)
- Aggregation with `GROUP BY`

## Query files

| File | Questions it answers |
| --- | --- |
| `01-data-quality-checks.sql` | Is the data complete, and what does it cover? |
| `02-window-functions.sql` | How did prices change from day to day, and how do stocks rank? |
| `03-ctes.sql` | Which stocks jumped more than 5% in a day, and which swung the most? |
| `04-aggregation-analysis.sql` | What is each stock's average price, and how much was traded? |

## Data

472 stocks, from January 3, 2000 to February 2, 2026. Each row is one stock on one trading day. See [the data dictionary](documentation/DATA-DICTIONARY.md) for the 8 columns.

## How to run it

1. Clone or download this repository.
2. Install PostgreSQL.
3. Create a database called `sp500_analysis`.
4. Import the S&P 500 CSV data into a table.
5. Run the files in `queries/` in order.

## Next steps

- Add monthly and yearly trends, joins, query optimization and business insights
- Add Python for visualization and further analysis
- Build a dashboard of the key insights

## About me

I'm Abiei Madol, an Economics and Mathematics major with a Finance minor at Whitman College, graduating in May 2027. I'm looking for data analyst, business analyst and business intelligence roles.

[LinkedIn](https://www.linkedin.com/in/abiei-madol/) | [Tableau](https://public.tableau.com/app/profile/abiei.madol)
