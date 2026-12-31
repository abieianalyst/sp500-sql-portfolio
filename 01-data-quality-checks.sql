-- Data quality checks on the sp500 table
-- One row = one stock (Ticker) on one trading day (Date)

-- Preview the data
SELECT *
FROM sp500
LIMIT 10;

-- Date range covered
SELECT MIN("Date") AS first_date, MAX("Date") AS last_date
FROM sp500;

-- Number of stocks (472)
SELECT COUNT(DISTINCT "Ticker") AS tickers
FROM sp500;

-- Missing values: COUNT(*) counts every row, COUNT(column) skips NULLs
SELECT
    COUNT(*)                     AS total_rows,
    COUNT("Close")               AS close_non_nulls,
    COUNT("Volume")              AS volume_non_nulls,
    COUNT(*) - COUNT("Close")    AS close_nulls,
    COUNT(*) - COUNT("Volume")   AS volume_nulls
FROM sp500;

-- Stocks with the fewest trading days
-- (they joined the market later, or are missing data)
SELECT "Ticker", COUNT(DISTINCT "Date") AS trading_days
FROM sp500
GROUP BY "Ticker"
ORDER BY trading_days
LIMIT 10;
