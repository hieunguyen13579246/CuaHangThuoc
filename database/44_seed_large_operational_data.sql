USE QuanLyCuaHangThuoc;
GO

SET NOCOUNT ON;

-- Idempotency marker: skip if already seeded.
IF EXISTS (SELECT 1 FROM SystemLogs WHERE HanhDong = N'SEED_LARGE_DATA_V1')
BEGIN
    PRINT N'Large operational seed already applied. Skipped.';
    RETURN;
END
GO

-- 1) Ensure enough regions
;WITH nums AS (
    SELECT TOP (8) ROW_NUMBER() OVER (ORDER BY (SELECT NULL)) AS n
    FROM sys.all_objects
)
INSERT INTO KhuVuc (MaKhuVucCode, TenKhuVuc, TinhThanh, TrangThai)
SELECT
    CONCAT(N'KV-', RIGHT(CONCAT('00', n), 2)),
    CONCAT(N'Khu vuc ', n),
    CHOOSE(((n - 1) % 5) + 1, N'Ho Chi Minh', N'Ha Noi', N'Da Nang', N'Can Tho', N'Hai Phong'),
    1
FROM nums
WHERE NOT EXISTS (
    SELECT 1 FROM KhuVuc kv WHERE kv.MaKhuVucCode = CONCAT(N'KV-', RIGHT(CONCAT('00', nums.n), 2))
);
GO

-- 2) Ensure enough branches
;WITH nums AS (
    SELECT TOP (24) ROW_NUMBER() OVER (ORDER BY (SELECT NULL)) AS n
    FROM sys.all_objects
),
regions AS (
    SELECT MaKhuVuc, ROW_NUMBER() OVER (ORDER BY MaKhuVuc) AS rn
    FROM KhuVuc
)
INSERT INTO ChiNhanh (MaCNCode, TenChiNhanh, DiaChi, QuanHuyen, MaKhuVuc, MaVung, TinhThanh, TrangThai)
SELECT
    CONCAT(N'CN-', RIGHT(CONCAT('000', n), 3)),
    CONCAT(N'Chi nhanh ', n),
    CONCAT(N'So ', 10 + n, N' Duong Trung Tam'),
    CONCAT(N'Quan/Huyen ', ((n - 1) % 12) + 1),
    r.MaKhuVuc,
    CONCAT(N'R-', RIGHT(CONCAT('00', r.MaKhuVuc), 2)),
    CHOOSE(((n - 1) % 5) + 1, N'Ho Chi Minh', N'Ha Noi', N'Da Nang', N'Can Tho', N'Hai Phong'),
    1
FROM nums n
JOIN regions r ON r.rn = ((n.n - 1) % (SELECT COUNT(*) FROM regions)) + 1
WHERE NOT EXISTS (
    SELECT 1 FROM ChiNhanh cn WHERE cn.MaCNCode = CONCAT(N'CN-', RIGHT(CONCAT('000', n.n), 3))
);
GO

