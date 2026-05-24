
USE QuanLyCuaHangThuoc;
SET QUOTED_IDENTIFIER ON;
SET ANSI_NULLS ON;

-- Create a temporary table with a large variety of realistic pharmacy product names
DECLARE @RealNames TABLE (Id INT IDENTITY(1,1), Name NVARCHAR(100));

INSERT INTO @RealNames (Name) VALUES 
(N'Alpha Choay (hộp 30 viên)'),
(N'Ameflu (Trị cảm cúm)'),
(N'Bisolvon 8mg (Tan đờm)'),
(N'Cetirizin 10mg (Chống dị ứng)'),
(N'Daflon 500mg (Trợ tĩnh mạch)'),
(N'Edoz (Bột sủi tiêu hóa)'),
(N'Fugacar (Trị giun sán)'),
(N'Ginkgo Biloba 120mg (Bổ não)'),
(N'Heviho (Trị viêm họng)'),
(N'Ibuprofen 400mg (Giảm đau)'),
(N'Kaopectate (Trị tiêu chảy)'),
(N'Loratadin 10mg (Dị ứng)'),
(N'Maalox (Trị dạ dày)'),
(N'Natri Clorid 0.9% 500ml'),
(N'Omeprazol 20mg (Dạ dày)'),
(N'Prospan (Siro ho thảo dược)'),
(N'Quamatel 20mg (Dạ dày)'),
(N'Rhinocort Aqua (Xịt mũi)'),
(N'Strepsils Extra (Kẹo ngậm ho)'),
(N'Toplexil (Siro ho)'),
(N'Urisept (Trị viêm tiết niệu)'),
(N'Voltaren Emulgel 20g (Bôi xương khớp)'),
(N'Vitamin B1 250mg'),
(N'Vitamin B6 250mg'),
(N'Vitamin B12 (Ống)'),
(N'Xisat (Xịt mũi nước biển sâu)'),
(N'Yumangel (Thuốc dạ dày chữ Y)'),
(N'Zinnat 500mg (Kháng sinh)'),
(N'Actapulgite (Trị tiêu chảy gốc mỏ)'),
(N'Boganic (Bổ gan Traphaco)'),
(N'C sủi MyVita (Hương cam)'),
(N'Dầu gió xanh Thiên Ân 24ml'),
(N'Efferalgan 500mg (Viên sủi giảm đau)'),
(N'Fucidin 15g (Kem bôi ngoài da)'),
(N'Glucosamine 1500mg (Xương khớp)'),
(N'Hapacol 650 (Giảm đau hạ sốt)'),
(N'Hoạt huyết dưỡng não Traphaco'),
(N'Gaviscon (Trị trào ngược dạ dày)'),
(N'Klavunamox 1000mg (Kháng sinh)'),
(N'Levofloxacin 500mg'),
(N'Men vi sinh Enterogermina (Ống)'),
(N'Nước súc miệng Listerine 750ml'),
(N'Otrivin 0.1% (Thuốc nhỏ mũi)'),
(N'Pharmaton (Sâm bổ lượng)'),
(N'Remos (Xịt chống muỗi)'),
(N'Salonpas (Cao dán giảm đau)'),
(N'Telfast 180mg (Dị ứng)'),
(N'Urgo (Băng cá nhân chống thấm)'),
(N'V.Rohto (Thuốc nhỏ mắt)'),
(N'Xatral XL 10mg (Trị phì đại tuyến tiền liệt)'),
(N'Zecuf (Kẹo ngậm thảo dược)'),
(N'Amlodipin 5mg (Huyết áp)'),
(N'B Complex C (Hộp 100 viên)'),
(N'Canxi Corbiere 10ml (Ống)'),
(N'Dulcolax 5mg (Trị táo bón)'),
(N'Enat 400 (Vitamin E tự nhiên)'),
(N'Fosfomycin 3g (Nhiễm trùng tiết niệu)'),
(N'Gynofar (Dung dịch vệ sinh)'),
(N'Hiruscar (Gel trị sẹo)'),
(N'Imodium 2mg (Cầm tiêu chảy)'),
(N'Kẽm Gluconat (Bổ sung kẽm)'),
(N'Lacto Forte (Men vi sinh)'),
(N'Magne B6 (Giảm mệt mỏi)'),
(N'Nifedipin 10mg (Huyết áp)'),
(N'Oresol 245 (Cam)'),
(N'Paracetamol 500mg (Domesco)'),
(N'Rowachol (Trị sỏi mật)'),
(N'Siro ho Bạch Long Thủy'),
(N'Thuốc say tàu xe (Ariel)'),
(N'Vitamin 3B (B1, B6, B12)'),
(N'Kem bôi Trangala'),
(N'Mentholatum (Kem bôi côn trùng cắn)');

-- Count available names
DECLARE @NameCount INT;
SELECT @NameCount = COUNT(*) FROM @RealNames;

-- Update the remaining 'Sản phẩm điều trị %' randomly using the pool of real names
-- Since a product might need a unique name, we will append a small unique suffix if we run out of names,
-- but practically, giving them real names with a random number is acceptable.
-- To make them clean, we will map sequentially by taking ROW_NUMBER() modulo @NameCount.

;WITH Targets AS (
    SELECT MaSP, ROW_NUMBER() OVER(ORDER BY MaSP) as Rn
    FROM SanPham
    WHERE TenSP LIKE N'Sản phẩm điều trị %' OR TenSP LIKE N'Sáº£n pháº©m%'
)
UPDATE S
SET S.TenSP = R.Name + N' (Mẫu ' + CAST(T.Rn AS NVARCHAR) + N')'
FROM SanPham S
JOIN Targets T ON S.MaSP = T.MaSP
JOIN @RealNames R ON R.Id = ((T.Rn - 1) % @NameCount) + 1;

PRINT 'Update completed successfully.';

