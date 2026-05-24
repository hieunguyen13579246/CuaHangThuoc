USE QuanLyCuaHangThuoc;
SET QUOTED_IDENTIFIER ON;
SET ANSI_NULLS ON;

-- 1. Tables of Vietnamese name components for customers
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

-- Update customers who have placeholder names
;WITH CustToUpdate AS (
    SELECT 
        MaKH, 
        TenKH,
        ((MaKH - 1) % @HoCount) + 1 AS HoId,
        (((MaKH - 1) / @HoCount) % @DemCount) + 1 AS DemId,
        (((MaKH - 1) / (@HoCount * @DemCount)) % @TenCount) + 1 AS TenId
    FROM KhachHang
    WHERE TenKH LIKE N'Khach hang %' 
       OR TenKH LIKE N'Khách hàng %'
)
UPDATE C
SET C.TenKH = CONCAT(H.Name, N' ', D.Name, N' ', T.Name)
FROM CustToUpdate C
JOIN @HOS H ON H.Id = C.HoId
JOIN @DEMS D ON D.Id = C.DemId
JOIN @TENS T ON T.Id = C.TenId;

PRINT 'Customer names update completed.';

-- 2. Tables of realistic medicine brand/generic names and variations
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

-- Update products who have placeholder names
;WITH ProdToUpdate AS (
    SELECT 
        MaSP, 
        TenSP,
        ROW_NUMBER() OVER (ORDER BY MaSP) AS rn
    FROM SanPham
    WHERE TenSP LIKE N'Thuoc tong hop %' 
       OR TenSP LIKE N'Sản phẩm điều trị %'
       OR TenSP LIKE N'Sáº£n pháº©m %'
)
UPDATE P
SET P.TenSP = CONCAT(B.Name, N' ', V.Name)
FROM ProdToUpdate P
JOIN @BRANDS B ON B.Id = ((P.rn - 1) % @BrandCount) + 1
JOIN @VARIATIONS V ON V.Id = (((P.rn - 1) / @BrandCount) % @VarCount) + 1;

PRINT 'Medicine names update completed.';
GO