-- 3) Add more active suppliers
;WITH nums AS (
    SELECT TOP (60) ROW_NUMBER() OVER (ORDER BY (SELECT NULL)) AS n
    FROM sys.all_objects
),
RealNames AS (
    SELECT rn, name FROM (VALUES
    (1, N'Công ty CP Dược Hậu Giang (DHG)'),
    (2, N'Công ty CP Traphaco'),
    (3, N'Công ty CP Pymepharco'),
    (4, N'Công ty CP Imexpharm'),
    (5, N'Công ty TNHH Sanofi-Aventis Việt Nam'),
    (6, N'Công ty TNHH GlaxoSmithKline (GSK) Việt Nam'),
    (7, N'Công ty TNHH Abbott Healthcare Việt Nam'),
    (8, N'Công ty CP Dược phẩm Hà Tây (Hataphar)'),
    (9, N'Công ty CP Dược Trung ương Mediplantex'),
    (10, N'Công ty CP Dược phẩm OPC'),
    (11, N'Công ty CP Hóa - Dược phẩm Mekophar'),
    (12, N'Công ty CP Dược phẩm Boston Việt Nam'),
    (13, N'Công ty CP Dược phẩm Nam Hà'),
    (14, N'Công ty CP Dược phẩm Vidipha'),
    (15, N'Công ty CP Dược phẩm Pharmedic'),
    (16, N'Công ty CP Dược phẩm Savipharm'),
    (17, N'Công ty CP Xuất nhập khẩu Y tế Domesco'),
    (18, N'Công ty TNHH Liên doanh Stellapharm'),
    (19, N'Công ty CP TV.Pharm'),
    (20, N'Công ty CP Dược phẩm Agimexpharm'),
    (21, N'Công ty CP Dược phẩm Danapha'),
    (22, N'Công ty CP Dược phẩm Tipharco'),
    (23, N'Công ty CP Y Dược phẩm Vimedimex'),
    (24, N'Công ty CP Dược phẩm CPC1 Trung ương'),
    (25, N'Công ty CP Dược phẩm CODUPHA'),
    (26, N'Công ty CP Dược phẩm Bến Tre (Bepharco)'),
    (27, N'Công ty CP Dược phẩm Cửu Long (Pharimexco)'),
    (28, N'Công ty CP Dược phẩm Vĩnh Phúc (Vinphaco)'),
    (29, N'Công ty CP Dược phẩm Trang Thiết bị Y tế Bình Định (Bidiphar)'),
    (30, N'Công ty CP Dược VTYT Hải Dương (HDPharma)'),
    (31, N'Công ty TNHH Dược phẩm AstraZeneca Việt Nam'),
    (32, N'Công ty TNHH Novartis Việt Nam'),
    (33, N'Công ty TNHH Pfizer (Việt Nam)'),
    (34, N'Công ty TNHH Roche Việt Nam'),
    (35, N'Công ty TNHH MSD Việt Nam'),
    (36, N'Công ty TNHH Bayer Việt Nam'),
    (37, N'Công ty TNHH Johnson & Johnson Việt Nam'),
    (38, N'Công ty TNHH Nipro Pharma Việt Nam'),
    (39, N'Công ty CP Dược phẩm Eco (Eco Pharma)'),
    (40, N'Công ty CP Dược phẩm Thái Minh'),
    (41, N'Công ty TNHH Dược phẩm Nhất Nhất'),
    (42, N'Công ty TNHH Dược phẩm Hoa Linh'),
    (43, N'Công ty TNHH Dược phẩm Tâm Bình'),
    (44, N'Công ty CP Nam Dược'),
    (45, N'Công ty CP Sao Thái Dương'),
    (46, N'Công ty TNHH Dược phẩm Phúc Hưng'),
    (47, N'Công ty CP Dược phẩm Khương Lâm'),
    (48, N'Công ty CP Dược phẩm Hoàng Giang'),
    (49, N'Công ty CP Dược phẩm Gia Nguyễn'),
    (50, N'Công ty CP Dược phẩm Việt Đức'),
    (51, N'Công ty CP Dược phẩm Trung ương 3 (DP3)'),
    (52, N'Công ty CP Dược phẩm CPC1 Hà Nội'),
    (53, N'Công ty CP Dược phẩm Cát Lộc'),
    (54, N'Công ty CP Dược phẩm Trường Thọ'),
    (55, N'Công ty TNHH Dược phẩm Hưng Việt'),
    (56, N'Công ty CP Dược phẩm Vạn Xuân'),
    (57, N'Công ty CP Dược phẩm Vĩnh Quang'),
    (58, N'Công ty CP Dược phẩm Trường Sơn'),
    (59, N'Công ty TNHH Dược phẩm Việt Pháp'),
    (60, N'Công ty CP Dược phẩm Ampharco U.S.A')
    ) v(rn, name)
)
INSERT INTO NhaCungCap (TenNCC, SoDT, DiaChi, Email, TrangThai)
SELECT
    COALESCE(r.name, CONCAT(N'Công ty Dược phẩm Liên doanh #', n.n)),
    CONCAT('09', RIGHT(CONCAT('00000000', n.n * 137), 8)),
    CONCAT(N'Địa chỉ ', COALESCE(r.name, CONCAT(N'NCC ', n.n))),
    CONCAT('ncc', n.n, '@example.com'),
    1
FROM nums n
LEFT JOIN RealNames r ON r.rn = n.n
WHERE NOT EXISTS (
    SELECT 1 FROM NhaCungCap x WHERE x.SoDT = CONCAT('09', RIGHT(CONCAT('00000000', n.n * 137), 8))
);
GO

-- 4) Add more products
DECLARE @BRANDS TABLE (Id INT IDENTITY(1,1), Name NVARCHAR(100));
DECLARE @VARIATIONS TABLE (Id INT IDENTITY(1,1), Name NVARCHAR(100));

