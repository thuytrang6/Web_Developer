Create database QLSach
use QLSach
-- ========================================
-- TẠO CÁC BẢNG CHÍNH
-- ========================================

-- Thêm bảng Nhà Xuất Bản (tblNXB)
CREATE TABLE tblNXB (
    MaNXB INT IDENTITY(1,1) PRIMARY KEY,
    TenNXB NVARCHAR(100),
    DiaChi NVARCHAR(255),
    DienThoai NVARCHAR(20)
);

CREATE TABLE tblLoaiSach (
    MaLoai INT IDENTITY(1,1) PRIMARY KEY,
    TenLoai NVARCHAR(100),
    GhiChu NVARCHAR(255)
);

CREATE TABLE tblSach (
    MaSach INT IDENTITY(1,1) PRIMARY KEY,
    TenSach NVARCHAR(200),
    NamXB INT,
    SoTrang INT,
    GiaBan DECIMAL(18,2),
    NoiDung NVARCHAR(MAX),
	AnhBia NVARCHAR(255),
    LoaiSach INT FOREIGN KEY REFERENCES tblLoaiSach(MaLoai),
    -- Thêm khóa ngoại tham chiếu đến bảng tblNXB
    NXB INT FOREIGN KEY REFERENCES tblNXB(MaNXB)
);

CREATE TABLE tblHinhAnh (
    ID INT IDENTITY(1,1) PRIMARY KEY,
    MaSach INT FOREIGN KEY REFERENCES tblSach(MaSach),
    HinhAnh NVARCHAR(255)
);

CREATE TABLE tblKhachHang (
    MaKH INT IDENTITY(1,1) PRIMARY KEY,
    TenKH NVARCHAR(100),
    MatKhau NVARCHAR(100),
    GioiTinh NVARCHAR(10),
    NamSinh INT,
    Avarta NVARCHAR(255),
    DienThoai NVARCHAR(20),
    Email NVARCHAR(100),
    DiaChi NVARCHAR(255)
);

CREATE TABLE tblVaiTro (
    IDVaiTro INT IDENTITY(1,1) PRIMARY KEY,
    TenVaiTro NVARCHAR(50),
    MoTa NVARCHAR(255)
);

CREATE TABLE tblNhanVien (
    MaNV INT IDENTITY(1,1) PRIMARY KEY,
    MatKhau NVARCHAR(100),
    TenNV NVARCHAR(100),
    GioiTinh NVARCHAR(10),
    NamSinh INT,
    VaiTro INT FOREIGN KEY REFERENCES tblVaiTro(IDVaiTro)
);

CREATE TABLE tblTinhTrang (
    ID INT IDENTITY(1,1) PRIMARY KEY,
    TinhTrangHoaDon NVARCHAR(50)
);

CREATE TABLE tblHoaDon (
    MaHD INT IDENTITY(1,1) PRIMARY KEY,
    MaKH INT FOREIGN KEY REFERENCES tblKhachHang(MaKH),
    MaNV INT FOREIGN KEY REFERENCES tblNhanVien(MaNV),
    NgayLap DATETIME,
    TongTien DECIMAL(18,2),
    TinhTrang INT FOREIGN KEY REFERENCES tblTinhTrang(ID),
    DiaChiGiaoHang NVARCHAR(255),
    DaThanhToan BIT
);

CREATE TABLE tblChiTietHoaDon (
    MaHD INT FOREIGN KEY REFERENCES tblHoaDon(MaHD),
    MaSach INT FOREIGN KEY REFERENCES tblSach(MaSach),
    SoLuong INT,
    GiaBan DECIMAL(18,2),
    PRIMARY KEY (MaHD, MaSach)
);


-- ========================================
-- DỮ LIỆU MẪU
-- ========================================

-- Nhà Xuất Bản (MaNXB là IDENTITY)
INSERT INTO tblNXB (TenNXB, DiaChi, DienThoai)
VALUES (N'Nhà Xuất Bản Trẻ', N'TP. Hồ Chí Minh', '02838227490'); -- MaNXB = 1
INSERT INTO tblNXB (TenNXB, DiaChi, DienThoai)
VALUES (N'Nhà Xuất Bản Giáo Dục', N'Hà Nội', '02438515320'); -- MaNXB = 2
INSERT INTO tblNXB (TenNXB, DiaChi, DienThoai)
VALUES (N'NXB Tổng Hợp TP.HCM', N'TP. Hồ Chí Minh', '02838225340'); -- MaNXB = 3

