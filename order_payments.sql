DROP TABLE IF EXISTS order_payments;

CREATE TABLE order_payments (
    order_id VARCHAR(50),
    payment_sequential INT,
    payment_type VARCHAR(50),
    payment_installments INT,
    payment_value DECIMAL(12,2) NULL,
    PRIMARY KEY (order_id, payment_sequential)
);

LOAD DATA LOCAL INFILE 'C:/Users/m/Downloads/New folder (9)/cleaned_order_payments.csv'
INTO TABLE order_payments
FIELDS TERMINATED BY ',' 
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(
    order_id,
    payment_sequential,
    payment_type,
    payment_installments,
    @payment_value
)
SET
    payment_value = ROUND(NULLIF(TRIM(@payment_value), ''), 2);