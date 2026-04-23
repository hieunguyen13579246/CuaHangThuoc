# README TỔNG QUAN DỰ ÁN

## 1) Giới thiệu

**Pharmacy Chain Management System (MerPhar)** là ứng dụng desktop Java Swing quản lý chuỗi cửa hàng thuốc theo hướng thực tế vận hành. Dự án hỗ trợ đa chi nhánh, quản lý bán hàng, nhập kho, quản lý lô - hạn dùng, khách hàng, hóa đơn, người dùng, nhân sự/chấm công/tính lương, và đặc biệt tích hợp phân tích nhu cầu dược phẩm (Demand Planning).

Mục tiêu của dự án:
- Chuẩn hóa quy trình vận hành chuỗi cửa hàng thuốc trên một hệ thống thống nhất (đa chi nhánh).
- Giảm sai sót thủ công trong bán hàng, tồn kho, xuất lô, chấm công và payroll.
- Hỗ trợ demo nghiệp vụ đầy đủ cho nhiều vai trò (Admin/Nhân viên).
- Ứng dụng mô hình dự báo để tối ưu lượng tồn kho và tránh hết hàng.

---

## 2) Công nghệ sử dụng

- **Ngôn ngữ**: Java 17
- **UI**: Java Swing + FlatLaf (Dark Theme hiện đại)
- **Cơ sở dữ liệu**: Microsoft SQL Server (Đã chuẩn hóa `NVARCHAR` để hỗ trợ 100% Tiếng Việt)
- **Kết nối DB**: JDBC + HikariCP
- **Build tool**: Maven
- **Testing**: JUnit 5
- **Thư viện phụ trợ**: JFreeChart, OpenPDF, JCalendar, SLF4J

---

## 3) Kiến trúc & cấu trúc mã nguồn

Dự án tổ chức theo hướng tách lớp rõ ràng:
- `presentation`: UI (Frame/Panel/Dialog) - Áp dụng mô hình MVP.
- `service`: nghiệp vụ ứng dụng.
- `domain`: entity, DTO, repository interface.
- `infrastructure`: truy cập dữ liệu (DAO/Repository, DB helper).
- `common`: tiện ích dùng chung, session, factory.

Điểm nổi bật:
- Có tách interface repository/service để dễ bảo trì.
- UI chạy theo panel/module, dễ mở rộng theo chức năng.
- Cấu hình DB ưu tiên biến môi trường, giảm hard-code mật khẩu trong repo.

---

## 4) Chức năng chính

- **Đăng nhập & phân quyền**: Admin / Nhân viên.
- **Quản lý đa chi nhánh (Mới)**: Hỗ trợ vận hành nhiều chi nhánh trên cùng một hệ thống.
- **Demand Planning & Phân tích (Mới)**: Data Mart, ETL Pipeline và các mô hình dự báo nhu cầu thuốc để cảnh báo nhập hàng.
- **Dashboard/Report**: tổng quan số liệu vận hành theo chi nhánh / toàn chuỗi.
- **Bán hàng (POS)**:
  - Quản lý giỏ hàng trực quan.
  - Hỗ trợ **FEFO** (First Expired, First Out) với cơ chế khóa dòng (`ROWLOCK`) an toàn.
  - **Tích hợp thanh toán VietQR (MB Bank)**: Tự động sinh mã QR động theo từng hóa đơn.
- **Quản lý kho**:
  - Lô hàng, hạn dùng, tồn kho.
  - Cảnh báo thuốc sắp hết hạn.
- **Nhập kho**: tạo phiếu nhập, cập nhật tồn.
- **Khách hàng/Nhà cung cấp/Sản phẩm/Hóa đơn**.
- **Nhân sự (HRM)**:
  - Chấm công, xếp ca làm việc (6-14, 14-22, 22-6).
  - Bảng lương (Payroll) và phụ cấp ca đêm.

---

## 5) Cài đặt và chạy nhanh

### Yêu cầu
- JDK 17+
- Maven 3.9+
- SQL Server đang hoạt động (`localhost:1433`)

### Cách chạy nhanh (khuyến nghị)
- Chạy file: `ChayDuAn.bat`
- Script sẽ thiết lập môi trường và chạy ứng dụng nhanh chóng.

### Tùy chọn chạy kèm migration DB
Trong PowerShell:

```powershell
$env:MEPHAR_RUN_DB_MIGRATION="1"
.\ChayDuAn.ps1
```

---

## 6) Cấu hình cơ sở dữ liệu

Ưu tiên biến môi trường:
- `DB_URL`
- `DB_USER`
- `DB_PASSWORD`
- `DB_DRIVER`

File cấu hình fallback:
- `src/main/resources/application.properties`

Lưu ý:
- Không nên commit mật khẩu thật vào repo.
- Dùng `.env.example` làm mẫu cấu hình môi trường.

---

## 7) Lệnh Maven thường dùng

- Build compile:
```bash
mvn clean compile
```

- Chạy test:
```bash
mvn test
```

- Kiểm tra kết nối DB qua execution `test-db`:
```bash
mvn exec:java@test-db
```

- Chạy ứng dụng:
```bash
mvn exec:java
```

---

## 8) Dữ liệu demo và migration

Thư mục `database/` chứa script migration/seed:
- Seed nhân viên, sản phẩm, lô hàng.
- Seed lịch làm theo 3 ca.
- Seed payroll demo từ dữ liệu attendance.
- Cấu trúc Data Mart cho mô đun dự báo nhu cầu.

Script tổng:
- `database/run_all_migrations.ps1`

---

## 9) Tài khoản demo tham khảo

- **Admin**: `admin / admin123`
- **Nhân viên**: `nhanvien01 / nv123`

> Tài khoản có thể thay đổi theo dữ liệu seed hiện tại của máy.

---

## 10) Ghi chú phát triển

- Tránh sửa trực tiếp business logic đang ổn định nếu không có test đi kèm.
- Các lớp placeholder/legacy UI đã được cô lập dần để giảm nhầm lẫn.
- Cơ sở dữ liệu đã được migrate sang `NVARCHAR` để lưu trữ tiếng Việt chuẩn xác.
- Nếu phát sinh lỗi runtime, ưu tiên kiểm tra:
  1. Kết nối SQL Server
  2. Biến môi trường DB
  3. Dữ liệu seed/migration mới nhất