-- Loại Sách (MaLoai là IDENTITY)
INSERT INTO tblLoaiSach (TenLoai, GhiChu)
VALUES (N'Tiểu thuyết', N'Văn học hư cấu'); -- MaLoai = 1
INSERT INTO tblLoaiSach (TenLoai, GhiChu)
VALUES (N'Giáo trình', N'Sách học tập'); -- MaLoai = 2
INSERT INTO tblLoaiSach (TenLoai, GhiChu)
VALUES (N'Kinh doanh - Làm giàu', N'Sách phát triển cá nhân'); -- MaLoai = 3
INSERT INTO tblLoaiSach (TenLoai, GhiChu)
VALUES (N'Truyện tranh', N'Giải trí'); -- MaLoai = 4

-- Sách (MaSach là IDENTITY, sử dụng LoaiSach, NXB là khóa ngoại)
-- LoaiSach 1: Tiểu thuyết, 2: Giáo trình, 3: Kinh doanh, 4: Truyện tranh
-- NXB 1: NXB Trẻ, 2: NXB Giáo Dục, 3: NXB Tổng Hợp
INSERT INTO tblSach (TenSach, NamXB, SoTrang, GiaBan, NoiDung, LoaiSach, AnhBia, NXB)
VALUES (N'Đắc Nhân Tâm', 2010, 300, 75000, N'Sách phát triển bản thân, nghệ thuật ứng xử', 3,  N'dacnhantam.jpg', 1); -- MaSach = 1
INSERT INTO tblSach (TenSach, NamXB, SoTrang, GiaBan, NoiDung, LoaiSach, AnhBia, NXB)
VALUES (N'Toán cao cấp A1', 2018, 500, 95000, N'Giáo trình toán đại học', 2, N'toancaocap.jpg', 2); -- MaSach = 2
INSERT INTO tblSach (TenSach, NamXB, SoTrang, GiaBan, NoiDung, LoaiSach, AnhBia, NXB)
VALUES (N'Nhà giả kim', 2005, 250, 60000, N'Tiểu thuyết nổi tiếng về ước mơ và định mệnh', 1, N'nhagiakim.jpg', 1); -- MaSach = 3
INSERT INTO tblSach (TenSach, NamXB, SoTrang, GiaBan, NoiDung, LoaiSach, AnhBia, NXB)
VALUES (N'Lịch sử Việt Nam', 2020, 650, 120000, N'Giáo trình lịch sử cơ bản', 2, N'lichsuvn.jpg', 2); -- MaSach = 4
INSERT INTO tblSach (TenSach, NamXB, SoTrang, GiaBan, NoiDung, LoaiSach, AnhBia, NXB)
VALUES (N'Doremon tập 1', 2015, 180, 25000, N'Truyện tranh về chú mèo máy Doremon', 4, N'doremon1.jpg', 3); -- MaSach = 5

-- Hình Ảnh (ID là IDENTITY, sử dụng MaSach là khóa ngoại)
-- Thêm nhiều ảnh hơn
INSERT INTO tblHinhAnh (MaSach, HinhAnh) VALUES (1, N'dacnhantam_bia.jpg');
INSERT INTO tblHinhAnh (MaSach, HinhAnh) VALUES (1, N'dacnhantam_trang1.jpg');
INSERT INTO tblHinhAnh (MaSach, HinhAnh) VALUES (2, N'toancaocap_bia.jpg');
INSERT INTO tblHinhAnh (MaSach, HinhAnh) VALUES (3, N'nhagiakim_bia.jpg');
INSERT INTO tblHinhAnh (MaSach, HinhAnh) VALUES (4, N'lichsuvn_bia.jpg');
INSERT INTO tblHinhAnh (MaSach, HinhAnh) VALUES (5, N'doremon1_bia.jpg');

-- Khách Hàng (MaKH là IDENTITY)
INSERT INTO tblKhachHang (TenKH, MatKhau, GioiTinh, NamSinh, Avarta, DienThoai, Email, DiaChi)
VALUES (N'Nguyễn Văn A', N'123456', N'Nam', 1995, N'avt1.jpg', '0909123456', 'a@gmail.com', N'200 Nguyễn Xí, HCM'); -- MaKH = 1
INSERT INTO tblKhachHang (TenKH, MatKhau, GioiTinh, NamSinh, Avarta, DienThoai, Email, DiaChi)
VALUES (N'Lê Thị B', N'abcdef', N'Nữ', 1998, N'avt2.jpg', '0911222333', 'b@gmail.com', N'15 Cầu Giấy, HN'); -- MaKH = 2
INSERT INTO tblKhachHang (TenKH, MatKhau, GioiTinh, NamSinh, Avarta, DienThoai, Email, DiaChi)
VALUES (N'Trần Minh K', N'kieuhoa', N'Nam', 2000, N'avt3.jpg', '0987654321', 'k@yahoo.com', N'100 Phan Văn Trị, Bình Thạnh'); -- MaKH = 3

