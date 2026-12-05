-- 1. إعادة إنشاء جدول المواقع الجغرافية باستخدام نوع DOUBLE للإحداثيات
DROP TABLE IF EXISTS geolocation;

CREATE TABLE geolocation (
    geolocation_zip_code_prefix INT NOT NULL,
    geolocation_lat DOUBLE NULL,
    geolocation_lng DOUBLE NULL,
    geolocation_city VARCHAR(100) NULL,
    geolocation_state VARCHAR(10) NULL,
    INDEX (geolocation_zip_code_prefix)
) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- 2. رفع البيانات مجدداً بدون أي تحذيرات
LOAD DATA LOCAL INFILE 'C:/Users/m/Downloads/New folder (9)/olist_geolocation_cleaned.csv'
INTO TABLE geolocation
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ',' 
OPTIONALLY ENCLOSED BY '"'
ESCAPED BY '\\'
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(
    geolocation_zip_code_prefix,
    @geolocation_lat,
    @geolocation_lng,
    geolocation_city,
    geolocation_state
)
SET
    geolocation_lat = NULLIF(TRIM(@geolocation_lat), ''),
    geolocation_lng = NULLIF(TRIM(@geolocation_lng), '');