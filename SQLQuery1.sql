
-- 1. Bảng Role
CREATE TABLE Role (
    rl_id INT IDENTITY(1,1) PRIMARY KEY,
    MoTa NVARCHAR(50),
    CapPhep NVARCHAR(MAX)
);
GO

-- 2. Bảng VaiTro
CREATE TABLE VaiTro (
    vt_id INT IDENTITY(1,1) PRIMARY KEY,
    TenVaiTro NVARCHAR(50)
);
GO

-- 3. Bảng TaiKhoan
CREATE TABLE TaiKhoan (
    tk_id INT IDENTITY(1,1) PRIMARY KEY,
    HoVaTen NVARCHAR(100),
    Email VARCHAR(100) UNIQUE,
    MatKhau VARCHAR(255),
    role_id INT,
    FOREIGN KEY (role_id) REFERENCES Role(rl_id)
);
GO

-- 4. Bảng Users
CREATE TABLE Users (
    user_id INT IDENTITY(1,1) PRIMARY KEY,
    HoVaTen NVARCHAR(100),
    Email VARCHAR(100) UNIQUE,
    MatKhau VARCHAR(255),
    SoDienThoai VARCHAR(20),
    DiaChi NVARCHAR(MAX),
    AnhDaiDien NVARCHAR(MAX),
    vt_id INT DEFAULT 1,
    NgayTao DATETIME DEFAULT GETDATE()
);
GO

-- 5. Bảng DanhMucSp
CREATE TABLE DanhMucSp (
    dm_id INT IDENTITY(1,1) PRIMARY KEY,
    TieuDe NVARCHAR(255),
    MoTa NVARCHAR(MAX),
    SoLuong INT DEFAULT 0,
    HinhAnh NVARCHAR(MAX),
    parent_id INT NULL
);
GO

-- 6. Bảng SanPham
CREATE TABLE SanPham (
    sp_id INT IDENTITY(1,1) PRIMARY KEY,
    TieuDe NVARCHAR(255),
    MoTa NVARCHAR(MAX),
    Gia DECIMAL(18, 0),
    SoLuong INT,
    HinhAnh NVARCHAR(MAX),
    PhanTramGiam INT DEFAULT 0,
    dm_id INT,
    NgayTao DATETIME DEFAULT GETDATE(),
    FOREIGN KEY (dm_id) REFERENCES DanhMucSp(dm_id)
);
GO

-- 7. Bảng NguonGocSp
CREATE TABLE NguonGocSp (
    ng_id INT IDENTITY(1,1) PRIMARY KEY,
    sp_id INT,
    TenNongTrai NVARCHAR(255),
    DiaChiNongTrai NVARCHAR(MAX),
    NgayThuHoach DATETIME,
    QuyTrinhCanhTac NVARCHAR(MAX),
    HinhAnhChungNhan NVARCHAR(MAX),
    FOREIGN KEY (sp_id) REFERENCES SanPham(sp_id)
);
GO

-- 8. Bảng QRCode
CREATE TABLE QRCode (
    qr_id INT IDENTITY(1,1) PRIMARY KEY,
    sp_id INT,
    GiaTriQR NVARCHAR(MAX),
    NgayTao DATETIME DEFAULT GETDATE(),
    FOREIGN KEY (sp_id) REFERENCES SanPham(sp_id)
);
GO

-- 9. Bảng Voucher
CREATE TABLE Voucher (
    v_id INT IDENTITY(1,1) PRIMARY KEY,
    MaGiamGia VARCHAR(50),
    GiaTriGiam DECIMAL(18, 0),
    NgayBatDau DATETIME,
    NgayKetThuc DATETIME
);
GO

-- 10. Bảng GioHang
CREATE TABLE GioHang (
    GH_id INT IDENTITY(1,1) PRIMARY KEY,
    user_id INT,
    NgayTao DATETIME DEFAULT GETDATE(),
    FOREIGN KEY (user_id) REFERENCES Users(user_id)
);
GO

