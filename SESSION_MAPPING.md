# CampusBook · T01 · Session Code Mapping

Mở thư mục CampusBook trong VS Code. Nhấn **Ctrl + Shift + F**, tắt Regex và gõ `[S07]` để tìm nhãn nguyên văn. Để chỉ tìm phần triển khai, nhập `index.php,app/**,config/**,sql/**,public/assets/app.js,public/assets/style.css,tests/**` vào Files to include. S08 chỉ có hồ sơ ôn tập.

Phân công A/B/C là đề xuất theo [quyền sở hữu bảng](docs/database/table-ownership.md). Chữ ghép chỉ phần dùng chung. Khi sửa chức năng, cập nhật comment, đoạn trích, liên kết và bảng tra cứu cùng lần sửa. Giữ tiếng Anh trên UI. Không sửa thư viện vendor. Các ví dụ S02 và S03 đều lấy từ CampusBook.

## PART 1 – SESSION OVERVIEW

| Session | Topic | Kiến thức | Chức năng trong project | File liên quan | Member phụ trách |
|---|---|---|---|---|---|
| [S01] | PHP Environment & Introduction | Khởi tạo PHP và cấu hình Apache | Khởi động localhost | [index.php](index.php), [.htaccess](.htaccess) | A/B/C |
| [S02] | PHP Arrays & Read | Duyệt mảng và hiển thị dữ liệu | Danh sách phòng, danh mục và lịch | [spaces.php](app/Views/spaces.php), [Pages.php](app/Controllers/Pages.php) | A/B |
| [S03] | HTML Forms & POST | Nhận và xử lý biểu mẫu | Đăng ký, đăng nhập và gửi yêu cầu | [layout.php](app/Views/layout.php), [Pages.php](app/Controllers/Pages.php) | A/B |
| [S04] | MySQL Database Design | Kiểu dữ liệu, khóa và ràng buộc | Khởi tạo dữ liệu và metadata ảnh | [schema.sql](sql/schema.sql), [seed.sql](sql/seed.sql) | A/B/C |
| [S05] | Basic SQL & CRUD | Truy vấn và cập nhật bản ghi | Thêm, xem, sửa và ngừng sử dụng phòng | [Admin.php](app/Controllers/Admin.php), [admin.php](app/Views/admin.php) | A/B |
| [S06] | ERD & Normalization | Quan hệ và phụ thuộc hàm | Quan hệ bảng và 3NF | [schema.sql](sql/schema.sql), [erd.mmd](docs/database/erd.mmd) | A/B/C |
| [S07] | Advanced SQL & Transactions | JOIN, tổng hợp và giao dịch | Chống trùng, hạn mức và công suất | [Booking.php](app/Services/Booking.php), [Database.php](app/Repositories/Database.php) | B/C |
| [S08] | Midterm Review | Đối chiếu phạm vi S01–S07 | Ôn tập và checkpoint giữa kỳ | [S08.md](docs/evidence/S08.md), [erd.md](docs/database/erd.md) | A/B/C |
| [S09] | Debugging & Error Handling | Bắt lỗi và kiểm thử hồi quy | Lỗi giao dịch và thông báo | [Database.php](app/Repositories/Database.php), [index.php](index.php) | A/B/C |
| [S10] | PHP PDO & MySQL | Gắn tham số và đọc kết quả | Từ form đến database và HTML | [Database.php](app/Repositories/Database.php), [Booking.php](app/Services/Booking.php) | A/B/C |
| [S11] | Architecture & Refactoring | Tách trách nhiệm theo MVC | Điều phối MVC và DAO | [index.php](index.php), [Pages.php](app/Controllers/Pages.php) | A/B/C |
| [S12] | Full CRUD & Accessible Media | Quản trị và giao diện dễ tiếp cận | Quản trị, ảnh và responsive | [Admin.php](app/Controllers/Admin.php), [admin.php](app/Views/admin.php) | A/B/C |
| [S13] | Authentication & Authorization | Phiên, vai trò và quyền trên bản ghi | Đăng nhập, đăng xuất và phân quyền | [Auth.php](app/Controllers/Auth.php), [index.php](index.php) | A/B/C |
| [S14] | Web Security | Kiểm tra đầu vào và bảo vệ dữ liệu | Bảo vệ POST và dữ liệu đầu ra | [index.php](index.php), [Auth.php](app/Controllers/Auth.php) | A/B/C |
| [S15] | AJAX & Final Integration | Cập nhật bất đồng bộ và phát hành | Lịch động, kiểm thử và ZIP | [app.js](public/assets/app.js), [Pages.php](app/Controllers/Pages.php) | A/B/C |

