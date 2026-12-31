-- CTEs (Common Table Expressions): named, temporary result sets

-- Stocks that rose more than 5% in one day, newest first
WITH daily_changes AS (
    SELECT
        "Date",
        "Ticker",
        "Close",
        LAG("Close") OVER (PARTITION BY "Ticker" ORDER BY "Date") AS previous_close,
        ROUND(
            ((("Close" - LAG("Close") OVER (PARTITION BY "Ticker" ORDER BY "Date")) /
              LAG("Close") OVER (PARTITION BY "Ticker" ORDER BY "Date")) * 100)::numeric, 2
        ) AS percent_change
    FROM sp500
)
SELECT "Date", "Ticker", percent_change
FROM daily_changes
WHERE percent_change > 5
ORDER BY "Date" DESC, percent_change DESC
LIMIT 50;

-- Ten biggest price swings (high minus low) on each trading day
-- Ranked by percent, because ranking by dollars favors expensive stocks
WITH daily_stats AS (
    SELECT
        "Date",
        "Ticker",
        ROUND(("High" - "Low")::numeric, 2) AS daily_swing,
        ROUND(((("High" - "Low") / "Close") * 100)::numeric, 2) AS swing_percent,
        ROW_NUMBER() OVER (
            PARTITION BY "Date"
            ORDER BY ("High" - "Low") / "Close" DESC
        ) AS swing_rank
    FROM sp500
)
SELECT "Date", "Ticker", daily_swing, swing_percent, swing_rank
FROM daily_stats
WHERE swing_rank <= 10
ORDER BY "Date" DESC, swing_rank
LIMIT 50;
