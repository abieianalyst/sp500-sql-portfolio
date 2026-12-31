-- Aggregation: COUNT, SUM, AVG with GROUP BY

-- Rows per stock
SELECT "Ticker", COUNT(*) AS row_count
FROM sp500
GROUP BY "Ticker"
ORDER BY row_count DESC;

-- Total shares traded across the dataset
SELECT SUM("Volume") AS total_volume
FROM sp500;

-- Average closing price for Apple
SELECT ROUND(AVG("Close")::numeric, 2) AS avg_close
FROM sp500
WHERE "Ticker" = 'AAPL';

-- Average closing price for each stock, highest first
SELECT "Ticker", ROUND(AVG("Close")::numeric, 2) AS avg_close
FROM sp500
GROUP BY "Ticker"
ORDER BY avg_close DESC;
