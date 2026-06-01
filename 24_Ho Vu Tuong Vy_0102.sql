CREATE DATABASE KTBHDLM;
USE KTBHDLM;
/* =====================================
   1. BẢNG TÀI KHOẢN KẾ TOÁN
   ===================================== */
CREATE TABLE DMTK1 (
    SHTK1 VARCHAR(20) PRIMARY KEY,
    TenTK1 NVARCHAR(100) NOT NULL,
    LoaiTK1 NVARCHAR(100)
);

CREATE TABLE DMTK2 (
    SHTK2 VARCHAR(20) PRIMARY KEY,
    TenTK2 NVARCHAR(100) NOT NULL,
    LoaiTK2 NVARCHAR(100),
    SHTK1 VARCHAR(20) NOT NULL FOREIGN KEY REFERENCES DMTK1(SHTK1)
);

CREATE TABLE DMTKCT (
    SHTKCT VARCHAR(20) PRIMARY KEY,
    TenTKCT NVARCHAR(100) NOT NULL,
    LoaiTKCT NVARCHAR(100),
    SHTK2 VARCHAR(20) NOT NULL FOREIGN KEY REFERENCES DMTK2(SHTK2)
);

CREATE TABLE SDDK (
    TenTK NVARCHAR(100),
    DuNo DECIMAL(18,2) NOT NULL DEFAULT 0,
    DuCo DECIMAL(18,2) NOT NULL DEFAULT 0,
    SHTKCT VARCHAR(20) PRIMARY KEY FOREIGN KEY REFERENCES DMTKCT(SHTKCT)
);

/* =====================================
   2. DANH MỤC – SẢN PHẨM
   ===================================== */

CREATE TABLE LoaiSanPham (
    MaLoaiSP VARCHAR(10) PRIMARY KEY,
    TenLoaiSP NVARCHAR(150) NOT NULL,
    MoTa NVARCHAR(250)
);

CREATE TABLE SanPham (
    MaSP VARCHAR(10) PRIMARY KEY,
    TenSP NVARCHAR(100) NOT NULL,
    Loai NVARCHAR(50),
    DonGia DECIMAL(12,2) NOT NULL,
    MoTa NVARCHAR(200),
    TrangThai NVARCHAR(30),
    MaLoaiSP VARCHAR(10) NOT NULL FOREIGN KEY REFERENCES LoaiSanPham(MaLoaiSP)
);
/* =====================================
   4. NHÂN VIÊN – KHÁCH HÀNG
   ===================================== */

CREATE TABLE NhanVien (
    MaNV VARCHAR(10) PRIMARY KEY,
    HoTen NVARCHAR(100) NOT NULL,
    SoDienThoai VARCHAR(15),
    Email VARCHAR(100),
    ChucVu NVARCHAR(100),
    TrangThai NVARCHAR(100)
);
CREATE TABLE TaiKhoan (
    TenDangNhap varchar (20) PRIMARY KEY,
    MatKhau nvarchar (30) NOT NULL,
    MaNV varchar (10) NOT NULL FOREIGN KEY REFERENCES NhanVien(MaNV)
);

CREATE TABLE KhachHang (
    MaKH VARCHAR(10) PRIMARY KEY,
    HoTen NVARCHAR(100) NOT NULL,
    SoDienThoai VARCHAR(15),
    Email VARCHAR(100),
    DiaChi NVARCHAR(255)
);

/* =====================================
   5. HÓA ĐƠN – CHI TIẾT HÓA ĐƠN
   ===================================== */

CREATE TABLE HoaDon (
    MaHD VARCHAR(10) PRIMARY KEY,
    NgayLap DATETIME NOT NULL,
    TongTien DECIMAL(12,2) NOT NULL,
    TrangThai NVARCHAR(100),
    PTTT NVARCHAR(200),
    MaKH VARCHAR(10) NOT NULL FOREIGN KEY REFERENCES KhachHang(MaKH),
    MaNV VARCHAR(10) NOT NULL FOREIGN KEY REFERENCES NhanVien(MaNV)
);

CREATE TABLE ChiTietHoaDon (
    MaHD VARCHAR(10) NOT NULL FOREIGN KEY REFERENCES HoaDon(MaHD),
    MaSP VARCHAR(10) NOT NULL FOREIGN KEY REFERENCES SanPham(MaSP),
    SoLuong INT NOT NULL,
    DonGiaBan DECIMAL(18,2) NOT NULL,
    PRIMARY KEY (MaHD, MaSP)
);

/* =====================================
   6. NHÀ CUNG CẤP
   ===================================== */

CREATE TABLE NhaCungCap (
    MaNCC VARCHAR(10) PRIMARY KEY,
    TenNCC NVARCHAR(100) NOT NULL,
    SoDienThoai VARCHAR(15),
    DiaChi NVARCHAR(255)
);

/* =====================================
   7. PHIẾU NHẬP – CHI TIẾT PNK
   ===================================== */

CREATE TABLE PhieuNhapKho (
    MaPN VARCHAR(10) PRIMARY KEY,
    NgayNhap DATETIME NOT NULL,
    GhiChuPN NVARCHAR(200),
    MaNV VARCHAR(10) NOT NULL FOREIGN KEY REFERENCES NhanVien(MaNV),
    MaNCC VARCHAR(10) NOT NULL FOREIGN KEY REFERENCES NhaCungCap(MaNCC)
);

CREATE TABLE ChiTietNhapKho (
    MaPN VARCHAR(10) NOT NULL FOREIGN KEY REFERENCES PhieuNhapKho(MaPN),
    MaSP VARCHAR(10) NOT NULL FOREIGN KEY REFERENCES SanPham(MaSP),
    SoLuongNhap INT NOT NULL,
    DonGiaNhap DECIMAL(18,2) NOT NULL,
    PRIMARY KEY (MaPN, MaSP)
);

/* =====================================
   8. PHIẾU XUẤT – CHI TIẾT PXK
   ===================================== */

CREATE TABLE PhieuXuatKho (
    MaPX VARCHAR(10) PRIMARY KEY,
    NgayXuat DATETIME NOT NULL,
    GhiChuPX NVARCHAR(200),
    MaNV VARCHAR(10) NOT NULL FOREIGN KEY REFERENCES NhanVien(MaNV)
);

CREATE TABLE ChiTietXuatKho (
    MaPX VARCHAR(10) NOT NULL FOREIGN KEY REFERENCES PhieuXuatKho(MaPX),
    MaSP VARCHAR(10) NOT NULL FOREIGN KEY REFERENCES SanPham(MaSP),
    SoLuongXuat INT NOT NULL,
    DonGiaXuat DECIMAL(18,2) NOT NULL,
    PRIMARY KEY (MaPX, MaSP)
);

/* =====================================
   9. BÚT TOÁN (đặt cuối cùng)
   ===================================== */

CREATE TABLE ButToan (
    MaCT VARCHAR(10) PRIMARY KEY,
    NgayCT DATETIME NOT NULL,
    SoCT VARCHAR(100),
    TKNO VARCHAR(20) NOT NULL FOREIGN KEY REFERENCES DMTKCT(SHTKCT),
    TKCO VARCHAR(20) NOT NULL FOREIGN KEY REFERENCES DMTKCT(SHTKCT),
    DienGiai NVARCHAR(50),
    SoTien DECIMAL(18,2) NOT NULL,
    MaNV VARCHAR(10) NOT NULL FOREIGN KEY REFERENCES NhanVien(MaNV),
    MaHD VARCHAR(10) FOREIGN KEY REFERENCES HoaDon(MaHD),
    MaPX VARCHAR(10) FOREIGN KEY REFERENCES PhieuXuatKho(MaPX),
    MaPN VARCHAR(10) FOREIGN KEY REFERENCES PhieuNhapKho(MaPN)
);

