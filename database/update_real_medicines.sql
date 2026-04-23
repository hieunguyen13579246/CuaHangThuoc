USE QuanLyCuaHangThuoc;
GO

DECLARE @Names TABLE (Id INT IDENTITY(1,1), Name NVARCHAR(100));
INSERT INTO @Names (Name) VALUES
(N'Panadol Extra 500mg (Đỏ)'),
(N'Thuốc cảm cúm Tiffy Dey'),
(N'Nước muối sinh lý Natri Clorid 0.9%'),
(N'Thuốc giảm đau hạ sốt Hapacol 250'),
(N'Berberin 10mg (Trị tiêu chảy)'),
(N'Paracetamol 500mg (Vĩ)'),
(N'Amoxicillin 500mg (Kháng sinh)'),
(N'Vitamin C 500mg'),
(N'Thuốc ho bổ phế Nam Hà'),
(N'Oresol 245 (Bù nước)'),
(N'Thuốc nhỏ mắt Osla'),
(N'Băng cá nhân Urgo (Hộp)'),
(N'Decolgen ND (Trị cảm)'),
(N'Siro ho Astex (Chai)'),
(N'Canxi Corbiere (Ống)'),
(N'Viên sủi Plusssz Orange'),
(N'Chữ P - Phosphalugel (Dạ dày)'),
(N'Smecta (Đặc trị tiêu chảy)'),
(N'Dầu gió xanh Thiên Ân'),
(N'Thuốc bôi da Gentrisone');

-- Update 20 first dummy products
SET QUOTED_IDENTIFIER ON;
SET ANSI_NULLS ON;

;WITH ToUpdate AS (
    SELECT TOP 20 MaSP, TenSP, ROW_NUMBER() OVER (ORDER BY MaSP) as rn
    FROM SanPham
    WHERE TenSP LIKE N'Thuoc tong hop%'
)
UPDATE ToUpdate
SET TenSP = (SELECT Name FROM @Names WHERE Id = ToUpdate.rn);

-- Rename remaining ones a bit better
UPDATE SanPham 
SET TenSP = REPLACE(TenSP, N'Thuoc tong hop', N'Sản phẩm điều trị')
WHERE TenSP LIKE N'Thuoc tong hop%';
GO