INSERT INTO @BRANDS (Name) VALUES
(N'Paracetamol'), (N'Amoxicillin'), (N'Ibuprofen'), (N'Cefuroxime'), (N'Atorvastatin'), 
(N'Metformin'), (N'Omeprazole'), (N'Esomeprazole'), (N'Salbutamol'), (N'Montelukast'), 
(N'Cetirizine'), (N'Loratadine'), (N'Fexofenadine'), (N'Methylprednisolone'), (N'Diclofenac'), 
(N'Meloxicam'), (N'Celecoxib'), (N'Glucosamine'), (N'Calcium D3'), (N'Vitamin C'), 
(N'Ginkgo Biloba'), (N'Rotundin'), (N'Berberin'), (N'Smecta'), (N'Loperamide'), 
(N'Domperidone'), (N'Aciclovir'), (N'Fluconazole'), (N'Clindamycin'), (N'Ciprofloxacin'), 
(N'Azithromycin'), (N'Erythromycin'), (N'Metronidazole'), (N'Spironolactone'), (N'Furosemide'), 
(N'Amlodipine'), (N'Losartan'), (N'Valsartan'), (N'Enalapril'), (N'Captopril');

INSERT INTO @VARIATIONS (Name) VALUES
(N'500mg (Hộp 3 vỉ x 10 viên)'),
(N'250mg (Hộp 10 vỉ x 10 viên)'),
(N'100mg (Hộp 3 vỉ x 10 viên)'),
(N'10mg (Hộp 30 viên)'),
(N'20mg (Hộp 30 viên)'),
(N'40mg (Hộp 30 viên)');

DECLARE @BrandCount INT = 40;
DECLARE @VarCount INT = 6;

;WITH nums AS (
    SELECT TOP (240) ROW_NUMBER() OVER (ORDER BY (SELECT NULL)) AS n
    FROM sys.all_objects a CROSS JOIN sys.all_objects b
),
generated AS (
    SELECT 
        nums.n,
        CONCAT(B.Name, N' ', V.Name) AS TenSP
    FROM nums
    JOIN @BRANDS B ON B.Id = ((nums.n - 1) % @BrandCount) + 1
    JOIN @VARIATIONS V ON V.Id = (((nums.n - 1) / @BrandCount) % @VarCount) + 1
)
INSERT INTO SanPham (TenSP, DonViTinh, GiaBan, GiaBanSi, TrangThai)
SELECT
    g.TenSP,
    CHOOSE(((g.n - 1) % 4) + 1, N'Hop', N'Vien', N'Chai', N'Vỉ'),
    CAST(25000 + (g.n * 1300 % 320000) AS DECIMAL(18,0)),
    CAST((25000 + (g.n * 1300 % 320000)) * 0.92 AS DECIMAL(18,0)),
    1
FROM generated g
WHERE NOT EXISTS (
    SELECT 1 FROM SanPham sp WHERE sp.TenSP = g.TenSP
);
GO

-- 6) Add customers
DECLARE @HOS TABLE (Id INT IDENTITY(1,1), Name NVARCHAR(50));
DECLARE @DEMS TABLE (Id INT IDENTITY(1,1), Name NVARCHAR(50));
DECLARE @TENS TABLE (Id INT IDENTITY(1,1), Name NVARCHAR(50));

INSERT INTO @HOS (Name) VALUES 
(N'Nguyễn'), (N'Trần'), (N'Lê'), (N'Phạm'), (N'Hoàng'), (N'Huỳnh'), (N'Phan'), (N'Vũ'), 
(N'Võ'), (N'Đặng'), (N'Bùi'), (N'Đỗ'), (N'Hồ'), (N'Ngô'), (N'Dương'), (N'Lý');

INSERT INTO @DEMS (Name) VALUES 
(N'Văn'), (N'Thị'), (N'Thanh'), (N'Minh'), (N'Đức'), (N'Hữu'), (N'Ngọc'), (N'Khánh'), 
(N'Anh'), (N'Quốc'), (N'Như'), (N'Tuyết'), (N'Hồng'), (N'Xuân'), (N'Phương'), (N'Hoàng'), 
(N'Gia'), (N'Mỹ'), (N'Cát'), (N'Nhật');