INSERT INTO NhanVien (MaNV, HoTen, SoDienThoai, Email, ChucVu, TrangThai) VALUES
('NV001', N'Nguyễn Văn An', '0912345001', 'an.nguyen@example.com', N'Nhân viên bán hàng', N'Đang làm'),
('NV002', N'Huỳnh Ngọc Đức', '0912345002', 'duc.huynh@example.com', N'Nhân viên bán hàng', N'Đang làm'),
('NV003', N'Phan Nhật Minh', '0912345003', 'minh.phan@example.com', N'Nhân viên bán hàng', N'Đang làm'),
('NV004', N'Lý Bảo Sơn', '0912345004', 'son.ly@example.com', N'Nhân viên bán hàng', N'Đang làm'),
('NV005', N'Trần Thị Bình', '0912345005', 'binh.tran@example.com', N'Nhân viên kho', N'Đang làm'),
('NV006', N'Võ Minh Hòa', '0912345006', 'hoa.vo@example.com', N'Nhân viên kho', N'Đang làm'),
('NV007', N'Ngô Thị Lan', '0912345007', 'lan.ngo@example.com', N'Nhân viên kho', N'Đang làm'),
('NV008', N'Hoàng Kim Tuyền', '0912345008', 'tuyen.hoang@example.com', N'Nhân viên kho', N'Đang làm'),
('NV009', N'Phạm Thị Dung', '0912345009', 'dung.pham@example.com', N'Kế toán', N'Đang làm'),
('NV010', N'Bùi Gia Khánh', '0912345010', 'khanh.bui@example.com', N'Kế toán', N'Đang làm'),
('NV011', N'Trịnh Thảo Ly', '0912345011', 'ly.trinh@example.com', N'Kế toán', N'Đang làm'),
('NV012', N'Nguyễn Thị Quỳnh', '0912345012', 'quynh.nguyen@example.com', N'Kế toán', N'Đang làm'),
('NV013', N'Tạ Minh Khang', '0912345013', 'khang.ta@example.com', N'Quản lý cửa hàng', N'Đang làm'),
('NV014', N'Vũ Thanh Nga', '0912345014', 'nga.vu@example.com', N'Quản lý cửa hàng', N'Đang làm'),
('NV015', N'Đặng Minh Lộc', '0912345015', 'loc.dang@example.com', N'Quản lý cửa hàng', N'Đang làm'),
('NV016', N'Tống Hoài Vân', '0912345016', 'van.tong@example.com', N'Quản lý cửa hàng', N'Đang làm'),
('NV017', N'Phùng Trọng Vỹ', '0912345017', 'vy.phung@example.com', N'Quản trị hệ thống', N'Đang làm'),
('NV018', N'Đỗ Thị Hạnh', '0912345018', 'hanh.do@example.com', N'Quản trị hệ thống', N'Đang làm'),
('NV019', N'Trương Quốc Phong', '0912345019', 'phong.truong@example.com', N'Quản trị hệ thống', N'Đang làm'),
('NV020', N'Nguyễn Minh Hoàng', '0912345020', 'hoang.nguyen@example.com', N'Quản trị hệ thống', N'Đang làm');

INSERT INTO TaiKhoan (TenDangNhap, MatKhau, MaNV) VALUES
('nguyenvanan01',N'123456', 'NV001'),
('huynhngocduc02',N'123456', 'NV002'),
('phannhatminh03',N'123456', 'NV003'),
('lybaoson04',  N'123456', 'NV004'),
('tranthibinh05',N'123456', 'NV005'),
('vominhhoa06', N'123456', 'NV006'),
('ngothilan07', N'123456', 'NV007'),
('hoangkimtuyen08', N'123456', 'NV008'),
('phamthidung09',N'123456', 'NV009'),
('buigiakhanh10',N'123456', 'NV010'),
('trinhthaoly11',N'123456', 'NV011'),
('nguyenthiquynh12',N'123456', 'NV012'),
('taminhkhang13',N'123456', 'NV013'),
('vuthanhnga14',N'123456', 'NV014'),
('dangminhloc15',N'123456', 'NV015'),
('tonghoaivan16',N'123456', 'NV016'),
('phungtrongvy17',N'123456', 'NV017'),
('dothihanh18', N'123456', 'NV018'),
('truongquocphong19',N'123456', 'NV019'),
('nguyenminhhoang20',N'123456', 'NV020');
SELECT * FROM TaiKhoan 

INSERT INTO LoaiSanPham (MaLoaiSP, TenLoaiSP, MoTa) VALUES
('LSP01', N'Sữa tươi tiệt trùng', N'Các dòng sữa tươi tiệt trùng Dalat Milk'),
('LSP02', N'Sữa chua ăn',       N'Sữa chua lên men, nhiều hương vị'),
('LSP03', N'Sữa chua uống',     N'Sữa chua uống đóng chai, hộp giấy'),
('LSP04', N'Sữa hạt & thức uống dinh dưỡng', N'Sữa hạt, sữa đậu nành, thức uống dinh dưỡng'),
('LSP05', N'Phô mai & sản phẩm từ sữa',      N'Phô mai, bơ, kem');

INSERT INTO KhachHang (MaKH, HoTen, SoDienThoai, Email, DiaChi) VALUES
('KH01', N'Nguyễn Văn Minh', '0903000001', 'minh01@gmail.com',      N'Quận 1, TP.HCM'),
('KH02', N'Lê Thị Ngọc Hân','0903000002', 'ngochan02@gmail.com',   N'Quận 3, TP.HCM'),
('KH03', N'Phạm Hoàng Tuấn','0903000003', 'tuan03@yahoo.com',      N'Thủ Đức, TP.HCM'),
('KH04', N'Trần Thị Kim Ngân','0903000004', 'kimngan04@gmail.com',   N'Quận Bình Thạnh, TP.HCM'),
('KH05', N'Hồ Gia Khang','0903000005', 'giakhang05@gmail.com',  N'Đà Lạt, Lâm Đồng'),
('KH06', N'Đoàn Nhật Vy','0903000006', 'nhatvy06@gmail.com',    N'Bảo Lộc, Lâm Đồng'),
('KH07', N'Võ Thanh Lam','0903000007', 'thanhlam07@gmail.com',  N'Quận 5, TP.HCM'),
('KH08', N'Lý Mỹ Duyên', '0903000008', 'myduyen08@gmail.com',   N'Tân Bình, TP.HCM'),
('KH09', N'Đặng Quốc Thái','0903000009', 'quocthai09@gmail.com',  N'Long Thành, Đồng Nai'),
('KH10', N'Tạ Thảo Nhi','0903000010', 'thaonhi10@gmail.com',   N'Nha Trang, Khánh Hòa'),
('KH11', N'Nguyễn Quốc Anh','0903000011', 'quocanh11@gmail.com',   N'Tân Phú, TP.HCM'),
('KH12', N'Lâm Thị Hạ Vy', '0903000012', 'havy12@gmail.com',      N'Quận 11, TP.HCM'),
('KH13', N'Bùi Nhật Trường','0903000013', 'nhattruong13@gmail.com', N'Biên Hòa, Đồng Nai'),
('KH14', N'Trương Mỹ Phương','0903000014', 'myphuong14@yahoo.com',  N'Củ Chi, TP.HCM'),
('KH15', N'Nguyễn Ngọc Thiện','0903000015', 'ngocthien15@gmail.com', N'Vũng Tàu, BR-VT'),
('KH16', N'Phan Lan Chi','0903000016', 'lanchi16@gmail.com',    N'Buôn Ma Thuột, Đắk Lắk'),
('KH17', N'Dương Quốc Huy','0903000017', 'quochoai17@gmail.com',  N'Thủ Đức, TP.HCM'),
('KH18', N'Hoàng Như Ý','0903000018', 'nhuy18@gmail.com',      N'Đà Lạt, Lâm Đồng'),
('KH19', N'La Minh Nhật','0903000019', 'minhnhat19@gmail.com',  N'Bình Dương'),
('KH20', N'Vũ Thị Cẩm Tiên','0903000020', 'camtien20@gmail.com',   N'Tân Phú, TP.HCM');

INSERT INTO SanPham (MaSP, TenSP, Loai, DonGia, MoTa, TrangThai, MaLoaiSP) VALUES
('SP01', N'Sữa tươi Dalat Milk 1L có đường', N'Sữa tươi', 33000,
         N'Sữa tươi tiệt trùng hộp 1 lít có đường', N'Đang kinh doanh', 'LSP01'),
