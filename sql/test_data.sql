-- File: test_data.sql | Member A/B/C
-- Chức năng: Đối chiếu dữ liệu mẫu bằng truy vấn chỉ đọc.
-- [S04] Kiểu dữ liệu, khóa và ràng buộc
-- [S07] JOIN, tổng hợp và giao dịch
-- [S09] Bắt lỗi và kiểm thử hồi quy
-- [S09] Bốn truy vấn cuối phải trả về tập rỗng trên dữ liệu mẫu ban đầu.
-- [S04] [S07] Đếm tài khoản và yêu cầu theo nhóm.
SELECT role,COUNT(id) AS accounts FROM users GROUP BY role;
SELECT status,COUNT(id) AS requests FROM bookings GROUP BY status;
-- [S07] [S09] Tìm hai ca chồng lấn bằng self join.
SELECT a.id,b.id FROM time_slots a JOIN time_slots b ON a.id<b.id AND a.starts<b.ends AND b.starts<a.ends;
-- [S07] [S09] Tìm lịch còn hiệu lực trong ca đóng.
SELECT b.id FROM bookings b JOIN resource_availability a USING(resource_id,day,slot_id) WHERE b.reserved=1;
-- [S07] [S09] Kiểm tra phòng lab đã xác nhận có quyết định tương ứng.
SELECT b.id FROM bookings b JOIN resources r ON b.resource_id=r.id JOIN resource_categories c ON r.category_id=c.id
LEFT JOIN approvals a ON a.booking_id=b.id WHERE c.laboratory AND b.status='confirmed' AND a.id IS NULL;
-- [S07] [S09] Đối chiếu người duyệt dữ liệu mẫu với phân công hiện tại.
SELECT b.id FROM bookings b JOIN approvals a ON a.booking_id=b.id JOIN resources r ON r.id=b.resource_id WHERE a.reviewer_id<>r.supervisor_id;