INSERT INTO @TENS (Name) VALUES 
(N'Anh'), (N'Bình'), (N'Chi'), (N'Dũng'), (N'Đạt'), (N'Hà'), (N'Hương'), (N'Hùng'), 
(N'Huy'), (N'Khanh'), (N'Khánh'), (N'Lan'), (N'Linh'), (N'Lâm'), (N'Mai'), (N'Minh'), 
(N'Nam'), (N'Ngọc'), (N'Oanh'), (N'Phong'), (N'Phương'), (N'Quân'), (N'Quỳnh'), (N'Sơn'), 
(N'Thảo'), (N'Thành'), (N'Trang'), (N'Trinh'), (N'Trung'), (N'Tuấn'), (N'Vân'), (N'Việt'), 
(N'Vy'), (N'Yến'), (N'Thư'), (N'Huyền'), (N'Phúc'), (N'Long'), (N'Tiến'), (N'Duy');

DECLARE @HoCount INT = 16;
DECLARE @DemCount INT = 20;
DECLARE @TenCount INT = 40;

;WITH nums AS (
    SELECT TOP (12000) ROW_NUMBER() OVER (ORDER BY (SELECT NULL)) AS n
    FROM sys.all_objects a CROSS JOIN sys.all_objects b
),
generated AS (
    SELECT 
        nums.n,
        CONCAT('08', RIGHT(CONCAT('00000000', nums.n * 97), 8)) AS SoDT,
        CONCAT(H.Name, N' ', D.Name, N' ', T.Name) AS TenKH
    FROM nums
    JOIN @HOS H ON H.Id = ((nums.n - 1) % @HoCount) + 1
    JOIN @DEMS D ON D.Id = (((nums.n - 1) / @HoCount) % @DemCount) + 1
    JOIN @TENS T ON T.Id = (((nums.n - 1) / (@HoCount * @DemCount)) % @TenCount) + 1
)
INSERT INTO KhachHang (SoDT, TenKH)
SELECT
    g.SoDT,
    g.TenKH
FROM generated g
WHERE NOT EXISTS (
    SELECT 1 FROM KhachHang kh WHERE kh.SoDT = g.SoDT
);
GO

-- 7) Add import orders + lots (history in last 18 months)
DECLARE @RowsToImport INT = 18000;

;WITH nums AS (
    SELECT TOP (@RowsToImport) ROW_NUMBER() OVER (ORDER BY (SELECT NULL)) AS n
    FROM sys.all_objects a CROSS JOIN sys.all_objects b
),
pickBranch AS (
    SELECT MaCN, ROW_NUMBER() OVER (ORDER BY MaCN) AS rn FROM ChiNhanh
),
pickSupplier AS (
    SELECT MaNCC, ROW_NUMBER() OVER (ORDER BY MaNCC) AS rn FROM NhaCungCap WHERE TrangThai = 1
),
pickUser AS (
    SELECT MaND, ROW_NUMBER() OVER (ORDER BY MaND) AS rn FROM NguoiDung WHERE TrangThai = 1
),
pickProduct AS (
    SELECT MaSP, ROW_NUMBER() OVER (ORDER BY MaSP) AS rn FROM SanPham WHERE TrangThai = 1
)
INSERT INTO PhieuNhap (MaND, NgayNhap, TongTien, GhiChu, MaNCC, MaCN)
SELECT
    u.MaND,
    DATEADD(DAY, -1 * (ABS(CHECKSUM(NEWID())) % 540), CAST(GETDATE() AS DATE)),
    0,
    N'Seed operational import',
    s.MaNCC,
    b.MaCN
FROM nums n
JOIN pickBranch b ON b.rn = ((n.n - 1) % (SELECT COUNT(*) FROM pickBranch)) + 1
JOIN pickSupplier s ON s.rn = ((n.n - 1) % (SELECT COUNT(*) FROM pickSupplier)) + 1
JOIN pickUser u ON u.rn = ((n.n - 1) % (SELECT COUNT(*) FROM pickUser)) + 1;
GO