('SP02', N'Sữa tươi Dalat Milk 1L không đường', N'Sữa tươi', 34000,
         N'Sữa tươi tiệt trùng hộp 1 lít không đường', N'Đang kinh doanh', 'LSP01'),
('SP03', N'Sữa tươi Dalat Milk 500ml có đường', N'Sữa tươi', 20000,
         N'Sữa tươi tiệt trùng chai 500ml có đường', N'Đang kinh doanh', 'LSP01'),
('SP04', N'Sữa tươi Dalat Milk 500ml không đường', N'Sữa tươi', 21000,
         N'Sữa tươi tiệt trùng chai 500ml không đường', N'Đang kinh doanh', 'LSP01'),
('SP05', N'Sữa tươi Dalat Milk 180ml socola', N'Sữa tươi', 9000,
         N'Sữa tươi tiệt trùng vị socola 180ml', N'Đang kinh doanh', 'LSP01'),
('SP06', N'Sữa tươi Dalat Milk 180ml dâu', N'Sữa tươi', 9000,
         N'Sữa tươi tiệt trùng vị dâu 180ml', N'Đang kinh doanh', 'LSP01'),
('SP07', N'Sữa chua ăn Dalat Milk vị dâu 100g', N'Sữa chua ăn', 8000,
         N'Sữa chua ăn vị dâu hộp 100g', N'Đang kinh doanh', 'LSP02'),
('SP08', N'Sữa chua ăn Dalat Milk vị việt quất 100g', N'Sữa chua ăn', 8500,
         N'Sữa chua ăn vị việt quất hộp 100g', N'Đang kinh doanh', 'LSP02'),
('SP09', N'Sữa chua ăn Dalat Milk vị xoài 100g', N'Sữa chua ăn', 8500,
         N'Sữa chua ăn vị xoài hộp 100g', N'Đang kinh doanh', 'LSP02'),
('SP10', N'Sữa chua ăn Dalat Milk có đường 4x100g', N'Sữa chua ăn', 30000,
         N'Bộ 4 sữa chua ăn có đường 100g', N'Đang kinh doanh', 'LSP02'),
('SP11', N'Sữa chua uống Dalat Milk vị cam 180ml', N'Sữa chua uống', 10000,
         N'Sữa chua uống vị cam 180ml', N'Đang kinh doanh', 'LSP03'),
('SP12', N'Sữa chua uống Dalat Milk vị dâu 180ml', N'Sữa chua uống', 10000,
         N'Sữa chua uống vị dâu 180ml', N'Đang kinh doanh', 'LSP03'),
('SP13', N'Sữa chua uống Dalat Milk vị việt quất 180ml', N'Sữa chua uống', 10000,
         N'Sữa chua uống vị việt quất 180ml', N'Đang kinh doanh', 'LSP03'),
('SP14', N'Sữa chua uống Dalat Milk có đường 1L', N'Sữa chua uống', 42000,
         N'Sữa chua uống chai 1 lít có đường', N'Đang kinh doanh', 'LSP03'),
('SP15', N'Sữa hạt hạnh nhân Dalat Milk 180ml', N'Sữa hạt', 12000,
         N'Sữa hạt hạnh nhân giàu dinh dưỡng 180ml', N'Đang kinh doanh', 'LSP04'),
('SP16', N'Sữa hạt óc chó Dalat Milk 180ml', N'Sữa hạt', 13000,
         N'Sữa hạt óc chó 180ml', N'Đang kinh doanh', 'LSP04'),
('SP17', N'Sữa đậu nành Dalat Milk 1L', N'Sữa hạt', 28000,
         N'Sữa đậu nành hộp 1 lít', N'Đang kinh doanh', 'LSP04'),
('SP18', N'Sữa đậu nành Dalat Milk 500ml', N'Sữa hạt', 16000,
         N'Sữa đậu nành chai 500ml', N'Đang kinh doanh', 'LSP04'),
('SP19', N'Phô mai Dalat Milk vị truyền thống 12 miếng', N'Phô mai', 45000,
         N'Phô mai miếng Dalat Milk dạng lát', N'Đang kinh doanh', 'LSP05'),
('SP20', N'Bơ lạt Dalat Milk 200g', N'Bơ', 52000,
         N'Bơ lạt Dalat Milk gói 200g dùng cho nấu ăn & làm bánh', N'Đang kinh doanh', 'LSP05');
SELECT * FROM SanPham

INSERT INTO NhaCungCap (MaNCC, TenNCC, SoDienThoai, DiaChi) VALUES
('NCC01', N'Trang trại bò sữa Đà Lạt – Đơn Dương', '0901100001', 
          N'Xã Lạc Xuân, Huyện Đơn Dương, Tỉnh Lâm Đồng'),
('NCC02', N'Công ty Bao Bì Lâm Đồng', '0901100002', 
          N'Khu Công Nghiệp Lộc Sơn, Thành phố Bảo Lộc, Lâm Đồng'),
('NCC03', N'Công ty TNHH Nguyên Liệu Sữa Lâm Hà', '0901100003', 
          N'Thị Trấn Đinh Văn, Huyện Lâm Hà, Tỉnh Lâm Đồng'),
('NCC04', N'Công ty Vận Tải Minh Tâm (Giao nhận lạnh)', '0901100004', 
          N'03 Trần Phú, Thành phố Đà Lạt, Tỉnh Lâm Đồng'),
('NCC05', N'Công ty Thiết Bị Công Nghệ Thực Phẩm An Phú', '0901100005', 
          N'92 Điện Biên Phủ, Quận Bình Thạnh, TP. Hồ Chí Minh');
SELECT * FROM NhaCungCap

INSERT INTO HoaDon (MaHD, NgayLap, TongTien, TrangThai, PTTT, MaKH, MaNV) VALUES
('HD001', '2024-12-01 08:15', 45000,  N'Hoàn thành', N'Tiền mặt','KH01', 'NV001'),
('HD002', '2024-12-01 09:20', 78000,  N'Hoàn thành', N'Chuyển khoản',  'KH02', 'NV002'),
('HD003', '2024-12-01 10:05', 92000,  N'Hoàn thành', N'Momo QR','KH03', 'NV003'),
('HD004', '2024-12-01 11:42', 56000,  N'Hoàn thành', N'Tiền mặt','KH04', 'NV004'),
('HD005', '2024-12-01 13:10',120000,  N'Hoàn thành', N'Chuyển khoản','KH05', 'NV005'),
('HD006', '2024-12-02 08:30', 30000,  N'Hoàn thành', N'Tiền mặt','KH06', 'NV006'),
('HD007', '2024-12-02 09:50', 65000,  N'Đang xử lý', N'Momo QR','KH07', 'NV007'),
('HD008', '2024-12-02 10:28', 98000,  N'Hoàn thành', N'Chuyển khoản',  'KH08', 'NV008'),
('HD009', '2024-12-02 13:55',145000,  N'Hoàn thành', N'Thẻ ngân hàng', 'KH09', 'NV009'),
('HD010','2024-12-02 16:22', 33000,  N'Hoàn thành', N'Tiền mặt','KH10', 'NV010'),
('HD011','2024-12-03 08:12', 24000,  N'Hoàn thành', N'Tiền mặt','KH01', 'NV011'),
('HD012','2024-12-03 09:05', 72000,  N'Hoàn thành', N'Momo QR','KH03', 'NV012'),
('HD013','2024-12-03 10:10', 58000,  N'Đang xử lý', N'Tiền mặt', 'KH04', 'NV013'),
('HD014','2024-12-03 14:00',114000,  N'Hoàn thành', N'Chuyển khoản',  'KH07', 'NV014'),
('HD015','2024-12-03 17:25', 89000,  N'Hoàn thành', N'Thẻ ngân hàng', 'KH09', 'NV015'),
('HD016','2024-12-04 07:55', 47000,  N'Hoàn thành', N'Tiền mặt','KH02', 'NV016'),
('HD017','2024-12-04 09:45',138000,  N'Hoàn thành', N'Momo QR', 'KH05', 'NV017'),
('HD018','2024-12-04 10:37', 66000,  N'Hoàn thành', N'Tiền mặt',  'KH06', 'NV018'),
('HD019','2024-12-04 15:18', 99000,  N'Hoàn thành', N'Chuyển khoản','KH08', 'NV019'),
('HD020','2024-12-04 18:30', 56000,  N'Đã hủy',     N'Tiền mặt', 'KH10', 'NV020');
SELECT * FROM HoaDon