## PART 2 – DETAILED CODE MAPPING

Ứng dụng dùng PHP thủ tục. Các hàm có tên dưới đây là hàm độc lập, không có class Controller hay Model tự định nghĩa. PDO và PDOStatement là class có sẵn của PHP. SQL, CSS, Apache và các template cũng có khối lệnh trực tiếp. Trong kiểm thử, Client là class Python mô phỏng người dùng. Các đoạn trích ngắn bên dưới dùng để tìm trong tệp, không chạy riêng.

### [S01] PHP Environment & Introduction · Khởi động localhost

**Member A/B/C** · Khởi tạo PHP và cấu hình Apache

- **Tệp** — [index.php](index.php), [.htaccess](.htaccess), [database.example.php](config/database.example.php)
- **Hàm và khối lệnh** — session_start(), date_default_timezone_set()
- **Class** — Không có class ứng dụng riêng cho phần này.

```php
date_default_timezone_set('Asia/Ho_Chi_Minh');
```

Apache đọc quy tắc truy cập. index.php đặt múi giờ dùng khi xác định ngày và tuần đặt. DSN máy thật nằm ngoài ZIP.

**Tự kiểm tra** — Mở http://localhost/CampusBook/ và kiểm tra trang đăng nhập. Truy cập /CampusBook/sql/schema.sql phải trả 403.

### [S02] PHP Arrays & Read · Danh sách phòng, danh mục và lịch

**Member A/B** · Duyệt mảng và hiển thị dữ liệu

- **Tệp** — [spaces.php](app/Views/spaces.php), [Pages.php](app/Controllers/Pages.php), [activity.php](app/Views/activity.php), [Admin.php](app/Controllers/Admin.php)
- **Hàm và khối lệnh** — paginate(), dropdown(), optionsFor()
- **Class** — Không có class ứng dụng riêng cho phần này.

```php
foreach(paginate($filtered) as $r):
```

Sau khi lọc mảng, paginate cắt phần của trang hiện tại. foreach tạo một thẻ cho mỗi phòng. dropdown dùng cặp ID và nhãn. activity.php lặp trên các lịch đã giới hạn quyền.

**Tự kiểm tra** — Đăng nhập student1, chọn Facilities, đổi Category, nhấn Search rồi kiểm tra danh sách My bookings.

### [S03] HTML Forms & POST · Đăng ký, đăng nhập và gửi yêu cầu

**Member A/B** · Nhận và xử lý biểu mẫu

- **Tệp** — [layout.php](app/Views/layout.php), [Pages.php](app/Controllers/Pages.php), [Auth.php](app/Controllers/Auth.php), [spaces.php](app/Views/spaces.php), [admin.php](app/Views/admin.php)
- **Hàm và khối lệnh** — form(), field(), account(), manage()
- **Class** — Không có class ứng dụng riêng cho phần này.

```php
$s=$_POST[$key]??'';
```

Mỗi form POST mang action và token. field đọc chuỗi, cắt khoảng trắng và kiểm tra giới hạn. Controller chọn xử lý tài khoản, lưu phòng hoặc đặt lịch.

**Tự kiểm tra** — Mở Create a student account, thử bỏ trống tên rồi nhập hợp lệ trên máy thử. Đăng nhập và xem POST trong Network.

### [S04] MySQL Database Design · Khởi tạo dữ liệu và metadata ảnh

**Member A/B/C** · Kiểu dữ liệu, khóa và ràng buộc

- **Tệp** — [schema.sql](sql/schema.sql), [seed.sql](sql/seed.sql), [test_data.sql](sql/test_data.sql), [data-dictionary.md](docs/database/data-dictionary.md)
- **Hàm và khối lệnh** — SQL DDL và DML trực tiếp, không định nghĩa hàm
- **Class** — Không có class ứng dụng riêng cho phần này.

```sql
CREATE TABLE resource_images (
```

Khóa ngoại resource_id gắn ảnh với phòng. path lưu tên tệp, alt_text mô tả ảnh. Cặp phòng và đường dẫn là duy nhất. seed tạo dữ liệu quanh thứ Hai của tuần nhập.

