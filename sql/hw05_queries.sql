-- File: hw05_queries.sql | Member A/B
-- Chức năng: Tham chiếu CRUD danh mục và ca có sẵn.
-- [S05] Truy vấn và cập nhật bản ghi
-- [S07] JOIN, tổng hợp và giao dịch
-- [S07] Chạy trên database QA mới nhập để không ảnh hưởng dữ liệu demo.
START TRANSACTION;
-- [S05] Thử thêm, sửa và xóa danh mục theo ID vừa tạo.
SELECT * FROM resource_categories WHERE active=1 ORDER BY name;
INSERT INTO resource_categories(name) VALUES ('HW05 seminar');
SET @cat=LAST_INSERT_ID();
UPDATE resource_categories SET name='HW05 workshop' WHERE id=@cat;
SELECT name FROM resource_categories WHERE id=@cat;
DELETE FROM resource_categories WHERE id=@cat;
-- [S05] Sắp xếp ca cao điểm và kiểm tra thay đổi cờ peak.
SELECT starts,ends FROM time_slots WHERE peak=1 ORDER BY starts;
INSERT INTO time_slots(starts,ends,peak) VALUES ('21:00','22:00',0);
SET @slot=LAST_INSERT_ID();
UPDATE time_slots SET peak=1 WHERE id=@slot;
SELECT * FROM time_slots WHERE id=@slot;
DELETE FROM time_slots WHERE id=@slot;
-- [S07] Hoàn tác bản ghi thử, bộ đếm ID có thể tăng.
ROLLBACK;
