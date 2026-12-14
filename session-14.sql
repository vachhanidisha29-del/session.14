USE hrdb;

SELECT
payment_id,
sender_handle,
merchant_category,
amount_inr,
paid_on,

ROW_NUMBER() OVER (
PARTITION BY sender_handle
ORDER BY paid_on DESC, payment_id DESC
) AS payment_no

FROM payments
ORDER BY sender_handle, payment_no;

-- Q2
SELECT
payment_id,
sender_handle,
merchant_category,
amount_inr,

RANK() OVER (
PARTITION BY merchant_category
ORDER BY amount_inr DESC
) AS payment_rank,

DENSE_RANK() OVER (
PARTITION BY merchant_category
ORDER BY amount_inr DESC
) AS dense_payment_rank

FROM payments
ORDER BY merchant_category, amount_inr DESC;

-- Q3
WITH latest_payments AS (
SELECT
sender_handle,
paid_on,
amount_inr,

ROW_NUMBER() OVER (
PARTITION BY sender_handle
ORDER BY paid_on DESC, payment_id DESC
) AS rn

FROM payments
)

SELECT
sender_handle,
paid_on,
amount_inr
FROM latest_payments
WHERE rn = 1
ORDER BY sender_handle;

-- Q4
WITH category_ranking AS (
SELECT
payment_id,
sender_handle,
merchant_category,
amount_inr,
paid_on,

DENSE_RANK() OVER (
PARTITION BY merchant_category
ORDER BY amount_inr DESC
) AS amount_rank

FROM payments
)

SELECT
payment_id,
sender_handle,
merchant_category,
amount_inr,
paid_on,
amount_rank
FROM category_ranking
WHERE amount_rank <= 2
ORDER BY merchant_category, amount_rank, amount_inr DESC;