**Tự kiểm tra** — Admin mở Resource images, so sánh đường dẫn và alt text với thẻ phòng ở Facilities. Chỉ nhập seed trên schema mới.

### [S05] Basic SQL & CRUD · Thêm, xem, sửa và ngừng sử dụng phòng

**Member A/B** · Truy vấn và cập nhật bản ghi

- **Tệp** — [Admin.php](app/Controllers/Admin.php), [admin.php](app/Views/admin.php), [CampusRepository.php](app/Repositories/CampusRepository.php)
- **Hàm và khối lệnh** — manage(), optionsFor(), visibleSpaces(), additionalImages()
- **Class** — Không có class ứng dụng riêng cho phần này.

```php
if($id)query("UPDATE $table SET $set WHERE id=?",[...array_values($data),$id]);
```

Tên cột lấy từ catalog. ID quyết định INSERT hay UPDATE. Ảnh được gỡ bằng DELETE, phòng có lịch sử dùng active. Bộ lọc tên và sức chứa chạy trên mảng PHP ở spaces.php.

**Tự kiểm tra** — Admin tạo phòng thử, sửa sức chứa, đổi Active thành No khi chưa có lịch. Kiểm tra phòng biến mất ở Facilities.

### [S06] ERD & Normalization · Quan hệ bảng và 3NF

**Member A/B/C** · Quan hệ và phụ thuộc hàm

- **Tệp** — [schema.sql](sql/schema.sql), [erd.mmd](docs/database/erd.mmd), [normalization-3nf.md](docs/database/normalization-3nf.md), [table-ownership.md](docs/database/table-ownership.md)
- **Hàm và khối lệnh** — Ràng buộc FK và UNIQUE trong DDL
- **Class** — Không có class ứng dụng riêng cho phần này.

```sql
category_id int NOT NULL UNIQUE REFERENCES resource_categories(id)
```

Một loại có nhiều phòng và tối đa một chính sách. Mỗi ảnh là một dòng (1NF). Thông tin quan hệ phụ thuộc toàn khóa (2NF). Tên loại lưu riêng để tránh phụ thuộc bắc cầu (3NF). reserved là biểu thức sinh tự động, JSON là bản chụp báo cáo.

**Tự kiểm tra** — Admin xem Resources và Booking policies. Đối chiếu ID với ERD. Dùng SHOW CREATE TABLE để xác minh ràng buộc vì giao diện chỉ hiện nhãn.

### [S07] Advanced SQL & Transactions · Chống trùng, hạn mức và công suất

**Member B/C** · JOIN, tổng hợp và giao dịch

- **Tệp** — [Booking.php](app/Services/Booking.php), [Database.php](app/Repositories/Database.php), [Reports.php](app/Services/Reports.php), [schema.sql](sql/schema.sql)
- **Hàm và khối lệnh** — reserve(), usedPeak(), atomic(), report()
- **Class** — PDO quản lý transaction qua beginTransaction, commit và rollBack.

```php
WHERE b.user_id=? AND b.reserved=1 AND t.peak=1 AND b.day>=? AND b.day<DATE_ADD(?,INTERVAL 7 DAY)
```

Khóa sinh viên rồi phòng trước khi đếm. pending và confirmed giữ khóa duy nhất. Khi hủy, reserved thành NULL. Báo cáo dùng LEFT JOIN và COUNT(b.id), trừ ca đóng khỏi tổng ca cao điểm. HAVING được minh họa trong truy vấn kiểm tra có sẵn.

**Tự kiểm tra** — Hai phiên cùng chọn một ca rồi gửi lần lượt. Thử ca cao điểm thứ ba cùng tuần. Admin kiểm tra Radio Booth hoặc Design Suite trong tuần chưa đặt.

### [S08] Midterm Review · Ôn tập và checkpoint giữa kỳ

**Member A/B/C** · Đối chiếu phạm vi S01–S07

- **Tệp** — [S08.md](docs/evidence/S08.md), [erd.md](docs/database/erd.md), [index.php](index.php), [schema.sql](sql/schema.sql)
- **Hàm và khối lệnh** — Điểm ôn tập của S01–S07, không có hàm riêng
- **Class** — Không có class ứng dụng riêng cho phần này.

```sql
CREATE DATABASE campusbook CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
```

