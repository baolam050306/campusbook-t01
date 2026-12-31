-- File: seed.sql | Member A/B/C
-- Chức năng: Nạp dữ liệu minh họa theo tuần hiện tại.
-- [S04] Kiểu dữ liệu, khóa và ràng buộc
-- [S05] Truy vấn và cập nhật bản ghi
-- [S07] JOIN, tổng hợp và giao dịch
USE campusbook;
SET time_zone='+07:00';
-- [S04] [S07] Gom các lần ghi dữ liệu mẫu vào cùng giao dịch.
START TRANSACTION;
SET @pw='$2y$12$Mudtg2lp/wKvrxEJeaGUH.V3.CfDCIKAiR0RGr4q8ckTnr04yGX9O';
-- [S04] [S05] Member A — Tài khoản có email duy nhất, mật khẩu dạng hash và vai trò mặc định student.
INSERT INTO users(name,email,password_hash,role) VALUES
('Linh Nguyen','student1@campus.test',@pw,'student'),
('Minh Tran','student2@campus.test',@pw,'student'),
('An Pham','student3@campus.test',@pw,'student'),
('Nhi Le','student4@campus.test',@pw,'student'),
('Mai Vu','student5@campus.test',@pw,'student'),
('Anh Do','student6@campus.test',@pw,'student'),
('Quang Ly','student7@campus.test',@pw,'student'),
('Hoa Ngo','student8@campus.test',@pw,'student'),
('Huy Dao','student9@campus.test',@pw,'student'),
('Thi Dang','student10@campus.test',@pw,'student'),
('Han Bui','student11@campus.test',@pw,'student'),
('Vi Le','student12@campus.test',@pw,'student'),
('Trang Phan','student13@campus.test',@pw,'student'),
('Ha Lam','student14@campus.test',@pw,'student'),
('Son Vu','student15@campus.test',@pw,'student'),
('Dr Kim Le','supervisor1@campus.test',@pw,'supervisor'),
('Dr Thanh Pham','supervisor2@campus.test',@pw,'supervisor'),
('Dr Van Tran','supervisor3@campus.test',@pw,'supervisor'),
('Alex Nguyen','admin1@campus.test',@pw,'admin'),
('Sam Do','admin2@campus.test',@pw,'admin');
-- [S04] [S05] Member A — Mỗi loại phòng có tên duy nhất và cờ nhận biết lab.
INSERT INTO resource_categories(name,laboratory) VALUES ('Study Rooms',0),('Specialized Laboratories',1),('Sports Courts',0),('Media Studios',0);
-- [S04] [S05] Member B — Khóa duy nhất category_id giới hạn một quy tắc duyệt cho mỗi loại.
INSERT INTO booking_policies(category_id,requires_review) VALUES (1,0),(2,1),(3,0),(4,0);
-- [S04] [S05] Member A — Dùng khóa ngoại đến danh mục và người giám sát để tránh lặp thông tin.
INSERT INTO resources(category_id,supervisor_id,name,location,capacity,description,equipment) VALUES
(1,18,'Atlas Commons','Library · 101',8,'Quiet space for tutorials and group projects.','Display, whiteboard, Wi-Fi'),
(1,16,'Cedar Seminar Room','Library · 102',12,'Quiet space for tutorials and group projects.','Display, whiteboard, Wi-Fi'),
(1,17,'North Reading Room','Library · 103',6,'Quiet space for tutorials and group projects.','Display, whiteboard, Wi-Fi'),
(1,18,'Meridian Library','Library · 104',24,'Quiet space for tutorials and group projects.','Display, whiteboard, Wi-Fi'),
(2,16,'Molecular Lab','Science Hall · 105',16,'Supervised workspace for practical coursework. Bring your safety kit.','Lab benches, microscopes, sinks'),
(2,17,'Bioengineering Lab','Science Hall · 106',12,'Supervised workspace for practical coursework. Bring your safety kit.','Lab benches, microscopes, sinks'),
(2,18,'Life Sciences Lab','Science Hall · 107',18,'Supervised workspace for practical coursework. Bring your safety kit.','Lab benches, microscopes, sinks'),
(2,16,'Chemistry Lab','Science Hall · 108',14,'Supervised workspace for practical coursework. Bring your safety kit.','Lab benches, microscopes, sinks'),
(3,17,'West Basketball Court','Athletics Park · 109',10,'Outdoor training and team practice space.','Changing rooms, lockers'),
(3,18,'Garden Tennis Court','Athletics Park · 110',4,'Outdoor training and team practice space.','Changing rooms, lockers'),
(3,16,'University Pitch','Athletics Park · 111',22,'Outdoor training and team practice space.','Changing rooms, lockers'),
(3,17,'East Football Field','Athletics Park · 112',14,'Outdoor training and team practice space.','Changing rooms, lockers'),
(4,18,'Spectrum Studio','Arts Centre · 113',5,'Acoustically treated space for production workshops.','Headphones, mixer, workstations'),
(4,16,'Harmony Studio','Arts Centre · 114',6,'Acoustically treated space for production workshops.','Headphones, mixer, workstations'),
(4,17,'Radio Booth','Arts Centre · 115',3,'Acoustically treated space for production workshops.','Headphones, mixer, workstations'),
(4,18,'Design Suite','Arts Centre · 116',12,'Acoustically treated space for production workshops.','Headphones, mixer, workstations');
-- [S04] [S05] Member A — Mỗi ảnh gắn một phòng, đường dẫn và alt text theo ngữ cảnh.
INSERT INTO resource_images(resource_id,path,alt_text) VALUES
(1,'1.jpg','Atlas Commons facility illustration'),
(2,'2.jpg','Cedar Seminar Room facility illustration'),
(3,'3.jpg','North Reading Room facility illustration'),
(4,'4.jpg','Meridian Library facility illustration'),
(5,'5.jpg','Molecular Lab facility illustration'),
(6,'8.jpg','Bioengineering Lab facility illustration'),
(7,'5.jpg','Life Sciences Lab facility illustration'),
(8,'8.jpg','Chemistry Lab facility illustration'),
(9,'9.jpg','West Basketball Court facility illustration'),
(10,'10.jpg','Garden Tennis Court facility illustration'),
(11,'11.jpg','University Pitch facility illustration'),
(12,'12.jpg','East Football Field facility illustration'),
(13,'13.jpg','Spectrum Studio facility illustration'),
(14,'14.jpg','Harmony Studio facility illustration'),
(15,'15.jpg','Radio Booth facility illustration'),
(16,'16.jpg','Design Suite facility illustration');
-- [S04] [S05] Member B — Lưu khoảng thời gian dùng chung với giờ bắt đầu nhỏ hơn giờ kết thúc.
INSERT INTO time_slots(starts,ends,peak) VALUES
('8:00','9:00',0),
('9:00','10:00',0),
('10:00','11:00',1),
('11:00','12:00',1),
('12:00','13:00',0),
('13:00','14:00',0),
('14:00','15:00',0),
('15:00','16:00',1),
('16:00','17:00',1),
('17:00','18:00',1),
('18:00','19:00',0),
('19:00','20:00',0);
-- [S04] Tính thứ Hai của tuần nhập để tạo lịch mẫu tương đối.
SET @mon=CURDATE()-INTERVAL WEEKDAY(CURDATE()) DAY;
-- [S04] [S05] Member B — Mỗi dòng đóng một ca của một phòng vào ngày cụ thể.
INSERT INTO resource_availability(resource_id,slot_id,day,reason) VALUES (1,2,CURDATE()+INTERVAL 1 DAY,'Maintenance');
-- [S04] [S05] Member B — Liên kết sinh viên, phòng và ca. Khóa reserved bằng NULL khi đã giải phóng.
INSERT INTO bookings(user_id,resource_id,slot_id,day,purpose,status) VALUES
(1,1,3,@mon+INTERVAL -4 DAY,'Exam preparation','confirmed'),
(2,2,3,@mon+INTERVAL -3 DAY,'Exam preparation','confirmed'),
(3,3,3,@mon+INTERVAL -5 DAY,'Exam preparation','confirmed'),
(4,4,3,@mon+INTERVAL -4 DAY,'Exam preparation','confirmed'),
(5,5,3,@mon+INTERVAL -3 DAY,'Practical assignment','confirmed'),
(6,6,3,@mon+INTERVAL -5 DAY,'Practical assignment','confirmed'),
(7,7,3,@mon+INTERVAL -4 DAY,'Practical assignment','confirmed'),
(8,8,3,@mon+INTERVAL -3 DAY,'Practical assignment','confirmed'),
(9,9,3,@mon+INTERVAL -5 DAY,'Team training','confirmed'),
(10,10,3,@mon+INTERVAL -4 DAY,'Team training','confirmed'),
(11,11,3,@mon+INTERVAL -3 DAY,'Team training','confirmed'),
(12,12,3,@mon+INTERVAL -5 DAY,'Team training','cancelled'),
(13,13,3,@mon+INTERVAL -4 DAY,'Podcast project','confirmed'),
(14,14,3,@mon+INTERVAL -3 DAY,'Podcast project','confirmed'),
(1,1,1,@mon+INTERVAL -1 DAY,'Exam preparation','confirmed'),
(2,2,1,@mon+INTERVAL 0 DAY,'Exam preparation','confirmed'),
(3,3,1,@mon+INTERVAL -2 DAY,'Exam preparation','confirmed'),
(4,4,1,@mon+INTERVAL -1 DAY,'Exam preparation','confirmed'),
(5,5,1,@mon+INTERVAL 0 DAY,'Practical assignment','rejected'),
(6,6,1,@mon+INTERVAL -2 DAY,'Practical assignment','rejected'),
(7,7,1,@mon+INTERVAL -1 DAY,'Practical assignment','rejected'),
(8,8,1,@mon+INTERVAL 0 DAY,'Practical assignment','rejected'),
(9,9,1,@mon+INTERVAL -2 DAY,'Team training','confirmed'),
(10,10,1,@mon+INTERVAL -1 DAY,'Team training','confirmed'),
(11,11,1,@mon+INTERVAL 0 DAY,'Team training','confirmed'),
(12,12,1,@mon+INTERVAL -2 DAY,'Team training','cancelled'),
(13,13,1,@mon+INTERVAL -1 DAY,'Podcast project','confirmed'),
(14,14,1,@mon+INTERVAL 0 DAY,'Podcast project','confirmed'),
(1,1,8,@mon+INTERVAL 3 DAY,'Exam preparation','confirmed'),
(2,2,8,@mon+INTERVAL 4 DAY,'Exam preparation','confirmed'),
(3,3,8,@mon+INTERVAL 2 DAY,'Exam preparation','confirmed'),
(4,4,8,@mon+INTERVAL 3 DAY,'Exam preparation','confirmed'),
(5,5,8,@mon+INTERVAL 4 DAY,'Practical assignment','confirmed'),
(6,6,8,@mon+INTERVAL 2 DAY,'Practical assignment','confirmed'),
(7,7,8,@mon+INTERVAL 3 DAY,'Practical assignment','confirmed'),
(8,8,8,@mon+INTERVAL 4 DAY,'Practical assignment','confirmed'),
(9,9,8,@mon+INTERVAL 2 DAY,'Team training','confirmed'),
(10,10,8,@mon+INTERVAL 3 DAY,'Team training','confirmed'),
(11,11,8,@mon+INTERVAL 4 DAY,'Team training','confirmed'),
(12,12,8,@mon+INTERVAL 2 DAY,'Team training','cancelled'),
(13,13,8,@mon+INTERVAL 3 DAY,'Podcast project','confirmed'),
(14,14,8,@mon+INTERVAL 4 DAY,'Podcast project','confirmed'),
(1,1,5,@mon+INTERVAL 9 DAY,'Exam preparation','confirmed'),
(2,2,5,@mon+INTERVAL 10 DAY,'Exam preparation','confirmed'),
(3,3,5,@mon+INTERVAL 8 DAY,'Exam preparation','confirmed'),
(4,4,5,@mon+INTERVAL 9 DAY,'Exam preparation','confirmed'),
(1,5,5,@mon+INTERVAL 10 DAY,'Practical assignment','pending'),
(6,6,5,@mon+INTERVAL 8 DAY,'Practical assignment','pending'),
(7,7,5,@mon+INTERVAL 9 DAY,'Practical assignment','pending'),
(8,8,5,@mon+INTERVAL 10 DAY,'Practical assignment','pending'),
(9,9,5,@mon+INTERVAL 8 DAY,'Team training','confirmed'),
(10,10,5,@mon+INTERVAL 9 DAY,'Team training','confirmed'),
(11,11,5,@mon+INTERVAL 10 DAY,'Team training','confirmed'),
(12,12,5,@mon+INTERVAL 8 DAY,'Team training','cancelled'),
(13,13,5,@mon+INTERVAL 9 DAY,'Podcast project','confirmed'),
(14,14,5,@mon+INTERVAL 10 DAY,'Podcast project','confirmed');
-- [S04] [S05] Member C — Mỗi lịch có tối đa một quyết định kèm người duyệt.
INSERT INTO approvals(booking_id,reviewer_id,decision,comments) SELECT b.id,r.supervisor_id,b.status,IF(b.status='confirmed','Safety induction completed','Training certificate required') FROM bookings b JOIN resources r ON r.id=b.resource_id WHERE r.category_id=2 AND b.status IN ('rejected','confirmed');
-- [S04] [S05] Member C — Lưu người hủy và lý do riêng để bảo toàn lịch sử.
INSERT INTO cancellations(booking_id,actor_id,reason) SELECT id,user_id,'Class rescheduled' FROM bookings WHERE status='cancelled';
-- [S04] [S05] Member C — Liên kết thông báo với người nhận và lịch tương ứng.
INSERT INTO notifications(user_id,booking_id,message) SELECT IF(status='pending',supervisor_id,user_id),b.id,concat(r.name,' · ',status) FROM bookings b JOIN resources r ON r.id=b.resource_id;
COMMIT;
