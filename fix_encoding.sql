
USE QuanLyCuaHangThuoc;
SET QUOTED_IDENTIFIER ON;
SET ANSI_NULLS ON;

UPDATE SanPham SET TenSP = REPLACE(CAST(TenSP AS NVARCHAR(MAX)), N'Sáº£n pháº©m Ä‘iá» u trá»‹', N'Sản phẩm điều trị');
UPDATE SanPham SET TenSP = REPLACE(CAST(TenSP AS NVARCHAR(MAX)), N'Thuá»‘c cáº£m cĂºm', N'Thuốc cảm cúm');
UPDATE SanPham SET TenSP = REPLACE(CAST(TenSP AS NVARCHAR(MAX)), N'NÆ°á»›c muá»‘i sinh lĂ½', N'Nước muối sinh lý');
UPDATE SanPham SET TenSP = REPLACE(CAST(TenSP AS NVARCHAR(MAX)), N'Thuá»‘c giáº£m Ä‘au háº¡ sá»‘t', N'Thuốc giảm đau hạ sốt');
UPDATE SanPham SET TenSP = REPLACE(CAST(TenSP AS NVARCHAR(MAX)), N'Trá»‹ tiĂªu cháº£y', N'Trị tiêu chảy');
UPDATE SanPham SET TenSP = REPLACE(CAST(TenSP AS NVARCHAR(MAX)), N'VÄ©', N'Vỉ');
UPDATE SanPham SET TenSP = REPLACE(CAST(TenSP AS NVARCHAR(MAX)), N'KhĂ¡ng sinh', N'Kháng sinh');
UPDATE SanPham SET TenSP = REPLACE(CAST(TenSP AS NVARCHAR(MAX)), N'Thuá»‘c ho bá»• pháº¿', N'Thuốc ho bổ phế');
UPDATE SanPham SET TenSP = REPLACE(CAST(TenSP AS NVARCHAR(MAX)), N'BĂ¹ nÆ°á»›c', N'Bù nước');
UPDATE SanPham SET TenSP = REPLACE(CAST(TenSP AS NVARCHAR(MAX)), N'Thuá»‘c nhá»  máº¯t', N'Thuốc nhỏ mắt');
UPDATE SanPham SET TenSP = REPLACE(CAST(TenSP AS NVARCHAR(MAX)), N'BÄƒng cĂ¡ nhĂ¢n', N'Băng cá nhân');
UPDATE SanPham SET TenSP = REPLACE(CAST(TenSP AS NVARCHAR(MAX)), N'Há»™p', N'Hộp');
UPDATE SanPham SET TenSP = REPLACE(CAST(TenSP AS NVARCHAR(MAX)), N'Trá»‹ cáº£m', N'Trị cảm');
UPDATE SanPham SET TenSP = REPLACE(CAST(TenSP AS NVARCHAR(MAX)), N'á» ng', N'Ống');
UPDATE SanPham SET TenSP = REPLACE(CAST(TenSP AS NVARCHAR(MAX)), N'ViĂªn sá»§i', N'Viên sủi');
UPDATE SanPham SET TenSP = REPLACE(CAST(TenSP AS NVARCHAR(MAX)), N'Chá»¯ P', N'Chữ P');
UPDATE SanPham SET TenSP = REPLACE(CAST(TenSP AS NVARCHAR(MAX)), N'Dáº¡ dĂ y', N'Dạ dày');
UPDATE SanPham SET TenSP = REPLACE(CAST(TenSP AS NVARCHAR(MAX)), N'Ä áº·c trá»‹', N'Đặc trị');
UPDATE SanPham SET TenSP = REPLACE(CAST(TenSP AS NVARCHAR(MAX)), N'Dáº§u giĂ³ xanh ThiĂªn Ă‚n', N'Dầu gió xanh Thiên Ân');
UPDATE SanPham SET TenSP = REPLACE(CAST(TenSP AS NVARCHAR(MAX)), N'Thuá»‘c bĂ´i da', N'Thuốc bôi da');
UPDATE SanPham SET TenSP = REPLACE(CAST(TenSP AS NVARCHAR(MAX)), N'Ä á» ', N'Đỏ');