Đây là câu lệnh S04 dùng để đối chiếu tại checkpoint. Ôn lại đường đi từ Apache qua form, truy vấn và mô hình dữ liệu. Không gán nhãn S08 vào code chạy.

**Tự kiểm tra** — Mở trang đăng nhập, danh sách phòng và lịch. Đối chiếu schema với ERD và ghi nhận hiện trạng thật theo checklist S08.

### [S09] Debugging & Error Handling · Lỗi giao dịch và thông báo

**Member A/B/C** · Bắt lỗi và kiểm thử hồi quy

- **Tệp** — [Database.php](app/Repositories/Database.php), [index.php](index.php), [Auth.php](app/Controllers/Auth.php), [run.py](tests/integration/run.py), [bug-log.md](docs/testing/bug-log.md)
- **Hàm và khối lệnh** — atomic(), check(), race(), test()
- **Class** — PDOException và DomainException trong PHP, Client trong kiểm thử Python.

```php
if($db->inTransaction())$db->rollBack();
```

DomainException mang lỗi nghiệp vụ. Lỗi kỹ thuật được ghi log. Khi gặp SQLSTATE 40001, atomic thử lại cả giao dịch tối đa hai lần. TC21 và TC22 kiểm tra cả nội dung phản hồi.

**Tự kiểm tra** — Gửi hai form cũ cho cùng một ca. Người gửi sau phải nhận thông báo ca không còn trống. Xem nhật ký trước sửa để phân biệt xung đột nghiệp vụ với lỗi 1213.

### [S10] PHP PDO & MySQL · Từ form đến database và HTML

**Member A/B/C** · Gắn tham số và đọc kết quả

- **Tệp** — [Database.php](app/Repositories/Database.php), [Booking.php](app/Services/Booking.php), [activity.php](app/Views/activity.php), [index.php](index.php)
- **Hàm và khối lệnh** — query(), rows(), one(), scalar(), reserve(), h()
- **Class** — PDO (prepare), PDOStatement (execute, fetch, fetchAll, fetchColumn).

```php
$stmt->execute($args);
```

PDO chuẩn bị SQL rồi nhận mảng tham số qua execute. Dự án không gọi bindValue riêng. Sau khi lưu mục đích, trình duyệt nhận chuyển hướng GET. Repository đọc dữ liệu, view dùng h để mã hóa văn bản.

**Tự kiểm tra** — Đặt một ca với mục đích A & B. Trong My bookings mở chi tiết và kiểm tra dấu & hiển thị đúng sau tải lại.

### [S11] Architecture & Refactoring · Điều phối MVC và DAO

**Member A/B/C** · Tách trách nhiệm theo MVC

- **Tệp** — [index.php](index.php), [Pages.php](app/Controllers/Pages.php), [CampusRepository.php](app/Repositories/CampusRepository.php), [Booking.php](app/Services/Booking.php), [layout.php](app/Views/layout.php)
- **Hàm và khối lệnh** — visibleBookings(), visibleSpaces(), bookingAction(), allow()
- **Class** — Không có class ứng dụng riêng cho phần này.

```php
require 'app/Views/layout.php';
```

index.php là front controller. Pages chuẩn bị dữ liệu. Repository đọc theo phạm vi, service xử lý quy tắc và view xuất HTML. Model là các hàm dữ liệu và nghiệp vụ. allow cùng kiểm tra CSRF đảm nhận việc chặn yêu cầu ở đầu luồng.

**Tự kiểm tra** — So sánh My bookings với Schedule của supervisor. Theo dấu biến $list từ Pages.php đến visibleBookings và activity.php.

### [S12] Full CRUD & Accessible Media · Quản trị, ảnh và responsive

**Member A/B/C** · Quản trị và giao diện dễ tiếp cận

- **Tệp** — [Admin.php](app/Controllers/Admin.php), [admin.php](app/Views/admin.php), [spaces.php](app/Views/spaces.php), [activity.php](app/Views/activity.php), [reports.php](app/Views/reports.php), [style.css](public/assets/style.css)
- **Hàm và khối lệnh** — manage(), optionsFor(), additionalImages(), paginate()
- **Class** — Không có class ứng dụng riêng cho phần này.

```css
@media(max-width:950px)
```

Admin gắn tệp JPG hoặc PNG từ thư viện local vào phòng và nhập alt text. Gỡ liên kết ảnh không xóa tệp. CSS thu menu theo chiều rộng. Lịch dùng nhãn chữ kèm màu. Hai vòng thử với người dùng vẫn cần thực hiện.