-- 11. Bảng ChiTietGio
CREATE TABLE ChiTietGio (
    ctg_id INT IDENTITY(1,1) PRIMARY KEY,
    GH_id INT,
    sp_id INT,
    SoLuong INT,
    FOREIGN KEY (GH_id) REFERENCES GioHang(GH_id),
    FOREIGN KEY (sp_id) REFERENCES SanPham(sp_id)
);
GO

-- 12. Bảng DonHang
CREATE TABLE DonHang (
    Dh_id INT IDENTITY(1,1) PRIMARY KEY,
    user_id INT,
    NgayDat DATETIME DEFAULT GETDATE(),
    TongTien DECIMAL(18, 0),
    TrangThai NVARCHAR(50),
    PhuongThucTT NVARCHAR(50),
    GhiChu NVARCHAR(MAX),
    FOREIGN KEY (user_id) REFERENCES Users(user_id)
);
GO

-- 13. Bảng ChiTietDon
CREATE TABLE ChiTietDon (
    ctd_id INT IDENTITY(1,1) PRIMARY KEY,
    Dh_id INT,
    sp_id INT,
    Gia DECIMAL(18, 0),
    SoLuong INT,
    FOREIGN KEY (Dh_id) REFERENCES DonHang(Dh_id),
    FOREIGN KEY (sp_id) REFERENCES SanPham(sp_id)
);
GO

-- 14. Bảng ThanhToan
CREATE TABLE ThanhToan (
    tt_id INT IDENTITY(1,1) PRIMARY KEY,
    Dh_id INT,
    SoTien DECIMAL(18, 0),
    PhuongThuc NVARCHAR(50),
    TrangThai NVARCHAR(50),
    NgayThanhToan DATETIME,
    FOREIGN KEY (Dh_id) REFERENCES DonHang(Dh_id)
);
GO

-- 15. Bảng QuenMatKhau
CREATE TABLE QuenMatKhau (
    qmk_id INT IDENTITY(1,1) PRIMARY KEY,
    Email VARCHAR(100),
    OTP VARCHAR(10),
    ThoiGianHetHan DATETIME
);
GO

-- 16. Bảng NhatKyHanhVi
CREATE TABLE NhatKyHanhVi (
    nk_id INT IDENTITY(1,1) PRIMARY KEY,
    user_id INT,
    sp_id INT,
    HanhDong NVARCHAR(50),
    ThoiGian DATETIME DEFAULT GETDATE(),
    FOREIGN KEY (user_id) REFERENCES Users(user_id)
);
GO

-- 17. Bảng GoiY_AI
CREATE TABLE GoiY_AI (
    gy_id INT IDENTITY(1,1) PRIMARY KEY,
    user_id INT,
    DanhSachSP_GoiY NVARCHAR(MAX),
    NgayCapNhat DATETIME DEFAULT GETDATE(),
    FOREIGN KEY (user_id) REFERENCES Users(user_id)
);
GO

-- 18. Bảng BaiViet
CREATE TABLE BaiViet (
    bv_id INT IDENTITY(1,1) PRIMARY KEY,
    TieuDe NVARCHAR(255),
    NoiDung NVARCHAR(MAX),
    HinhAnh NVARCHAR(MAX),
    NgayDang DATETIME DEFAULT GETDATE()
);
GO

-- 19. Bảng Banner
CREATE TABLE Banner (
    bn_id INT IDENTITY(1,1) PRIMARY KEY,
    TieuDe NVARCHAR(255),
    HinhAnh NVARCHAR(MAX),
    ViTriHienThi NVARCHAR(50)
);
GO

-- 20. Bảng CauHinhChung
CREATE TABLE CauHinhChung (
    id INT IDENTITY(1,1) PRIMARY KEY,
    TenWebsite NVARCHAR(255),
    Logo NVARCHAR(MAX),
    Hotline VARCHAR(20),
    EmailLienHe VARCHAR(100),
    DiaChi NVARCHAR(MAX)
);
GO

