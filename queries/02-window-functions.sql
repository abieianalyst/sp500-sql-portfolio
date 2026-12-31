-- Window functions: LAG, LEAD, ROW_NUMBER, RANK and running totals

-- LAG looks back: daily price change for Apple (AAPL)
SELECT
    "Date",
    "Ticker",
    "Close",
    LAG("Close") OVER (PARTITION BY "Ticker" ORDER BY "Date") AS previous_close,
    "Close" - LAG("Close") OVER (PARTITION BY "Ticker" ORDER BY "Date") AS price_change,
    ROUND(
        ((("Close" - LAG("Close") OVER (PARTITION BY "Ticker" ORDER BY "Date")) /
          LAG("Close") OVER (PARTITION BY "Ticker" ORDER BY "Date")) * 100)::numeric, 2
    ) AS percent_change
FROM sp500
WHERE "Ticker" = 'AAPL'
ORDER BY "Date" DESC
LIMIT 30;

-- LEAD looks forward: next day's closing price for Microsoft (MSFT)
SELECT
    "Date",
    "Ticker",
    "Close",
    LEAD("Close") OVER (PARTITION BY "Ticker" ORDER BY "Date") AS next_day_price,
    LEAD("Close") OVER (PARTITION BY "Ticker" ORDER BY "Date") - "Close" AS price_change
FROM sp500
WHERE "Ticker" = 'MSFT'
ORDER BY "Date" DESC
LIMIT 10;

-- Rank stocks by closing price on one date
-- ROW_NUMBER always gives a new number; RANK gives ties the same number
SELECT
    "Date",
    "Ticker",
    "Close",
    ROW_NUMBER() OVER (PARTITION BY "Date" ORDER BY "Close" DESC) AS row_num,
    RANK() OVER (PARTITION BY "Date" ORDER BY "Close" DESC) AS rank_by_close
FROM sp500
WHERE "Date" = '2024-12-20'
ORDER BY "Close" DESC
LIMIT 20;

-- Running total of volume, and days traded so far, for three stocks
SELECT
    "Date",
    "Ticker",
    "Volume",
    SUM("Volume") OVER (PARTITION BY "Ticker" ORDER BY "Date") AS cumulative_volume,
    COUNT(*) OVER (PARTITION BY "Ticker" ORDER BY "Date") AS days_traded
FROM sp500
WHERE "Ticker" IN ('AAPL', 'MSFT', 'GOOGL')
ORDER BY "Ticker", "Date"
LIMIT 50;