INSERT INTO ChiTietHoaDon (MaHD, MaSP, SoLuong, DonGiaBan) VALUES
('HD001', 'SP01', 1, 33000),
('HD001', 'SP07', 1, 8000),
('HD001', 'SP11', 1, 10000),
('HD002', 'SP02', 1, 34000),
('HD002', 'SP08', 2, 8500),
('HD002', 'SP12', 1, 10000),
('HD003', 'SP03', 2, 20000),
('HD003', 'SP10', 1, 30000),
('HD003', 'SP11', 1, 10000),
('HD004', 'SP04', 1, 21000),
('HD004', 'SP07', 2, 8000),
('HD005', 'SP01', 2, 33000),
('HD005', 'SP14', 1, 42000),
('HD005', 'SP19', 1, 45000),
('HD006', 'SP06', 2, 9000),
('HD006', 'SP08', 1, 8500),
('HD007', 'SP02', 1, 34000),
('HD007', 'SP12', 2, 10000),
('HD008', 'SP03', 1, 20000),
('HD008', 'SP09', 2, 8500),
('HD008', 'SP13', 1, 10000),
('HD009', 'SP14', 2, 42000),
('HD009', 'SP19', 1, 45000),
('HD010', 'SP05', 2, 9000),
('HD010', 'SP11', 1, 10000),
('HD011', 'SP06', 1, 9000),
('HD011', 'SP07', 1, 8000),
('HD011', 'SP12', 1, 10000),
('HD012', 'SP01', 1, 33000),
('HD012', 'SP08', 2, 8500),
('HD013', 'SP04', 1, 21000),
('HD013', 'SP09', 1, 8500),
('HD013', 'SP11', 1, 10000),
('HD014', 'SP02', 1, 34000),
('HD014', 'SP07', 2, 8000),
('HD014', 'SP20', 1, 52000),
('HD015', 'SP14', 1, 42000),
('HD015', 'SP13', 2, 10000),
('HD015', 'SP05', 1, 9000),
('HD016', 'SP03', 1, 20000),
('HD016', 'SP10', 1, 30000),
('HD017', 'SP01', 1, 33000),
('HD017', 'SP15', 2, 12000),
('HD017', 'SP17', 1, 28000),
('HD018', 'SP06', 2, 9000),
('HD018', 'SP13', 1, 10000),
('HD019', 'SP04', 1, 21000),
('HD019', 'SP09', 1, 8500),
('HD019', 'SP19', 1, 45000),
('HD020', 'SP02', 1, 34000),
('HD020', 'SP06', 1, 9000);
SELECT * FROM ChiTietHoaDon

INSERT INTO PhieuNhapKho (MaPN, NgayNhap, GhiChuPN, MaNV, MaNCC) VALUES
('PN001', '2024-11-25 08:30', N'Nhập sữa tươi 1L + sữa tươi 500ml', 'NV005', 'NCC01'),
('PN002', '2024-11-25 10:15', N'Nhập sữa chua ăn nhiều vị', 'NV006', 'NCC02'),
('PN003', '2024-11-26 09:00', N'Nhập sữa chua uống 180ml', 'NV007', 'NCC03'),
('PN004', '2024-11-26 14:20', N'Nhập sữa hạt (óc chó + hạnh nhân)', 'NV008', 'NCC03'),
('PN005', '2024-11-27 08:10', N'Nhập sữa tươi chai 500ml & 180ml', 'NV005', 'NCC01'),
('PN006', '2024-11-27 10:55', N'Nhập bao bì đóng gói', 'NV006', 'NCC02'),
('PN007', '2024-11-28 09:40', N'Nhập sữa chua ăn 100g nhiều vị', 'NV007', 'NCC01'),
('PN008', '2024-11-28 15:30', N'Nhập sữa chua uống 1L & 180ml', 'NV008', 'NCC03'),
('PN009', '2024-11-29 08:50', N'Nhập sữa hạt 180ml', 'NV006', 'NCC04'),
('PN010','2024-11-29 13:25', N'Nhập phô mai + bơ', 'NV007', 'NCC05');
SELECT * FROM PhieuNhapKho

INSERT INTO ChiTietNhapKho (MaPN, MaSP, SoLuongNhap, DonGiaNhap) VALUES
('PN001', 'SP01', 300, 25000),
('PN001', 'SP02', 200, 26000),
('PN002', 'SP07', 400, 6000),
('PN002', 'SP08', 350, 6500),
('PN002', 'SP09', 300, 6500),
('PN003', 'SP11', 300, 8000),
('PN003', 'SP12', 250, 8000),
('PN003', 'SP13', 200, 8500),
('PN004', 'SP15', 300, 9000),
('PN004', 'SP16', 280, 9500),
('PN004', 'SP17', 200, 20000),
('PN005', 'SP03', 250, 15000),
('PN005', 'SP04', 250, 16000),
('PN006', 'SP01', 300, 25000),
('PN006', 'SP10', 180, 20000),
('PN007', 'SP07', 350, 6000),
('PN007', 'SP08', 250, 6500),
('PN007', 'SP09', 300, 6500),
('PN008', 'SP14', 200, 30000),
('PN009', 'SP16', 350, 10000),
('PN009', 'SP15', 300, 9000),
('PN010', 'SP19', 150, 35000),
('PN010', 'SP20', 120, 40000);
SELECT * FROM ChiTietNhapKho

INSERT INTO PhieuXuatKho (MaPX, NgayXuat, GhiChuPX, MaNV) VALUES
('PX001', '2024-12-01 07:50', N'Xuất hàng cho cửa hàng A', 'NV005'),
('PX002', '2024-12-01 09:10', N'Xuất bổ sung hàng sữa chua', 'NV006'),
('PX003', '2024-12-02 08:40', N'Xuất hàng theo đơn lẻ', 'NV007'),
('PX004', '2024-12-02 14:00', N'Xuất hàng theo yêu cầu đặc biệt', 'NV008'),
('PX005', '2024-12-03 09:00', N'Xuất sữa tươi', 'NV005'),
('PX006', '2024-12-03 11:30', N'Xuất sữa chua ăn', 'NV006'),
('PX007', '2024-12-03 15:20', N'Xuất sữa chua uống', 'NV007'),
('PX008', '2024-12-04 08:00', N'Xuất sữa hạt', 'NV008'),
('PX009', '2024-12-04 10:45', N'Xuất hàng đóng gói', 'NV006'),
('PX010','2024-12-04 16:10', N'Xuất phô mai & bơ', 'NV007');
SELECT * FROM PhieuXuatKho

INSERT INTO ChiTietXuatKho (MaPX, MaSP, SoLuongXuat, DonGiaXuat) VALUES
('PX001', 'SP01', 40, 33000),
('PX001', 'SP03', 30, 20000),
('PX002', 'SP07', 40, 8000),
('PX002', 'SP08', 30, 8500),
('PX003', 'SP11', 30, 10000),
('PX003', 'SP12', 25, 10000),
('PX004', 'SP15', 40, 12000),
('PX004', 'SP16', 35, 13000),
('PX005', 'SP01', 50, 33000),
('PX005', 'SP03', 40, 20000),
('PX006', 'SP07', 50, 8000),
('PX006', 'SP09', 30, 8500),
('PX007', 'SP13', 40, 10000),
('PX007', 'SP11', 30, 10000),
('PX008', 'SP15', 50, 12000),
('PX008', 'SP16', 40, 13000),
('PX009', 'SP10', 20, 30000),
('PX009', 'SP08', 25, 8500),
('PX010', 'SP19', 20, 45000),
('PX010', 'SP20', 15, 52000);
SELECT * FROM ChiTietXuatKho

