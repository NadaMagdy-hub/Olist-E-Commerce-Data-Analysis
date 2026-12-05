-- 1. إيقاف التحقق من المفاتيح الأجنبية لتجنب أخطاء العلاقات
SET FOREIGN_KEY_CHECKS = 0;

-- 2. تفريغ الجداول (مسح البيانات من الجداول المحددة فقط)
TRUNCATE TABLE orders;
TRUNCATE TABLE order_items;
TRUNCATE TABLE order_payments;
TRUNCATE TABLE order_reviews;
TRUNCATE TABLE product_category_name_translation;
TRUNCATE TABLE geolocation;

-- 3. إعادة تفعيل التحقق من المفاتيح الأجنبية
SET FOREIGN_KEY_CHECKS = 1;

-- 1. إيقاف التحقق من المفاتيح الأجنبية لتفادي أخطاء العلاقات أثناء الحذف
SET FOREIGN_KEY_CHECKS = 0;

-- 2. حذف الجداول نهائياً من قاعدة البيانات
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS order_payments;
DROP TABLE IF EXISTS order_reviews;
DROP TABLE IF EXISTS product_category_name_translation;
DROP TABLE IF EXISTS geolocation;

-- 3. إعادة تفعيل التحقق من المفاتيح الأجنبية
SET FOREIGN_KEY_CHECKS = 1;