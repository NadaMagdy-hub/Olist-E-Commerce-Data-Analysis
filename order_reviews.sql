-- 1. إعادة إنشاء الجدول بجميع الأعمدة
DROP TABLE IF EXISTS order_reviews;

CREATE TABLE order_reviews (
    review_id VARCHAR(50),
    order_id VARCHAR(50),
    review_score INT NULL,
    review_comment_title TEXT NULL,
    review_comment_message TEXT NULL,
    review_creation_date DATETIME NULL,
    review_answer_timestamp DATETIME NULL,
    response_time_days FLOAT NULL,
    sentiment VARCHAR(50) NULL,
    complaint_reason VARCHAR(255) NULL,
    PRIMARY KEY (review_id, order_id)
) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- 2. رفع الملف الجديد الكامل
LOAD DATA LOCAL INFILE 'C:/Users/m/Downloads/New folder (9)/final_order_reviews_full.csv'
INTO TABLE order_reviews
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ',' 
OPTIONALLY ENCLOSED BY '"'
ESCAPED BY '\\'
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(
    review_id,
    order_id,
    @review_score,
    @review_comment_title,
    @review_comment_message,
    @review_creation_date,
    @review_answer_timestamp,
    @response_time_days,
    @sentiment,
    @complaint_reason
)
SET
    review_score            = NULLIF(TRIM(@review_score), ''),
    review_comment_title    = NULLIF(TRIM(@review_comment_title), ''),
    review_comment_message  = NULLIF(TRIM(@review_comment_message), ''),
    review_creation_date    = NULLIF(TRIM(@review_creation_date), ''),
    review_answer_timestamp = NULLIF(TRIM(@review_answer_timestamp), ''),
    response_time_days      = NULLIF(TRIM(@response_time_days), ''),
    sentiment               = NULLIF(TRIM(@sentiment), ''),
    complaint_reason        = NULLIF(TRIM(@complaint_reason), '');