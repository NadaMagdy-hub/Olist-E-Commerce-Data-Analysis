DROP TABLE IF EXISTS order_items;

CREATE TABLE order_items (
    order_id VARCHAR(50),
    order_item_id INT,
    product_id VARCHAR(50),
    seller_id VARCHAR(50),
    shipping_limit_date DATETIME NULL,
    price DECIMAL(12,2) NULL,
    freight_value DECIMAL(12,2) NULL,
    total_item_value DECIMAL(12,2) NULL,
    PRIMARY KEY (order_id, order_item_id)
);

LOAD DATA LOCAL INFILE 'C:/Users/m/Downloads/New folder (9)/cleaned_order_items.csv'
INTO TABLE order_items
FIELDS TERMINATED BY ',' 
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(
    order_id,
    order_item_id,
    product_id,
    seller_id,
    @shipping_limit_date,
    @price,
    @freight_value,
    @total_item_value
)
SET
    shipping_limit_date = NULLIF(TRIM(@shipping_limit_date), ''),
    price               = ROUND(NULLIF(TRIM(@price), ''), 2),
    freight_value       = ROUND(NULLIF(TRIM(@freight_value), ''), 2),
    total_item_value    = ROUND(NULLIF(TRIM(@total_item_value), ''), 2);
    