-- File: schema.sql | Member A/B/C
-- Chức năng: Định nghĩa các quan hệ và ràng buộc InnoDB.
-- [S04] Kiểu dữ liệu, khóa và ràng buộc
-- [S06] Quan hệ và phụ thuộc hàm
-- [S07] JOIN, tổng hợp và giao dịch
-- [S04] Khởi tạo database utf8mb4 mới, không xóa dữ liệu cũ.
CREATE DATABASE campusbook CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE campusbook;
SET time_zone='+07:00';
-- [S04] [S06] Member A — Tài khoản có email duy nhất, mật khẩu dạng hash và vai trò mặc định student.
CREATE TABLE users (
 id int AUTO_INCREMENT PRIMARY KEY,
 created_at timestamp DEFAULT CURRENT_TIMESTAMP,
 updated_at timestamp DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
 name varchar(80) NOT NULL, email varchar(120) NOT NULL UNIQUE, password_hash varchar(255) NOT NULL,
 role enum('student','supervisor','admin') NOT NULL DEFAULT 'student', active boolean NOT NULL DEFAULT 1
) ENGINE=InnoDB;
-- [S04] [S06] Member A — Mỗi loại phòng có tên duy nhất và cờ nhận biết lab.
CREATE TABLE resource_categories (
 id int AUTO_INCREMENT PRIMARY KEY,
 created_at timestamp DEFAULT CURRENT_TIMESTAMP,
 updated_at timestamp DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
 name varchar(80) NOT NULL UNIQUE, laboratory boolean NOT NULL DEFAULT 0, active boolean NOT NULL DEFAULT 1
) ENGINE=InnoDB;
-- [S04] [S06] Member B — Khóa duy nhất category_id giới hạn một quy tắc duyệt cho mỗi loại.
CREATE TABLE booking_policies (
 id int AUTO_INCREMENT PRIMARY KEY,
 created_at timestamp DEFAULT CURRENT_TIMESTAMP,
 updated_at timestamp DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
 category_id int NOT NULL UNIQUE REFERENCES resource_categories(id), requires_review boolean NOT NULL
) ENGINE=InnoDB;
-- [S04] [S06] Member A — Dùng khóa ngoại đến danh mục và người giám sát để tránh lặp thông tin.
CREATE TABLE resources (
 id int AUTO_INCREMENT PRIMARY KEY,
 created_at timestamp DEFAULT CURRENT_TIMESTAMP,
 updated_at timestamp DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
 category_id int NOT NULL REFERENCES resource_categories(id), supervisor_id int REFERENCES users(id),
 name varchar(80) NOT NULL UNIQUE, location varchar(100) NOT NULL, capacity int NOT NULL CHECK(capacity BETWEEN 1 AND 10000),
 description varchar(500) NOT NULL, equipment varchar(255) NOT NULL, active boolean NOT NULL DEFAULT 1
) ENGINE=InnoDB;
-- [S04] [S06] Member A — Mỗi ảnh gắn một phòng, đường dẫn và alt text theo ngữ cảnh.
CREATE TABLE resource_images (
 id int AUTO_INCREMENT PRIMARY KEY,
 created_at timestamp DEFAULT CURRENT_TIMESTAMP,
 updated_at timestamp DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
 resource_id int NOT NULL REFERENCES resources(id), path varchar(120) NOT NULL, alt_text varchar(120) NOT NULL, UNIQUE(resource_id,path)
) ENGINE=InnoDB;
-- [S04] [S06] Member B — Lưu khoảng thời gian dùng chung với giờ bắt đầu nhỏ hơn giờ kết thúc.
CREATE TABLE time_slots (
 id int AUTO_INCREMENT PRIMARY KEY,
 created_at timestamp DEFAULT CURRENT_TIMESTAMP,
 updated_at timestamp DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
 starts time NOT NULL UNIQUE, ends time NOT NULL, peak boolean NOT NULL, active boolean NOT NULL DEFAULT 1,
 CHECK(starts >= '00:00' AND starts < ends AND ends < '24:00')
) ENGINE=InnoDB;
-- [S04] [S06] Member B — Mỗi dòng đóng một ca của một phòng vào ngày cụ thể.
CREATE TABLE resource_availability (
 id int AUTO_INCREMENT PRIMARY KEY,
 created_at timestamp DEFAULT CURRENT_TIMESTAMP,
 updated_at timestamp DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
 resource_id int NOT NULL REFERENCES resources(id), slot_id int NOT NULL REFERENCES time_slots(id), day date NOT NULL, reason varchar(180) NOT NULL, UNIQUE(resource_id,day,slot_id)
) ENGINE=InnoDB;
-- [S04] [S06] [S07] Member B — Liên kết sinh viên, phòng và ca. Khóa reserved bằng NULL khi đã giải phóng.
CREATE TABLE bookings (
 id int AUTO_INCREMENT PRIMARY KEY,
 created_at timestamp DEFAULT CURRENT_TIMESTAMP,
 updated_at timestamp DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
 user_id int NOT NULL REFERENCES users(id), resource_id int NOT NULL REFERENCES resources(id), slot_id int NOT NULL REFERENCES time_slots(id),
 day date NOT NULL, purpose varchar(255) NOT NULL, status enum('pending','confirmed','cancelled','rejected') NOT NULL,
 reserved tinyint AS (IF(status IN ('pending','confirmed'),1,NULL)) STORED,
 UNIQUE(resource_id,day,slot_id,reserved), INDEX(user_id,day,status), INDEX(day,status)
) ENGINE=InnoDB;
-- [S04] [S06] Member C — Mỗi lịch có tối đa một quyết định kèm người duyệt.
CREATE TABLE approvals (
 id int AUTO_INCREMENT PRIMARY KEY,
 created_at timestamp DEFAULT CURRENT_TIMESTAMP,
 updated_at timestamp DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
 booking_id int NOT NULL UNIQUE REFERENCES bookings(id), reviewer_id int NOT NULL REFERENCES users(id), decision enum('confirmed','rejected') NOT NULL, comments varchar(255) NOT NULL
) ENGINE=InnoDB;
-- [S04] [S06] Member C — Lưu người hủy và lý do riêng để bảo toàn lịch sử.
CREATE TABLE cancellations (
 id int AUTO_INCREMENT PRIMARY KEY,
 created_at timestamp DEFAULT CURRENT_TIMESTAMP,
 updated_at timestamp DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
 booking_id int NOT NULL UNIQUE REFERENCES bookings(id), actor_id int NOT NULL REFERENCES users(id), reason varchar(255) NOT NULL
) ENGINE=InnoDB;
-- [S04] [S06] Member C — Lưu kết quả tại thời điểm lập, tách khỏi dữ liệu giao dịch.
CREATE TABLE usage_reports (
 id int AUTO_INCREMENT PRIMARY KEY,
 created_at timestamp DEFAULT CURRENT_TIMESTAMP,
 updated_at timestamp DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
 author_id int NOT NULL REFERENCES users(id), from_day date NOT NULL, to_day date NOT NULL, snapshot json NOT NULL, CHECK(to_day>=from_day)
) ENGINE=InnoDB;
-- [S04] [S06] Member C — Liên kết thông báo với người nhận và lịch tương ứng.
CREATE TABLE notifications (
 id int AUTO_INCREMENT PRIMARY KEY,
 created_at timestamp DEFAULT CURRENT_TIMESTAMP,
 updated_at timestamp DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
 user_id int NOT NULL REFERENCES users(id), booking_id int NOT NULL REFERENCES bookings(id), message varchar(255) NOT NULL, seen boolean NOT NULL DEFAULT 0, INDEX(user_id,seen)
) ENGINE=InnoDB;