INSERT INTO DMTK1 (SHTK1, TenTK1, LoaiTK1) VALUES
('111', N'Tiền mặt','N'),
('112', N'Tiền gửi Ngân hàng','N'),
('113', N'Tiền đang chuyển','N'),
('131', N'Phải thu của khách hàng','N'),
('152', N'Nguyên liệu, vật liệu','N'),
('153', N'Công cụ, dụng cụ', 'N'),
('154', N'Chi phí sản xuất, kinh doanh dở dang','N'),
('155', N'Thành phẩm','N'),
('156', N'Hàng hóa','N'),
('211', N'Tài sản cố định hữu hình','N'),
('214', N'Hao mòn tài sản cố định','C'),
('241', N'Xây dựng cơ bản dở dang','N'),
('331', N'Phải trả cho người bán','C'),
('333', N'Thuế và các khoản phải nộp Nhà nước','C'),
('334', N'Phải trả người lao động','C'),
('338', N'Phải trả, phải nộp khác','C'),
('411', N'Vốn đầu tư của chủ sở hữu','C'),
('421', N'Lợi nhuận sau thuế chưa phân phối', 'C'),
('511', N'Doanh thu bán hàng và cung cấp dịch vụ','C'),
('515', N'Doanh thu hoạt động tài chính','C'),
('621', N'Chi phí nguyên liệu, vật liệu trực tiếp','N'),
('622', N'Chi phí nhân công trực tiếp','N'),
('632', N'Giá vốn hàng bán', 'N'),
('642', N'Chi phí quản lý doanh nghiệp','N'),
('911', N'Xác định kết quả kinh doanh', 'C');
SELECT * FROM DMTK1

INSERT INTO DMTK2 (SHTK2, TenTK2, LoaiTK2, SHTK1) VALUES
('1111', N'Tiền mặt tại quỹ','N', '111'),
('1112', N'Tiền mặt tại chi nhánh','N', '111'),
('1121', N'Tiền gửi ngân hàng trong nước','N', '112'),
('1122', N'Tiền gửi ngân hàng nước ngoài','N', '112'),
('1131', N'Tiền đang chuyển trong nước','N', '113'),
('1132', N'Tiền đang chuyển quốc tế', 'N', '113'),
('1311', N'Phải thu khách hàng trong nước', 'N', '131'),
('1312', N'Phải thu khách hàng nước ngoài','N', '131'),
('1521', N'Nguyên liệu chính', 'N', '152'),
('1522', N'Vật liệu phụ', 'N', '152'),
('1523', N'Nhiên liệu','N', '152'),
('1524', N'Phụ tùng thay thế', 'N', '152'),
('1525', N'Vật liệu và thiết bị xây dựng cơ bản',    'N', '152'),
('1531', N'Bao bì luân chuyển','N', '153'),
('1532', N'Công cụ, dụng cụ','N', '153'),
('1541', N'Chi phí SXKD dở dang sản xuất', 'N', '154'),
('1542', N'Chi phí SXKD dở dang dịch vụ','N', '154'),
('1551', N'Thành phẩm sữa tươi', 'N', '155'),
('1552', N'Thành phẩm sữa chua','N', '155'),
('1561', N'Hàng hóa sữa tươi', 'N', '156'),
('1562', N'Hàng hóa sữa chua, sữa uống', 'N', '156'),
('1563', N'Hàng hóa khác', 'N', '156'),
('2111', N'Nhà cửa, vật kiến trúc','N', '211'),
('2112', N'Máy móc, thiết bị','N', '211'),
('2113', N'Phương tiện vận tải, truyền dẫn','N', '211'),
('2141', N'Hao mòn nhà cửa, vật kiến trúc','C', '214'),
('2142', N'Hao mòn máy móc, thiết bị','C', '214'),
('2143', N'Hao mòn phương tiện vận tải','C', '214'),
('2411', N'XDCB dở dang', 'N', '241'),
('3311', N'Phải trả người bán trong nước','C', '331'),
('3312', N'Phải trả người bán nước ngoài','C', '331'),
('3331', N'Thuế GTGT phải nộp', 'C', '333'),
('3334', N'Thuế thu nhập doanh nghiệp','C', '333'),
('3341', N'Phải trả công nhân viên','C', '334'),
('3382', N'Kinh phí công đoàn','C', '338'),
('3383', N'Bảo hiểm xã hội','C', '338'),
('3384', N'Bảo hiểm y tế','C', '338'),
('3388', N'Phải trả, phải nộp khác','C', '338'),
('4111', N'Vốn góp của chủ sở hữu','C', '411'),
('4112', N'Vốn khác của chủ sở hữu','C', '411'),
('4211', N'Lợi nhuận sau thuế chưa phân phối năm trước','C', '421'),
('4212', N'Lợi nhuận sau thuế chưa phân phối năm nay','C', '421'),
('5111', N'Doanh thu bán sữa tươi', 'C', '511'),
('5112', N'Doanh thu bán sữa chua & thức uống','C', '511'),
('5151', N'Doanh thu tiền gửi, lãi vay','C', '515'),
('6211', N'Chi phí nguyên liệu chính','N', '621'),
('6221', N'Lương công nhân trực tiếp','N', '622'),
('6222', N'Các khoản trích theo lương CN trực tiếp', 'N', '622'),
('6321', N'Giá vốn hàng bán sữa tươi', 'N', '632'),
('6322', N'Giá vốn hàng bán sữa chua','N', '632'),
('6421', N'Chi phí nhân viên quản lý','N', '642'),
('6422', N'Chi phí vật liệu quản lý','N', '642'),
('6423', N'Chi phí khấu hao TSCĐ quản lý','N', '642'),
('6424', N'Chi phí dịch vụ mua ngoài','N', '642'),
('6425', N'Chi phí bằng tiền khác','N', '642'),
('9110', N'Xác định kết quả kinh doanh','C', '911');
SELECT * FROM DMTK2