-- Vai Trò (IDVaiTro là IDENTITY)
INSERT INTO tblVaiTro (TenVaiTro, MoTa)
VALUES (N'Admin', N'Quản lý hệ thống'); -- IDVaiTro = 1
INSERT INTO tblVaiTro (TenVaiTro, MoTa)
VALUES (N'Nhân viên', N'Quản lý bán hàng'); -- IDVaiTro = 2

-- Nhân Viên (MaNV là IDENTITY, sử dụng VaiTro là khóa ngoại)
-- VaiTro 1: Admin, 2: Nhân viên
INSERT INTO tblNhanVien (MatKhau, TenNV, GioiTinh, NamSinh, VaiTro)
VALUES (N'admin123', N'Phạm Văn C', N'Nam', 1990, 1); -- MaNV = 1
INSERT INTO tblNhanVien (MatKhau, TenNV, GioiTinh, NamSinh, VaiTro)
VALUES (N'nv123', N'Trần Thị D', N'Nữ', 1992, 2); -- MaNV = 2
INSERT INTO tblNhanVien (MatKhau, TenNV, GioiTinh, NamSinh, VaiTro)
VALUES (N'nv456', N'Đỗ Hoài E', N'Nữ', 1995, 2); -- MaNV = 3

-- Tình Trạng (ID là IDENTITY)
INSERT INTO tblTinhTrang (TinhTrangHoaDon)
VALUES (N'Đang chờ xử lý'); -- ID = 1
INSERT INTO tblTinhTrang (TinhTrangHoaDon)
VALUES (N'Đã giao hàng'); -- ID = 2
INSERT INTO tblTinhTrang (TinhTrangHoaDon)
VALUES (N'Đã hủy'); -- ID = 3

-- Hóa Đơn (MaHD là IDENTITY, sử dụng MaKH, MaNV, TinhTrang là khóa ngoại)
-- MaKH: 1: A, 2: B, 3: K. MaNV: 1: C, 2: D, 3: E. TinhTrang: 1: Chờ xử lý, 2: Đã giao, 3: Đã hủy
INSERT INTO tblHoaDon (MaKH, MaNV, NgayLap, TongTien, TinhTrang, DiaChiGiaoHang, DaThanhToan)
VALUES (1, 1, '2024-07-01 10:30:00', 150000, 2, N'200 Nguyễn Xí, HCM', 1); -- MaHD = 1 (A mua 2 Đắc Nhân Tâm)
INSERT INTO tblHoaDon (MaKH, MaNV, NgayLap, TongTien, TinhTrang, DiaChiGiaoHang, DaThanhToan)
VALUES (2, 2, '2024-07-02 14:00:00', 95000, 2, N'15 Cầu Giấy, HN', 1); -- MaHD = 2 (B mua 1 Toán cao cấp)
INSERT INTO tblHoaDon (MaKH, MaNV, NgayLap, TongTien, TinhTrang, DiaChiGiaoHang, DaThanhToan)
VALUES (3, 2, '2024-07-05 08:15:00', 85000, 1, N'100 Phan Văn Trị, Bình Thạnh', 0); -- MaHD = 3 (K mua 1 Nhà giả kim, 1 Doremon)
INSERT INTO tblHoaDon (MaKH, MaNV, NgayLap, TongTien, TinhTrang, DiaChiGiaoHang, DaThanhToan)
VALUES (1, 3, '2024-07-10 11:45:00', 120000, 3, N'200 Nguyễn Xí, HCM', 0); -- MaHD = 4 (A hủy đơn)

-- Chi Tiết Hóa Đơn (Sử dụng MaHD, MaSach là khóa ngoại, không có cột IDENTITY)
-- MaSach: 1: Đắc Nhân Tâm, 2: Toán cao cấp, 3: Nhà giả kim, 4: Lịch sử VN, 5: Doremon tập 1
-- MaHD = 1
INSERT INTO tblChiTietHoaDon (MaHD, MaSach, SoLuong, GiaBan)
VALUES (1, 1, 2, 75000);
-- MaHD = 2
INSERT INTO tblChiTietHoaDon (MaHD, MaSach, SoLuong, GiaBan)
VALUES (2, 2, 1, 95000);
-- MaHD = 3
INSERT INTO tblChiTietHoaDon (MaHD, MaSach, SoLuong, GiaBan)
VALUES (3, 3, 1, 60000);
INSERT INTO tblChiTietHoaDon (MaHD, MaSach, SoLuong, GiaBan)
VALUES (3, 5, 1, 25000);
-- MaHD = 4
INSERT INTO tblChiTietHoaDon (MaHD, MaSach, SoLuong, GiaBan)
VALUES (4, 4, 1, 120000);