**Tự kiểm tra** — Ở Resource images thêm một ảnh có mô tả. Mở Facilities ở 390 px, kiểm tra menu, thuộc tính alt và nhãn trạng thái ca.

### [S13] Authentication & Authorization · Đăng nhập, đăng xuất và phân quyền

**Member A/B/C** · Phiên, vai trò và quyền trên bản ghi

- **Tệp** — [Auth.php](app/Controllers/Auth.php), [index.php](index.php), [Pages.php](app/Controllers/Pages.php), [CampusRepository.php](app/Repositories/CampusRepository.php), [Booking.php](app/Services/Booking.php)
- **Hàm và khối lệnh** — account(), allow(), visibleBookings(), bookingAction()
- **Class** — Không có class ứng dụng riêng cho phần này.

```php
check($b['supervisor_id']==$uid,'Access denied.');
```

Đăng nhập đổi session ID. Quyền được tra từ user còn hoạt động. Truy vấn giới hạn lịch theo chủ hoặc phân công. Khi ghi, service khóa lịch rồi so sánh lại UID. Logout hủy phiên.

**Tự kiểm tra** — Với student1 mở ?p=users và kiểm tra 403. So sánh hàng đợi supervisor1 và supervisor2. Đăng xuất rồi thử vào ?p=bookings.

### [S14] Web Security · Bảo vệ POST và dữ liệu đầu ra

**Member A/B/C** · Kiểm tra đầu vào và bảo vệ dữ liệu

- **Tệp** — [index.php](index.php), [Auth.php](app/Controllers/Auth.php), [Database.php](app/Repositories/Database.php), [Admin.php](app/Controllers/Admin.php), [Reports.php](app/Services/Reports.php), [.htaccess](.htaccess)
- **Hàm và khối lệnh** — h(), passwordInput(), account(), query(), allow(), exportReport()
- **Class** — Không có class ứng dụng riêng cho phần này.

```php
return password_hash($p,PASSWORD_DEFAULT);
```

Đăng ký lưu hash, đăng nhập dùng password_verify. Token ngẫu nhiên được so sánh bằng hash_equals trước khi ghi. Giá trị SQL truyền riêng, tên cột dùng danh sách cho phép. h mã hóa HTML. Không có endpoint upload để gán nhãn Secure File Upload.

**Tự kiểm tra** — Xem trường csrf trong form và kiểm tra TC19 trong log. Mở hồ sơ có ký tự đặc biệt và kiểm tra hiển thị dạng văn bản. Không chia sẻ token.

### [S15] AJAX & Final Integration · Lịch động, kiểm thử và ZIP

**Member A/B/C** · Cập nhật bất đồng bộ và phát hành

- **Tệp** — [app.js](public/assets/app.js), [Pages.php](app/Controllers/Pages.php), [Booking.php](app/Services/Booking.php), [spaces.php](app/Views/spaces.php), [run.py](tests/integration/run.py), [release.py](tests/release.py)
- **Hàm và khối lệnh** — refresh(), button(), fetchAvailability(), slots(), browser()
- **Class** — Client trong tests/integration/run.py. JavaScript dùng các hàm độc lập.

```javascript
const data=await (location.search.includes('transport=fetch')?fetchAvailability(url):$.ajax({url,dataType:'json'}));
```

Đổi phòng hoặc ngày tạo yêu cầu JSON. Số thứ tự loại phản hồi cũ. Fetch kiểm tra response.ok và gọi json(), jQuery dùng dataType. reserve xác minh lại khi gửi. Kiểm thử tích hợp ghi nhận TC24 và release.py kiểm tra gói.

**Tự kiểm tra** — Đăng nhập sinh viên, mở ?p=book rồi ?p=book&transport=fetch. Đổi ngày và so sánh XHR với Fetch trong Network. Nội dung ca đổi mà không tải lại trang.

## PART 3 – FEATURE TO SESSION MAPPING

