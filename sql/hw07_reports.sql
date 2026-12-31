-- File: hw07_reports.sql | Member B/C
-- Chức năng: Đối chiếu báo cáo và kiểm tra quy tắc giữ chỗ.
-- [S07] JOIN, tổng hợp và giao dịch
-- [S09] Bắt lỗi và kiểm thử hồi quy
START TRANSACTION READ ONLY;
SET @week=CURDATE()-INTERVAL WEEKDAY(CURDATE()) DAY;
-- [S07] Đặt điều kiện confirmed trong ON để giữ phòng chưa đặt.
SELECT r.name,c.name category,COUNT(b.id) confirmed
FROM resources r JOIN resource_categories c ON c.id=r.category_id
LEFT JOIN bookings b ON b.resource_id=r.id AND b.status='confirmed'
 AND b.day>=@week AND b.day<@week+INTERVAL 7 DAY
GROUP BY r.id,r.name,c.name ORDER BY confirmed DESC;
-- [S07] Dùng HAVING sau GROUP BY để tìm phòng chưa có yêu cầu.
SELECT r.name,COUNT(b.id) requests FROM resources r
LEFT JOIN bookings b ON b.resource_id=r.id GROUP BY r.id,r.name HAVING COUNT(b.id)=0;
-- [S07] [S09] Tìm nhóm phòng, ngày và ca có nhiều lịch hiệu lực.
SELECT resource_id,day,slot_id,COUNT(id) duplicates FROM bookings
WHERE reserved=1 GROUP BY resource_id,day,slot_id HAVING COUNT(id)>1;
-- [S07] [S09] Phát hiện sinh viên vượt hạn mức trong cùng tuần.
SELECT YEARWEEK(b.day,3) week_id,u.name,COUNT(b.id) peak_used
FROM bookings b JOIN users u ON u.id=b.user_id JOIN time_slots t ON t.id=b.slot_id
WHERE t.peak AND b.reserved=1 GROUP BY week_id,u.id,u.name HAVING peak_used>2;
COMMIT;
