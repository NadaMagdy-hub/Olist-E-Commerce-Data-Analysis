TRUNCATE TABLE olist_db.customers;
USE olist_db;

LOAD DATA LOCAL INFILE 'C:/Users/m/Downloads/New folder (9)/cleaned_customers.csv'
INTO TABLE customers
FIELDS TERMINATED BY ',' 
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES;

