CREATE TABLE sf_exchange_rates ( date DATETIME, exchange_rate FLOAT, source_currency VARCHAR(10), target_currency VARCHAR(10));

INSERT INTO sf_exchange_rates (date, exchange_rate, source_currency, target_currency) VALUES ('2020-01-01', 1.12, 'EUR', 'USD'), ('2020-01-01', 1.31, 'GBP', 'USD'), ('2020-01-01', 109.56, 'JPY', 'USD'), ('2020-07-01', 1.17, 'EUR', 'USD'), ('2020-07-01', 1.29, 'GBP', 'USD'), ('2020-07-01', 109.66, 'JPY', 'USD'), ('2020-01-01', 0.75, 'AUD', 'USD'), ('2020-07-01', 0.73, 'AUD', 'USD'), ('2020-01-01', 6.98, 'CNY', 'USD'), ('2020-07-01', 7.05, 'CNY', 'USD');


WITH exchange_rate_changes AS (
    SELECT source_currency,
        MAX(CASE WHEN date = '2020-01-01' THEN exchange_rate END) AS rate_jan,
        MAX(CASE WHEN date = '2020-07-01' THEN exchange_rate END) AS rate_july
    FROM sf_exchange_rates
    WHERE target_currency = 'USD'
	AND date IN ('2020-01-01', '2020-07-01')
    GROUP BY source_currency
)
SELECT source_currency,
COALESCE(rate_july, 0) - COALESCE(rate_jan, 0) AS rate_change
FROM exchange_rate_changes
ORDER BY source_currency;