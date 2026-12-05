DROP TABLE IF EXISTS orders;

CREATE TABLE orders (
    order_id VARCHAR(50) PRIMARY KEY,
    customer_id VARCHAR(50),
    order_status VARCHAR(30),
    order_purchase_timestamp DATETIME NULL,
    order_approved_at DATETIME NULL,
    order_delivered_carrier_date DATETIME NULL,
    order_delivered_customer_date DATETIME NULL,
    order_estimated_delivery_date DATETIME NULL,
    delivery_status VARCHAR(50) NULL,
    delivery_time_days DECIMAL(10,2) NULL,
    estimated_delivery_time_days INT NULL,
    delivery_delta_days DECIMAL(10,2) NULL,
    is_late TINYINT NULL
);

LOAD DATA LOCAL INFILE 'C:/Users/m/Downloads/New folder (9)/cleaning_orders.csv'
INTO TABLE orders
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(
    order_id,
    customer_id,
    order_status,
    @order_purchase_timestamp,
    @order_approved_at,
    @order_delivered_carrier_date,
    @order_delivered_customer_date,
    @order_estimated_delivery_date,
    delivery_status,
    @delivery_time_days,
    estimated_delivery_time_days,
    @delivery_delta_days,
    is_late
)
SET
    order_purchase_timestamp = NULLIF(TRIM(@order_purchase_timestamp), ''),
    order_approved_at = NULLIF(TRIM(@order_approved_at), ''),
    order_delivered_carrier_date = NULLIF(TRIM(@order_delivered_carrier_date), ''),
    order_delivered_customer_date = NULLIF(TRIM(@order_delivered_customer_date), ''),
    order_estimated_delivery_date = NULLIF(TRIM(@order_estimated_delivery_date), ''),
    delivery_time_days = NULLIF(TRIM(@delivery_time_days), ''),
    delivery_delta_days = NULLIF(TRIM(@delivery_delta_days), '');
    
    SELECT COUNT(*) FROM orders;