;WITH src AS (
    SELECT TOP (18000)
        pn.MaPN,
        p.MaSP,
        CONCAT(N'LO-', pn.MaPN, N'-', p.MaSP) AS SoLo,
        DATEADD(DAY, 120 + ABS(CHECKSUM(NEWID())) % 720, CAST(pn.NgayNhap AS DATE)) AS HanSuDung,
        80 + ABS(CHECKSUM(NEWID())) % 920 AS SoLuong,
        CAST(12000 + (ABS(CHECKSUM(NEWID())) % 220000) AS DECIMAL(18,0)) AS GiaNhap
    FROM PhieuNhap pn
    JOIN SanPham p ON p.MaSP = ((pn.MaPN % (SELECT COUNT(*) FROM SanPham)) + 1)
    WHERE pn.GhiChu = N'Seed operational import'
)
INSERT INTO LoHang (MaSP, SoLo, HanSuDung, SoLuong, NgayNhap, MaPN, GiaNhap)
SELECT
    s.MaSP, s.SoLo, 
    CASE WHEN s.HanSuDung <= GETDATE() 
              THEN DATEADD(year, 2027 - YEAR(s.HanSuDung), s.HanSuDung)
         WHEN YEAR(s.HanSuDung) = 2026 AND s.HanSuDung < '2026-12-01'
              THEN DATEFROMPARTS(2026, 12, DAY(s.HanSuDung))
         ELSE s.HanSuDung 
    END AS HanSuDung, 
    s.SoLuong, GETDATE(), s.MaPN, s.GiaNhap
FROM src s
WHERE NOT EXISTS (SELECT 1 FROM LoHang l WHERE l.SoLo = s.SoLo);
GO

UPDATE pn
SET TongTien = x.TongTien
FROM PhieuNhap pn
JOIN (
    SELECT l.MaPN, SUM(l.GiaNhap * l.SoLuong) AS TongTien
    FROM LoHang l
    GROUP BY l.MaPN
) x ON x.MaPN = pn.MaPN;
GO

-- 8) Seed branch inventory policy rows
INSERT INTO TonKhoChiNhanh (MaCN, MaSP, TonHienTai, MucTonToiThieu, MucTonMucTieu, SoNgayLeadTime, SoNgayTonAnToan)
SELECT
    cn.MaCN,
    sp.MaSP,
    80 + ABS(CHECKSUM(NEWID())) % 420,
    30 + ABS(CHECKSUM(NEWID())) % 100,
    140 + ABS(CHECKSUM(NEWID())) % 260,
    2 + ABS(CHECKSUM(NEWID())) % 6,
    5 + ABS(CHECKSUM(NEWID())) % 12
FROM ChiNhanh cn
CROSS JOIN (SELECT TOP (220) MaSP FROM SanPham WHERE TrangThai = 1 ORDER BY MaSP) sp
WHERE NOT EXISTS (
    SELECT 1 FROM TonKhoChiNhanh t WHERE t.MaCN = cn.MaCN AND t.MaSP = sp.MaSP
);
GO

INSERT INTO InventoryPolicy (MaSP, MaCN, LeadTimeDays, ServiceLevel, SafetyStock, ReorderPoint, IsActive)
SELECT
    tk.MaSP,
    tk.MaCN,
    tk.SoNgayLeadTime,
    CAST(0.93 + (ABS(CHECKSUM(NEWID())) % 7) * 0.01 AS DECIMAL(5,2)),
    tk.MucTonToiThieu,
    tk.MucTonMucTieu,
    1
FROM TonKhoChiNhanh tk
WHERE NOT EXISTS (
    SELECT 1 FROM InventoryPolicy ip WHERE ip.MaSP = tk.MaSP AND ip.MaCN = tk.MaCN
);
GO

-- 9) Seed invoices + details (last 12 months)
DECLARE @InvoiceCount INT = 48000;

;WITH nums AS (
    SELECT TOP (@InvoiceCount) ROW_NUMBER() OVER (ORDER BY (SELECT NULL)) AS n
    FROM sys.all_objects a CROSS JOIN sys.all_objects b
),
customers AS (
    SELECT MaKH, ROW_NUMBER() OVER (ORDER BY MaKH) AS rn FROM KhachHang
),
users AS (
    SELECT MaND, ROW_NUMBER() OVER (ORDER BY MaND) AS rn
    FROM NguoiDung WHERE TrangThai = 1
),
branches AS (
    SELECT MaCN, ROW_NUMBER() OVER (ORDER BY MaCN) AS rn FROM ChiNhanh WHERE TrangThai = 1
),
products AS (
    SELECT TOP (260) MaSP, GiaBan, ROW_NUMBER() OVER (ORDER BY MaSP) AS rn
    FROM SanPham WHERE TrangThai = 1 ORDER BY MaSP
)
INSERT INTO HoaDon (MaKH, MaND, NgayBan, TongTien, PhuongThucTT, TrangThai, LyDoHuy, LoaiHD, MaCN)
SELECT
    c.MaKH,
    u.MaND,
    DATEADD(DAY, -1 * (ABS(CHECKSUM(NEWID())) % 365), CAST(GETDATE() AS DATE)),
    0,
    CASE ((ABS(CHECKSUM(NEWID())) % 3) + 1)
        WHEN 1 THEN N'TienMat'
        WHEN 2 THEN N'QR'
        ELSE N'ChuyenKhoan'
    END,
    N'Thanh cong',
    N'SEED44',
    N'SALE',
    b.MaCN