| Feature | Sessions | Source File | Function / Block | Member |
|---|---|---|---|---|
| Khởi tạo và bảo vệ đường dẫn | S01, S14 | [index.php](index.php), [.htaccess](.htaccess) | session_start, RewriteRule | A |
| Đăng nhập và đăng xuất | S03, S10, S13, S14 | [Auth.php](app/Controllers/Auth.php), [layout.php](app/Views/layout.php) | account, form | A |
| Đăng ký, hồ sơ và mật khẩu | S03, S05, S13, S14 | [Auth.php](app/Controllers/Auth.php), [layout.php](app/Views/layout.php) | account, passwordInput | A |
| Điều hướng theo quyền | S02, S11, S13 | [Pages.php](app/Controllers/Pages.php), [Auth.php](app/Controllers/Auth.php) | $nav, allow | A |
| Tìm phòng và phân trang | S02, S05, S12 | [spaces.php](app/Views/spaces.php), [Pages.php](app/Controllers/Pages.php), [CampusRepository.php](app/Repositories/CampusRepository.php) | visibleSpaces, paginate | A |
| Quản trị user và danh mục | S03, S05, S12, S13 | [Admin.php](app/Controllers/Admin.php), [admin.php](app/Views/admin.php) | manage, optionsFor | A |
| Thêm và sửa phòng | S03, S05, S10, S12 | [Admin.php](app/Controllers/Admin.php), [admin.php](app/Views/admin.php) | manage | A |
| Liên kết ảnh và alt text | S04, S06, S12, S14 | [schema.sql](sql/schema.sql), [Admin.php](app/Controllers/Admin.php), [spaces.php](app/Views/spaces.php) | optionsFor, additionalImages | A |
| Ca và lịch đóng cửa | S04, S05, S07, S12 | [Admin.php](app/Controllers/Admin.php), [Booking.php](app/Services/Booking.php) | manage, slots | B |
| Chính sách duyệt | S05, S07, S12 | [Admin.php](app/Controllers/Admin.php), [Booking.php](app/Services/Booking.php) | manage, reserve | B |
| Chọn ngày và tải ca | S03, S12, S15 | [app.js](public/assets/app.js), [Pages.php](app/Controllers/Pages.php), [Booking.php](app/Services/Booking.php) | refresh, fetchAvailability, slots | B |
| Xung đột lịch | S04, S07, S09, S10 | [schema.sql](sql/schema.sql), [Booking.php](app/Services/Booking.php), [Database.php](app/Repositories/Database.php) | reserve, atomic | B |
| Giới hạn cao điểm | S07, S10 | [Booking.php](app/Services/Booking.php) | usedPeak, reserve | B |
| Lịch của tôi và lịch phân công | S02, S07, S13 | [CampusRepository.php](app/Repositories/CampusRepository.php), [activity.php](app/Views/activity.php) | visibleBookings | B/C |
| Hủy lịch | S03, S07, S13, S14 | [activity.php](app/Views/activity.php), [Booking.php](app/Services/Booking.php) | bookingAction | B/C |
| Duyệt hoặc từ chối | S03, S07, S13 | [Booking.php](app/Services/Booking.php), [activity.php](app/Views/activity.php) | bookingAction | C |
| Thông báo | S02, S05, S10, S13 | [Booking.php](app/Services/Booking.php), [Auth.php](app/Controllers/Auth.php), [activity.php](app/Views/activity.php) | notifyUser, account | C |
| Báo cáo, phòng trống và công suất | S02, S07, S10, S12 | [Reports.php](app/Services/Reports.php), [reports.php](app/Views/reports.php), [app.js](public/assets/app.js) | period, report, $sum, Chart | C |
| Bản chụp và CSV | S05, S12, S13, S14 | [Reports.php](app/Services/Reports.php), [CampusRepository.php](app/Repositories/CampusRepository.php) | snapshot, archivedReports, exportReport | C |
| Responsive và hỗ trợ tiếp cận | S12, S15 | [style.css](public/assets/style.css), [layout.php](app/Views/layout.php), [spaces.php](app/Views/spaces.php) | @media, aria-live | A/B/C |
| Kiểm thử hồi quy và đóng gói | S09, S15 | [check.py](tests/regression/check.py), [run.py](tests/integration/run.py), [release.py](tests/release.py) | race, browser, ZipFile | A/B/C |

## PART 4 – MEMBER KNOWLEDGE MAPPING

Các thành viên cùng ôn S01, S08, S09, S11 và S15. Quy trình chung nằm trong [index.php](index.php), [Database.php](app/Repositories/Database.php), [Pages.php](app/Controllers/Pages.php), [layout.php](app/Views/layout.php), [style.css](public/assets/style.css), [app.js](public/assets/app.js), [run.py](tests/integration/run.py), [release.py](tests/release.py). Dùng [kết quả chạy lại](docs/testing/session-mapping-run.txt) để đối chiếu trước khi demo.