-- 21. Bảng CauHinhHeThong
CREATE TABLE CauHinhHeThong (
    ch_id INT IDENTITY(1,1) PRIMARY KEY,
    MaCauHinh VARCHAR(50),
    GiaTri NVARCHAR(MAX),
    MoTa NVARCHAR(255)
);
GO

-- =============================================
-- PHẦN 3: DATA SEEDING (DỮ LIỆU MẪU)
-- =============================================

-- 1. Role & VaiTro
INSERT INTO Role (MoTa) VALUES (N'Admin'), (N'NhanVien');
INSERT INTO VaiTro (TenVaiTro) VALUES (N'ThanhVien'), (N'VIP');

-- 2. TaiKhoan & Users (Pass: 123)
INSERT INTO TaiKhoan (HoVaTen, Email, MatKhau, role_id) VALUES 
(N'Admin Tổng', 'admin', '123', 1);

INSERT INTO Users (HoVaTen, Email, MatKhau, SoDienThoai, DiaChi) VALUES
(N'Khách Hàng A', 'khach', '123', '0901234567', N'Đà Nẵng');

-- 3. DanhMucSp
INSERT INTO DanhMucSp (TieuDe, SoLuong) VALUES 
(N'Trái cây nhập khẩu', 10), (N'Rau củ sạch', 20), (N'Hạt dinh dưỡng', 5);

-- 4. SanPham (Data chuẩn cho Web Form)
INSERT INTO SanPham (TieuDe, Gia, SoLuong, dm_id, HinhAnh, PhanTramGiam) VALUES
(N'Nho xanh Mỹ', 120000, 50, 1, 'https://fruitio.monamedia.net/wp-content/uploads/2024/04/organic2-product-1.jpg', 10),
(N'Đào Nhật Bản', 280000, 30, 1, 'https://fruitio.monamedia.net/wp-content/uploads/2024/04/organic2-product-2.jpg', 15),
(N'Chanh dây', 90000, 100, 2, 'https://fruitio.monamedia.net/wp-content/uploads/2024/04/organic2-product-3.jpg', 0),
(N'Chuối Laba', 25000, 200, 2, 'https://fruitio.monamedia.net/wp-content/uploads/2024/04/organic2-product-4.jpg', 0),
(N'Dưa leo Baby', 35000, 150, 2, 'https://fruitio.monamedia.net/wp-content/uploads/2024/04/organic2-product-5.jpg', 5),
(N'Ớt chuông', 60000, 80, 2, 'https://fruitio.monamedia.net/wp-content/uploads/2024/04/organic2-product-6.jpg', 0),
(N'Dừa xiêm', 15000, 300, 1, 'https://fruitio.monamedia.net/wp-content/uploads/2024/04/organic2-product-7.jpg', 0),
(N'Súp lơ xanh', 45000, 60, 2, 'https://fruitio.monamedia.net/wp-content/uploads/2024/04/organic2-product-8.jpg', 0);

-- 5. NguonGocSp
INSERT INTO NguonGocSp (sp_id, TenNongTrai, QuyTrinhCanhTac) VALUES
(1, N'Sun World Farm', N'GlobalGAP'), (2, N'Yamanashi Farm', N'Organic');

-- 6. DonHang
INSERT INTO DonHang (user_id, TongTien, TrangThai, PhuongThucTT, NgayDat) VALUES
(1, 275000, N'Chờ xác nhận', N'COD', GETDATE()),
(1, 500000, N'Đã giao', N'MOMO', DATEADD(day, -3, GETDATE()));

-- 7. ChiTietDon
INSERT INTO ChiTietDon (Dh_id, sp_id, Gia, SoLuong) VALUES
(1, 1, 120000, 2), (1, 5, 35000, 1), (2, 2, 280000, 2);

-- Bật lại kiểm tra khóa ngoại sau khi xong
EXEC sp_msforeachtable "ALTER TABLE ? WITH CHECK CHECK CONSTRAINT all"
GO

PRINT N'Đã tạo thành công 21 bảng SQL Server và dữ liệu mẫu!';