INSERT INTO DMTKCT (SHTKCT, TenTKCT, LoaiTKCT, SHTK2) VALUES
('111101', N'Tiền mặt VNĐ tại quỹ trụ sở','N', '1111'),
('111102', N'Tiền mặt VNĐ tại quỹ chi nhánh 1','N', '1111'),
('111201', N'Tiền mặt ngoại tệ tại quỹ', 'N', '1112'),
('112101', N'Tiền gửi VCB – TK 001', 'N', '1121'),
('112102', N'Tiền gửi BIDV – TK 002', 'N', '1121'),
('112201', N'Tiền gửi ngân hàng nước ngoài','N', '1122'),
('113101', N'Tiền mặt đang chuyển về ngân hàng','N', '1131'),
('113201', N'Tiền chuyển khoản liên ngân hàng','N', '1132'),
('131101', N'Phải thu khách hàng lẻ nội địa','N', '1311'),
('131102', N'Phải thu đại lý phân phối', 'N', '1311'),
('131201', N'Phải thu khách hàng nước ngoài','N', '1312'),
('152101', N'Nguyên liệu sữa tươi thô', 'N', '1521'),
('152102', N'Nguyên liệu đường, phụ gia','N', '1521'),
('152201', N'Bao bì hộp giấy',  'N', '1522'),
('152202', N'Bao bì chai nhựa, nắp chai',  'N', '1522'),
('152301', N'Nhiên liệu – Dầu DO', 'N', '1523'),
('152401', N'Phụ tùng thay thế máy chiết rót','N', '1524'),
('152501', N'VL & thiết bị xây dựng nhà xưởng','N', '1525'),
('153101', N'Khay nhựa, sọt nhựa', 'N', '1531'),
('153201', N'Dụng cụ bảo hộ lao động', 'N', '1532'),
('153202', N'Dụng cụ văn phòng', 'N', '1532'),
('154101', N'CP dở dang SX sữa tươi','N', '1541'),
('154102', N'CP dở dang SX sữa chua','N', '1541'),
('154201', N'CP dở dang dịch vụ vận chuyển','N', '1542'),
('155101', N'TP sữa tươi hộp 1L','N', '1551'),
('155102', N'TP sữa tươi chai 500ml','N', '1551'),
('155201', N'TP sữa chua ăn 100g','N', '1552'),
('155202', N'TP sữa chua uống 180ml','N', '1552'),
('156101', N'Hàng hóa sữa tươi – 1L','N', '1561'),
('156102', N'Hàng hóa sữa tươi – 500ml','N', '1561'),
('156201', N'Hàng hóa sữa chua ăn','N', '1562'),
('156202', N'Hàng hóa sữa chua uống','N', '1562'),
('156301', N'Hàng hóa phô mai, bơ','N', '1563'),
('211101', N'Nhà xưởng sản xuất','N', '2111'),
('211102', N'Kho thành phẩm','N', '2111'),
('211201', N'Máy thanh trùng, tiệt trùng','N', '2112'),
('211202', N'Máy chiết rót, đóng gói','N', '2112'),
('211301', N'Xe tải lạnh 1 tấn','N', '2113'),
('211302', N'Xe tải lạnh 2,5 tấn','N', '2113'),
('214101', N'Hao mòn nhà xưởng sản xuất','C', '2141'),
('214201', N'Hao mòn máy thanh trùng','C', '2142'),
('214202', N'Hao mòn máy chiết rót','C', '2142'),
('214301', N'Hao mòn xe tải lạnh','C', '2143'),
('241101', N'XDCB dở dang – Mở rộng kho lạnh','N', '2411'),
('241102', N'XDCB dở dang – Nhà xưởng mới','N', '2411'),
('331101', N'Phải trả NCC nguyên liệu trong nước','C', '3311'),
('331102', N'Phải trả NCC bao bì trong nước','C', '3311'),
('331201', N'Phải trả NCC nước ngoài','C', '3312'),
('333101', N'Thuế GTGT đầu ra phải nộp','C', '3331'),
('333102', N'Thuế GTGT hàng nhập khẩu','C', '3331'),
('333401', N'Thuế TNDN phải nộp','C', '3334'),
('334101', N'Lương phải trả công nhân viên','C', '3341'),
('338201', N'Kinh phí công đoàn phải nộp','C', '3382'),
('338301', N'BHXH phải nộp','C', '3383'),
('338401', N'BHYT phải nộp','C', '3384'),
('338801', N'Các khoản phải trả khác','C', '3388'),
('411101', N'Vốn góp ban đầu của chủ sở hữu','C', '4111'),
('411201', N'Vốn bổ sung của chủ sở hữu','C', '4112'),
('421101', N'Lợi nhuận chưa phân phối năm trước','C', '4211'),
('421201', N'Lợi nhuận chưa phân phối năm nay','C', '4212'),
('511101', N'Doanh thu bán sữa tươi','C', '5111'),
('511201', N'Doanh thu bán sữa chua','C', '5112'),
('511202', N'Doanh thu bán thức uống sữa','C', '5112'),
('515101', N'Lãi tiền gửi ngân hàng','C', '5151'),
('621101', N'Chi phí nguyên liệu sữa tươi','N', '6211'),
('621102', N'Chi phí đường, phụ gia trực tiếp','N', '6211'),
('622101', N'Lương công nhân trực tiếp','N', '6221'),
('622201', N'Các khoản trích theo lương CN trực tiếp','N', '6222'),
('632101', N'Giá vốn hàng bán sữa tươi','N', '6321'),
('632201', N'Giá vốn hàng bán sữa chua','N', '6322'),
('642101', N'Lương nhân viên quản lý', 'N', '6421'),
('642102', N'Thu nhập khác của NVQL','N', '6421'),
('642201', N'Chi phí vật liệu quản lý', 'N', '6422'),
('642301', N'Khấu hao TSCĐ bộ phận quản lý','N', '6423'),
('642401', N'Chi phí điện nước văn phòng', 'N', '6424'),
('642402', N'Chi phí điện thoại, internet','N', '6424'),
('642501', N'Chi phí tiếp khách, hội nghị','N', '6425'),
('911001', N'Kết chuyển doanh thu','C', '9110'),
('911002', N'Kết chuyển giá vốn', 'C', '9110'),
('911003', N'Kết chuyển chi phí quản lý','C', '9110');
SELECT * FROM DMTKCT

INSERT INTO SDDK (SHTKCT, TenTK, DuNo, DuCo) VALUES
('111101', N'Tiền mặt VNĐ tại quỹ trụ sở',        150000000, 0),
('112101', N'Tiền gửi VCB – TK 001',              500000000, 0),
('131101', N'Phải thu khách hàng lẻ nội địa',     80000000,  0),
('152101', N'Nguyên liệu sữa tươi thô',          120000000, 0),
('152201', N'Bao bì hộp giấy',                    60000000,  0),
('155101', N'TP sữa tươi hộp 1L',                 90000000,  0),
('155201', N'TP sữa chua ăn 100g',                70000000,  0),
('156101', N'Hàng hóa sữa tươi – 1L',             40000000,  0),
('156201', N'Hàng hóa sữa chua ăn',               35000000,  0),
('211101', N'Nhà xưởng sản xuất',                300000000, 0),
('211201', N'Máy thanh trùng, tiệt trùng',       250000000, 0),
('211301', N'Xe tải lạnh 1 tấn',                 120000000, 0),
('214101', N'Hao mòn nhà xưởng sản xuất',        0,  50000000),
('214201', N'Hao mòn máy thanh trùng',           0,  30000000),
('331101', N'Phải trả NCC nguyên liệu trong nước',0, 90000000),
('333101', N'Thuế GTGT đầu ra phải nộp',         0,  25000000),
('334101', N'Lương phải trả công nhân viên',     0,  60000000),
('338201', N'Kinh phí công đoàn phải nộp',       0,  5000000),
('411101', N'Vốn góp ban đầu của chủ sở hữu',    0, 800000000),
('421101', N'Lợi nhuận chưa phân phối năm trước',0, 60000000);
SELECT * FROM SDDK

/*============================BÚT TOÁN HÓA ĐƠN============================================*/
INSERT INTO ButToan VALUES
('CT001','2024-12-01 08:15','HD001','111101','511101',N'Doanh thu HD001',41667,'NV001','HD001',NULL,NULL),
('CT002','2024-12-01 08:15','HD001','111101','333101',N'Thuế GTGT HD001',3333,'NV001','HD001',NULL,NULL),
('CT003','2024-12-01 09:20','HD002','112101','511101',N'Doanh thu HD002',72222,'NV002','HD002',NULL,NULL),
('CT004','2024-12-01 09:20','HD002','112101','333101',N'Thuế GTGT HD002',5778,'NV002','HD002',NULL,NULL),
('CT005','2024-12-01 10:05','HD003','113201','511101',N'Doanh thu HD003',85185,'NV003','HD003',NULL,NULL),
('CT006','2024-12-01 10:05','HD003','113201','333101',N'Thuế GTGT HD003',6815,'NV003','HD003',NULL,NULL),
('CT007','2024-12-01 11:42','HD004','111101','511101',N'Doanh thu HD004',51852,'NV004','HD004',NULL,NULL),
('CT008','2024-12-01 11:42','HD004','111101','333101',N'Thuế GTGT HD004',4148,'NV004','HD004',NULL,NULL),
('CT009','2024-12-01 13:10','HD005','112101','511101',N'Doanh thu HD005',111111,'NV005','HD005',NULL,NULL),
('CT010','2024-12-01 13:10','HD005','112101','333101',N'Thuế GTGT HD005',8889,'NV005','HD005',NULL,NULL);
SELECT * FROM ButToan


