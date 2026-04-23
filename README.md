# 🏥 Pharmacy Chain Management System (MerPhar)

Hệ thống quản lý chuỗi cửa hàng thuốc toàn diện được xây dựng bằng Java Swing + SQL Server, hỗ trợ đa chi nhánh, phân tích nhu cầu dược phẩm theo khu vực, và tích hợp thanh toán VietQR. Hệ thống áp dụng kiến trúc tách lớp rõ ràng, ưu tiên tính ổn định dữ liệu và trải nghiệm người dùng với giao diện Dark Theme hiện đại.

## 🌟 Tính năng nổi bật (Key Features)

### 1. Quản lý đa chi nhánh & Phân tích nhu cầu (Regional Demand Analytics)
- Quản lý dữ liệu tập trung cho chuỗi cửa hàng thuốc theo từng khu vực (VD: các quận tại TP.HCM).
- Theo dõi và dự báo nhu cầu dược phẩm theo chi nhánh/khu vực thông qua ETL Pipeline và Data Mart.
- Đề xuất nhập hàng (Reorder point + Safety stock) và điều chuyển nội bộ giữa các chi nhánh để tránh hết hàng (Stockout).

### 2. Bán hàng POS & Thanh toán hiện đại
- Giao diện bán hàng (POS) tối ưu, dễ sử dụng.
- **Tích hợp thanh toán VietQR (MB Bank)**: Tự động tạo mã QR động theo từng đơn hàng với số tiền và nội dung chuyển khoản chính xác (hỗ trợ điều chỉnh linh hoạt thủ công khi cần).
- **Xuất kho theo FEFO (First Expired, First Out)**: Thuật toán tự động ưu tiên xuất các lô thuốc có hạn sử dụng gần nhất, kèm cơ chế khóa dòng (`ROWLOCK`) tránh đụng độ (race condition) khi nhiều nhân viên cùng bán hàng.

### 3. Quản lý Kho & Lô Hạn Sử Dụng
- Kiểm soát tồn kho chi tiết đến từng lô và hạn sử dụng.
- Tạo phiếu nhập kho, theo dõi nhà cung cấp.
- Cảnh báo thuốc sắp hết hạn hoặc tồn kho quá lâu.

### 4. Quản lý Nhân sự (HRM) & Phân quyền
- Phân quyền chặt chẽ theo vai trò (Admin / Nhân viên).
- Hỗ trợ chấm công, xếp ca làm việc (ca 24/24: 6-14, 14-22, 22-6).
- Tính lương (Payroll) tích hợp phụ cấp ca đêm.

### 5. Khắc phục triệt để lỗi tiếng Việt
- Cơ sở dữ liệu và truy vấn đã được nâng cấp sử dụng kiểu dữ liệu `NVARCHAR` chuẩn hóa, khắc phục hoàn toàn tình trạng lỗi font (mojibake) hiển thị tiếng Việt trên ứng dụng.

## 🛠 Công nghệ sử dụng

- **Ngôn ngữ**: Java 17
- **Giao diện (UI)**: Java Swing + FlatLaf (Dark Theme hiện đại)
- **Cơ sở dữ liệu**: Microsoft SQL Server
- **Kết nối DB**: JDBC + HikariCP (Connection Pool)
- **Build Tool**: Maven
- **Thư viện phụ trợ**: JFreeChart (biểu đồ), OpenPDF, SLF4J
- **Kiến trúc**: 4-Layer (Presentation, Service, Domain, Infrastructure), áp dụng Dependency Injection (DI) cơ bản qua Factory.

## 📂 Kiến trúc hệ thống

```
View (UI) -> Presenter -> Service -> Repository -> Database
```

Dự án tổ chức theo hướng tách lớp:
- `presentation`: Giao diện Swing (Frame/Panel/Dialog), Presenter, View Interface.
- `service`: Business Logic.
- `infrastructure`: Data Access Object / Repository implementation, Database Helper.
- `domain`: Entity, DTO, Repository Interface.
- `common`: Tiện ích dùng chung (Session, AppColors, Factory).

## 🚀 Hướng dẫn cài đặt & Chạy ứng dụng

### Yêu cầu hệ thống:
- JDK 17+
- Maven 3.9+
- Microsoft SQL Server đang hoạt động ở `localhost:1433`.

### Chạy nhanh ứng dụng (Khuyến nghị):
Dự án đã được tích hợp sẵn script khởi chạy tự động. Chỉ cần mở thư mục dự án và chạy:

```cmd
ChayDuAn.bat
```
Script này sẽ tự động thiết lập môi trường và mở ứng dụng.

**Tùy chọn chạy kèm Migration DB:**
Nếu bạn muốn chạy lại các script migration cơ sở dữ liệu (tạo bảng, insert dữ liệu mẫu, stored procedures), mở PowerShell và chạy:
```powershell
$env:MEPHAR_RUN_DB_MIGRATION="1"
.\ChayDuAn.ps1
```

### Chạy thủ công bằng Maven:
```bash
mvn clean compile
mvn exec:java
```

## ⚙️ Cấu hình Cơ sở dữ liệu

Ứng dụng ưu tiên đọc cấu hình kết nối từ **Biến môi trường**. Nếu không có, sẽ dùng cấu hình fallback tại `src/main/resources/application.properties`.

- `DB_URL`
- `DB_USER`
- `DB_PASSWORD`
- `DB_DRIVER`

*(Tham khảo file `.env.example` để biết thêm chi tiết).*

## 🔐 Tài khoản Demo

- **Admin**: `admin / admin123`
- **Nhân viên**: `nhanvien01 / nv123`

*(Lưu ý: Tài khoản có thể thay đổi tùy theo dữ liệu seed mới nhất trong cơ sở dữ liệu).*

## 📈 Mô đun Dự báo Nhu cầu (Demand Planning - Tính năng nâng cao)

Hệ thống tích hợp mô hình phân tích và dự báo chuỗi cung ứng nâng cao cho chuỗi nhà thuốc:
- **Migration & Data Mart**: `database/42_demand_planning_datamart.sql`
- **ETL & Forecast Pipeline**: Thông qua hệ thống Stored Procedures (`sp_DemandPlanning_RefreshDataMart`, `sp_DemandPlanning_GenerateForecast`, v.v.).
- Tự động so sánh với các đường cơ sở (Baseline) như Moving Average, Seasonal Naive để đưa ra mức dự báo có độ chính xác cao (đánh giá qua MAE, SMAPE).

Chi tiết xem tại tài liệu: `docs/demand-planning-report.md` và `docs/chain-pharmacy/01_scope_kpi_mvp.md`.

---
*Dự án phát triển liên tục, mục tiêu đem lại giải pháp quản trị chuỗi nhà thuốc tối ưu, dễ mở rộng và vận hành thực tế.*