FROM nums n
JOIN branches b ON b.rn = ((n.n - 1) % (SELECT COUNT(*) FROM branches)) + 1
JOIN users u ON u.rn = ((n.n - 1) % (SELECT COUNT(*) FROM users)) + 1
JOIN customers c ON c.rn = ((n.n - 1) % (SELECT COUNT(*) FROM customers)) + 1;
GO

;WITH newHD AS (
    SELECT MaHD
    FROM HoaDon
    WHERE LyDoHuy = N'SEED44'
),
lineNums AS (
    SELECT v.i FROM (VALUES (1),(2),(3),(4)) v(i)
),
invoiceLines AS (
    SELECT 
        h.MaHD,
        ABS(CHECKSUM(NEWID())) AS RandVal
    FROM newHD h
    CROSS JOIN lineNums ln
    WHERE ln.i <= (1 + ABS(CHECKSUM(NEWID())) % 3)
),
products AS (
    SELECT MaSP, GiaBan, ROW_NUMBER() OVER (ORDER BY MaSP) AS rn
    FROM SanPham WHERE TrangThai = 1
),
selectedProducts AS (
    SELECT 
        il.MaHD,
        p.MaSP,
        p.GiaBan,
        ABS(CHECKSUM(NEWID())) AS LotRandVal
    FROM invoiceLines il
    CROSS APPLY (
        SELECT TOP 1 MaSP, GiaBan
        FROM products 
        WHERE rn = (il.RandVal % (SELECT COUNT(*) FROM products)) + 1
    ) p
),
finalLines AS (
    SELECT
        sp.MaHD,
        lot.MaLo,
        sp.MaSP,
        qty.SoLuong,
        sp.GiaBan,
        lot.GiaNhap,
        sp.GiaBan * qty.SoLuong AS ThanhTien
    FROM selectedProducts sp
    CROSS APPLY (
        SELECT TOP 1 l.MaLo, l.GiaNhap
        FROM LoHang l
        WHERE l.MaSP = sp.MaSP
        ORDER BY NEWID()
    ) lot
    CROSS APPLY (
        SELECT 1 + (sp.LotRandVal % 6) AS SoLuong
    ) qty
)
INSERT INTO ChiTietHoaDon (MaHD, MaLo, MaSP, SoLuong, DonGia, GiaVon, ThanhTien)
SELECT MaHD, MaLo, MaSP, SoLuong, GiaBan, GiaNhap, ThanhTien
FROM finalLines;
GO

UPDATE hd
SET TongTien = x.TongTien
FROM HoaDon hd
JOIN (
    SELECT MaHD, SUM(ThanhTien) AS TongTien
    FROM ChiTietHoaDon
    GROUP BY MaHD
) x ON x.MaHD = hd.MaHD
WHERE hd.LyDoHuy = N'SEED44';
GO

-- 10) Refresh datamart + forecasting + optimization
DECLARE @seedToday DATE = CAST(GETDATE() AS DATE);
DECLARE @seedFrom365 DATE = DATEADD(DAY, -365, @seedToday);

EXEC sp_DemandPlanning_RefreshDataMart @FromDate = @seedFrom365, @ToDate = @seedToday;
EXEC sp_DemandPlanning_GenerateForecast @HorizonDays = 30, @LookbackDays = 60;
EXEC sp_DemandPlanning_RunOptimization @HorizonDays = 30;
GO

INSERT INTO SystemLogs (MaND, TenUser, HanhDong, DoiTuong, ChiTiet, ThoiGian)
SELECT TOP 1
    u.MaND,
    COALESCE(u.HoTen, u.TenDangNhap),
    N'SEED_LARGE_DATA_V1',
    N'DATABASE',
    N'Seed large operational dataset completed',
    GETDATE()
FROM NguoiDung u
ORDER BY u.MaND;
GO

PRINT N'44_seed_large_operational_data.sql completed';
GO