/*============================BÚT TOÁN PHIẾU NHẬP============================================*/
INSERT INTO ButToan VALUES
('CT011','2024-11-25 08:30','PN001','152101','331101',N'Nhập SP01 PN001',200*25000,'NV005',NULL,NULL,'PN001'),
('CT012','2024-11-25 10:15','PN002','152201','331102',N'Nhập SP07 PN002',300*6000,'NV006',NULL,NULL,'PN002'),
('CT013','2024-11-26 09:00','PN003','152301','331201',N'Nhập SP11 PN003',250*8000,'NV007',NULL,NULL,'PN003'),
('CT014','2024-11-26 14:20','PN004','152401','331201',N'Nhập SP15 PN004',300*9000,'NV008',NULL,NULL,'PN004'),
('CT015','2024-11-27 08:10','PN005','152101','331101',N'Nhập SP03 PN005',180*15000,'NV005',NULL,NULL,'PN005'),
('CT016','2024-11-27 10:55','PN006','152201','331102',N'Nhập SP01 PN006',200*25000,'NV006',NULL,NULL,'PN006'),
('CT017','2024-11-28 09:40','PN007','152201','331101',N'Nhập SP09 PN007',300*6000,'NV007',NULL,NULL,'PN007'),
('CT018','2024-11-28 15:30','PN008','152501','331201',N'Nhập SP14 PN008',150*30000,'NV008',NULL,NULL,'PN008'),
('CT019','2024-11-29 08:50','PN009','152301','331201',N'Nhập SP16 PN009',300*10000,'NV006',NULL,NULL,'PN009'),
('CT020','2024-11-29 13:25','PN010','156301','331102',N'Nhập SP19 PN010',120*35000,'NV007',NULL,NULL,'PN010');
SELECT * FROM ButToan

/*============================BÚT TOÁN PHIẾU XUẤT============================================*/
INSERT INTO ButToan VALUES
('CT021','2024-12-01 07:50','PX001','632101','155101',N'Xuất SP01 PX001',40*33000,'NV005',NULL,'PX001',NULL),
('CT022','2024-12-01 09:10','PX002','632201','155201',N'Xuất SP07 PX002',60*8000,'NV006',NULL,'PX002',NULL),
('CT023','2024-12-02 08:40','PX003','632201','155202',N'Xuất SP11 PX003',50*10000,'NV007',NULL,'PX003',NULL),
('CT024','2024-12-02 14:00','PX004','632201','155202',N'Xuất SP15 PX004',55*12000,'NV008',NULL,'PX004',NULL),
('CT025','2024-12-03 09:00','PX005','632101','155102',N'Xuất SP03 PX005',45*20000,'NV005',NULL,'PX005',NULL),
('CT026','2024-12-03 11:30','PX006','632201','155201',N'Xuất SP08 PX006',50*8500,'NV006',NULL,'PX006',NULL),
('CT027','2024-12-03 15:20','PX007','632201','155202',N'Xuất SP13 PX007',40*10000,'NV007',NULL,'PX007',NULL),
('CT028','2024-12-04 08:00','PX008','632101','156202',N'Xuất SP16 PX008',60*13000,'NV008',NULL,'PX008',NULL),
('CT029','2024-12-04 10:45','PX009','632101','156201',N'Xuất SP10 PX009',30*30000,'NV006',NULL,'PX009',NULL),
('CT030','2024-12-04 16:10','PX010','632201','156301',N'Xuất SP19 PX010',20*45000,'NV007',NULL,'PX010',NULL);


---------RBTV1------
CREATE TRIGGER trg_RBTV1_SoLuongNhap
ON ChiTietNhapKho
FOR INSERT, UPDATE
AS
BEGIN
    IF EXISTS(SELECT 1 FROM inserted WHERE SoLuongNhap <= 0)
    BEGIN
        RAISERROR(N'Số lượng nhập phải lớn hơn 0.', 16, 1);
        ROLLBACK TRANSACTION;
        RETURN;
    END
END;
---------RBTV2----------
CREATE TRIGGER trg_RBTV2_DonGiaNhap
ON ChiTietNhapKho
FOR INSERT, UPDATE
AS
BEGIN
    IF EXISTS(SELECT 1 FROM inserted WHERE DonGiaNhap <= 0)
    BEGIN
        RAISERROR(N'Đơn giá nhập phải > 0.', 16, 1);
        ROLLBACK TRANSACTION;
        RETURN;
    END
END;

----------RBVT3-----------
CREATE TRIGGER trg_RBTV3_SoLuongXuat
ON ChiTietXuatKho
FOR INSERT, UPDATE
AS
BEGIN
    IF EXISTS (SELECT 1 FROM inserted WHERE SoLuongXuat <= 0)
    BEGIN
        RAISERROR(N'Số lượng xuất phải lớn hơn 0.', 16, 1);
        ROLLBACK;
    END
END;

-------RBTV4-----------
CREATE TRIGGER trg_RBTV4_DonGiaXuat
ON ChiTietXuatKho
FOR INSERT, UPDATE
AS
BEGIN
    IF EXISTS (SELECT 1 FROM inserted WHERE DonGiaXuat <= 0)
    BEGIN
        RAISERROR(N'Đơn giá xuất phải lớn hơn 0.', 16, 1);
        ROLLBACK;
    END
END;
------RBTV5--------
CREATE TRIGGER trg_RBTV5_TongTien
ON HoaDon
FOR INSERT, UPDATE
AS
BEGIN
    IF EXISTS (SELECT 1 FROM inserted WHERE TongTien < 0)
    BEGIN
        RAISERROR(N'Tổng tiền hóa đơn không được âm.', 16, 1);
        ROLLBACK;
    END
END;

------RBVT6-------
CREATE TRIGGER trg_RBTV6_NgayHopLe
ON PhieuXuatKho
FOR INSERT, UPDATE
AS
BEGIN
    IF EXISTS(
        SELECT 1
        FROM inserted PX
        JOIN PhieuNhapKho PN ON PN.MaNV = PX.MaNV
        WHERE PX.NgayXuat < PN.NgayNhap
    )
    BEGIN
        RAISERROR(N'Ngày xuất không được nhỏ hơn ngày nhập.', 16, 1);
        ROLLBACK;
    END
END;

------RBTV7-----
CREATE TRIGGER trg_RBTV7_KiemTraTonKho
ON ChiTietXuatKho
FOR INSERT, UPDATE
AS
BEGIN
    IF EXISTS(
        SELECT 1
        FROM inserted I
        CROSS APPLY (
            SELECT 
                ISNULL((SELECT SUM(SoLuongNhap) FROM ChiTietNhapKho WHERE MaSP = I.MaSP), 0)
                -
                ISNULL((SELECT SUM(SoLuongXuat) FROM ChiTietXuatKho WHERE MaSP = I.MaSP AND MaPX <> I.MaPX), 0)
                AS TonKho
        ) T
        WHERE I.SoLuongXuat > T.TonKho
    )
    BEGIN
        RAISERROR(N'Số lượng xuất vượt quá tồn kho.', 16, 1);
        ROLLBACK;
    END
END;

--------RBTV8------
CREATE TRIGGER trg_RBTV8_MaNV
ON TaiKhoan
FOR INSERT, UPDATE
AS
BEGIN
    IF EXISTS(
        SELECT 1
        FROM inserted I
        WHERE NOT EXISTS (SELECT 1 FROM NhanVien NV WHERE NV.MaNV = I.MaNV)
    )
    BEGIN
        RAISERROR(N'Mã nhân viên không tồn tại.', 16, 1);
        ROLLBACK;
    END
END;

--------RBTV9---------
CREATE TRIGGER trg_RBTV9_TKNo_TKCo
ON ButToan
FOR INSERT, UPDATE
AS
BEGIN
    IF EXISTS (SELECT 1 FROM inserted WHERE TKNO = TKCO)
    BEGIN
        RAISERROR(N'TK Nợ và TK Có không được trùng nhau.',16,1);
        ROLLBACK;
    END
END;
---------RBVT10---------
CREATE TRIGGER trg_RBTV10_HoaDonTonTai
ON ButToan
FOR INSERT, UPDATE
AS
BEGIN
    IF EXISTS(
        SELECT 1 FROM inserted BT
        WHERE BT.MaHD IS NOT NULL
        AND NOT EXISTS (SELECT 1 FROM HoaDon H WHERE H.MaHD = BT.MaHD)
    )
    BEGIN
        RAISERROR(N'Mã hóa đơn trong bút toán không tồn tại.',16,1);
        ROLLBACK;
    END
END;