### Member A · Tài khoản và danh mục

- **Bảng** — `users`, `resource_categories`, `resources`, `resource_images`.
- **Chức năng** — Tài khoản, quyền truy cập, phòng, loại phòng và metadata ảnh.
- **Tệp chính** — [Auth.php](app/Controllers/Auth.php), [Admin.php](app/Controllers/Admin.php), [admin.php](app/Views/admin.php), [spaces.php](app/Views/spaces.php), [CampusRepository.php](app/Repositories/CampusRepository.php), [database.example.php](config/database.example.php), [schema.sql](sql/schema.sql), [seed.sql](sql/seed.sql).
- **Session chuyên môn** — S02, S03, S04, S05, S06, S10, S12, S13, S14.
- **Câu hỏi cần hiểu** — Vì sao INSERT đăng ký không có role? Vì sao dùng danh sách cột cho phép khi đã có PDO?
- **Code cần giải thích** — Trong account tìm nhánh register và login. So sánh passwordInput với password_verify. Trong manage tìm $catalog, điều kiện active và nhánh DELETE. Chỉ ra cách additionalImages bỏ qua ảnh đại diện.
- **Minh chứng** — TC03–05, TC15 và TC19. [Hướng dẫn tự học](docs/learning/member-a-guide-vi.md).

### Member B · Lịch và giao dịch

- **Bảng** — `time_slots`, `booking_policies`, `resource_availability`, `bookings`.
- **Chức năng** — Quản lý ca, đóng ca, chính sách duyệt, đặt chỗ, kiểm soát hạn mức và xung đột.
- **Tệp chính** — [Booking.php](app/Services/Booking.php), [Admin.php](app/Controllers/Admin.php), [spaces.php](app/Views/spaces.php), [activity.php](app/Views/activity.php), [Database.php](app/Repositories/Database.php), [app.js](public/assets/app.js), [schema.sql](sql/schema.sql), [seed.sql](sql/seed.sql).
- **Session chuyên môn** — S02, S03, S04, S05, S06, S07, S10, S12, S13, S14, S15.
- **Câu hỏi cần hiểu** — Vì sao chỉ khóa phòng chưa đủ? Hai phòng khác nhau vẫn dùng chung hạn mức. Điều gì xảy ra khi hai tab xem cùng một ca?
- **Code cần giải thích** — Trong reserve theo thứ tự khóa danh mục, sinh viên và phòng. Đọc điều kiện ngày của usedPeak và biểu thức reserved trong schema. Mở refresh để giải thích vì sao loại phản hồi cũ và vẫn kiểm tra lại trên server.
- **Minh chứng** — TC06–10, TC21–24. [Hướng dẫn tự học](docs/learning/member-b-guide-vi.md).

### Member C · Phê duyệt và thống kê

- **Bảng** — `approvals`, `cancellations`, `usage_reports`, `notifications`.
- **Chức năng** — Quyết định duyệt, lịch sử hủy, thông báo, báo cáo, bản chụp và CSV.
- **Tệp chính** — [Booking.php](app/Services/Booking.php), [Reports.php](app/Services/Reports.php), [CampusRepository.php](app/Repositories/CampusRepository.php), [activity.php](app/Views/activity.php), [reports.php](app/Views/reports.php), [app.js](public/assets/app.js), [schema.sql](sql/schema.sql), [seed.sql](sql/seed.sql).
- **Session chuyên môn** — S02, S03, S04, S05, S06, S07, S10, S12, S13, S14.
- **Câu hỏi cần hiểu** — Vì sao lịch đã hủy có thể có quyết định duyệt? Vì sao COUNT(*) sai khi đếm phòng chưa được đặt?
- **Code cần giải thích** — Trong bookingAction chỉ ra điều kiện pending, supervisor_id và user_id. Theo notifyUser đến notifications. Trong report tìm LEFT JOIN, COUNT(b.id), NULLIF và cách trừ ca đóng. Trong snapshot giải thích giới hạn của báo cáo trực tiếp khi thay đổi cấu hình ca.
- **Minh chứng** — TC11–14, TC16–18 và TC25. [Hướng dẫn tự học](docs/learning/member-c-guide-vi.md).