---------RBVT11---------
CREATE TRIGGER trg_RBTV11_LoaiTaiKhoan
ON ButToan
FOR INSERT, UPDATE
AS
BEGIN
    -- Kiểm tra TK Nợ phải là loại N
    IF EXISTS (
        SELECT 1
        FROM inserted I
        JOIN DMTKCT TK ON TK.SHTKCT = I.TKNO
        WHERE TK.LoaiTKCT <> 'N'
    )
    BEGIN
        RAISERROR(N'Tài khoản Nợ phải thuộc loại N.', 16, 1);
        ROLLBACK;
        RETURN;
    END

    -- Kiểm tra TK Có phải là loại C
    IF EXISTS (
        SELECT 1
        FROM inserted I
        JOIN DMTKCT TK ON TK.SHTKCT = I.TKCO
        WHERE TK.LoaiTKCT <> 'C'
    )
    BEGIN
        RAISERROR(N'Tài khoản Có phải thuộc loại C.', 16, 1);
        ROLLBACK;
        RETURN;
    END
END;

----------------------BC DT------------------
CREATE PROCEDURE sp_BaoCaoDoanhThu
AS
BEGIN
    SET NOCOUNT ON;

    ----------------------------------------------------
    -- 1. Báo cáo doanh thu chi tiết
    ----------------------------------------------------
    SELECT 
        hd.MaHD AS N'Mã hóa đơn',
        hd.NgayLap AS N'Ngày lập',
        kh.HoTen AS N'Khách hàng',
        nv.HoTen AS N'Nhân viên',
        hd.PTTT AS N'Phương thức thanh toán',
        hd.TrangThai AS N'Trạng thái',
        hd.TongTien AS N'Tổng tiền',
        CAST(hd.TongTien / 1.08 AS DECIMAL(12,2)) AS N'Doanh thu (chưa VAT)',
        CAST(hd.TongTien - (hd.TongTien / 1.08) AS DECIMAL(12,2)) AS N'Thuế VAT 8%'
    FROM HoaDon hd
    INNER JOIN KhachHang kh ON hd.MaKH = kh.MaKH
    INNER JOIN NhanVien nv ON hd.MaNV = nv.MaNV
    WHERE hd.TrangThai = N'Hoàn thành'
    ORDER BY hd.NgayLap DESC;

    ----------------------------------------------------
    -- 2. Tổng hợp doanh thu
    ----------------------------------------------------
    SELECT 
        COUNT(hd.MaHD) AS N'Tổng số hóa đơn',
        SUM(hd.TongTien) AS N'Tổng tiền',
        CAST(SUM(hd.TongTien / 1.08) AS DECIMAL(12,2)) AS N'Tổng doanh thu (chưa VAT)',
        CAST(SUM(hd.TongTien - (hd.TongTien / 1.08)) AS DECIMAL(12,2)) AS N'Tổng thuế VAT',
        AVG(hd.TongTien) AS N'Giá trị trung bình/hóa đơn'
    FROM HoaDon hd
    WHERE hd.TrangThai = N'Hoàn thành';

    ----------------------------------------------------
    -- 3. Doanh thu theo phương thức thanh toán
    ----------------------------------------------------
    SELECT 
        hd.PTTT AS N'Phương thức thanh toán',
        COUNT(hd.MaHD) AS N'Số hóa đơn',
        SUM(hd.TongTien) AS N'Tổng tiền',
        CAST(SUM(hd.TongTien / 1.08) AS DECIMAL(12,2)) AS N'Doanh thu (chưa VAT)',
        CAST((COUNT(hd.MaHD) * 100.0 / 
            (SELECT COUNT(*) FROM HoaDon WHERE TrangThai = N'Hoàn thành'))
            AS DECIMAL(5,2)) AS N'Tỷ lệ %'
    FROM HoaDon hd
    WHERE hd.TrangThai = N'Hoàn thành'
    GROUP BY hd.PTTT
    ORDER BY SUM(hd.TongTien) DESC;

    ----------------------------------------------------
    -- 4. Doanh thu theo sản phẩm
    ----------------------------------------------------
    SELECT 
        sp.MaSP AS N'Mã SP',
        sp.TenSP AS N'Tên sản phẩm',
        lsp.TenLoaiSP AS N'Loại sản phẩm',
        SUM(ct.SoLuong) AS N'Số lượng bán',
        SUM(ct.SoLuong * ct.DonGiaBan) AS N'Tổng tiền',
        CAST(SUM(ct.SoLuong * ct.DonGiaBan / 1.08) AS DECIMAL(12,2)) 
            AS N'Doanh thu (chưa VAT)'
    FROM ChiTietHoaDon ct
    INNER JOIN HoaDon hd ON ct.MaHD = hd.MaHD
    INNER JOIN SanPham sp ON ct.MaSP = sp.MaSP
    INNER JOIN LoaiSanPham lsp ON sp.MaLoaiSP = lsp.MaLoaiSP
    WHERE hd.TrangThai = N'Hoàn thành'
    GROUP BY sp.MaSP, sp.TenSP, lsp.TenLoaiSP
    ORDER BY SUM(ct.SoLuong * ct.DonGiaBan) DESC;

    ----------------------------------------------------
    -- 5. Top nhân viên bán hàng
    ----------------------------------------------------
    SELECT 
        nv.MaNV AS N'Mã NV',
        nv.HoTen AS N'Nhân viên',
        COUNT(hd.MaHD) AS N'Số hóa đơn',
        SUM(hd.TongTien) AS N'Tổng tiền',
        CAST(SUM(hd.TongTien / 1.08) AS DECIMAL(12,2)) 
            AS N'Doanh thu (chưa VAT)'
    FROM NhanVien nv
    INNER JOIN HoaDon hd ON nv.MaNV = hd.MaNV
    WHERE hd.TrangThai = N'Hoàn thành'
    GROUP BY nv.MaNV, nv.HoTen
    ORDER BY SUM(hd.TongTien) DESC;
END;
EXEC sp_BaoCaoDoanhThu;

---------------------BC PN---------------
CREATE PROCEDURE sp_BaoCaoPhieuNhap
AS
BEGIN
    SET NOCOUNT ON;

    SELECT 
        PN.MaPN AS N'Mã phiếu nhập',
        PN.NgayNhap AS N'Ngày nhập',
        NV.HoTen AS N'Nhân viên nhập',
        NCC.TenNCC AS N'Nhà cung cấp',
        SUM(CT.SoLuongNhap) AS N'Tổng số lượng',
        SUM(CT.SoLuongNhap * CT.DonGiaNhap) AS N'Tổng tiền',
        PN.GhiChuPN AS N'Ghi chú'
    FROM PhieuNhapKho PN
    INNER JOIN NhanVien NV ON PN.MaNV = NV.MaNV
    INNER JOIN NhaCungCap NCC ON PN.MaNCC = NCC.MaNCC
    INNER JOIN ChiTietNhapKho CT ON PN.MaPN = CT.MaPN
    GROUP BY 
        PN.MaPN, PN.NgayNhap, NV.HoTen, NCC.TenNCC, PN.GhiChuPN
    ORDER BY PN.NgayNhap DESC;
END;
EXEC sp_BaoCaoPhieuNhap;

--------------------------BC PX---------------
CREATE PROCEDURE sp_BaoCaoPhieuXuat
AS
BEGIN
    SET NOCOUNT ON;

    SELECT 
        PX.MaPX AS N'Mã phiếu xuất',
        PX.NgayXuat AS N'Ngày xuất',
        NV.HoTen AS N'Nhân viên xuất',
        SUM(CTX.SoLuongXuat) AS N'Tổng số lượng',
        SUM(CTX.SoLuongXuat * CTX.DonGiaXuat) AS N'Tổng tiền',
        PX.GhiChuPX AS N'Ghi chú'
    FROM PhieuXuatKho PX
    INNER JOIN NhanVien NV ON PX.MaNV = NV.MaNV
    INNER JOIN ChiTietXuatKho CTX ON PX.MaPX = CTX.MaPX
    GROUP BY 
        PX.MaPX, PX.NgayXuat, NV.HoTen, PX.GhiChuPX
    ORDER BY PX.NgayXuat DESC;
END;
EXEC sp_BaoCaoPhieuXuat;

