-- câu 1
-- 1. Tạo cơ sở dữ liệu mới
CREATE DATABASE QuanLyThuVien;

-- 2. Sử dụng cơ sở dữ liệu vừa tạo
USE QuanLyThuVien;

-- 3. Tạo bảng TacGia
CREATE TABLE TacGia (
    MaTacGia INT PRIMARY KEY AUTO_INCREMENT,
    TenTacGia VARCHAR(100) NOT NULL,
    QuocTich VARCHAR(50)
);

-- 4. Tạo bảng DocGia
CREATE TABLE DocGia (
    MaDocGia INT PRIMARY KEY AUTO_INCREMENT,
    TenDocGia VARCHAR(100) NOT NULL,
    DiaChi VARCHAR(255),
    SoDienThoai VARCHAR(15) UNIQUE
);

-- câu 2
-- Chèn dữ liệu vào bảng TacGia
INSERT INTO TacGia (TenTacGia, QuocGia) VALUES 
( 'Nguyễn Nhật Ánh' ,  'Việt Nam' ),
( 'JK Rowling' ,  'Anh' ),
( 'Haruki Murakami' ,  'Nhật Bản' ),
( 'Dale Carnegie' ,  'Mỹ' );

-- Chèn dữ liệu vào bảng DocGia
INSERT INTO DocGia (TenDocGia, DiaChi, SoDienThoai) VALUES 
( 'Nguyễn Văn A' ,  '123 Đường ABC, Hà Nội' ,  '0901234567' ),
( 'Trần Thị B' ,  '456 Đường XYZ, TP.HCM' ,  '0912345678' ),
( 'Lê Văn C' ,  '789 Đường LMN, Đà Nẵng' ,  '0923456789' ),
( 'Phạm Thị D' ,  '101 Đường QRS, Hà Nội' ,  '0934567890' ),
( 'Hoàng Văn E' ,  '202 Đường UVW, Cần Thơ' ,  '0945678901' );

-- câu 3
-- 1. Lấy danh sách tất cả các tác giả có quốc tịch "Việt Nam"
SELECT *
FROM TacGia
WHERE QuocTich = 'Việt Nam';
-- 2. Lấy danh sách các độc giả có địa chỉ ở "Hà Nội"
SELECT *
FROM DocGia
WHERE DiaChi = 'Hà Nội';
-- 3. Hiển thị TenDocGia và SoDienThoai của tất cả độc giả
SELECT TenDocGia, SoDienThoai
FROM DocGia;

-- câu 4
-- Bài thực hành: UPDATE và DELETE

-- 1. Cập nhật địa chỉ của độc giả Trần Thị B (MaDocGia = 2)
UPDATE DocGia
SET DiaChi = '200 Đường XYZ, TP. Thủ Đức'
WHERE MaDocGia = 2;

-- 2. Xóa tác giả Haruki Murakami (MaTacGia = 3)
DELETE FROM TacGia
WHERE MaTacGia = 3;

-- câu 5
-- Bài thực hành: Tạo bảng Sách với khóa ngoại & Insert dữ liệu

CREATE TABLE Sach (
    MaSach INT PRIMARY KEY AUTO_INCREMENT,
    TenSach VARCHAR(200) NOT NULL,
    NamXuatBan INT,
    MaTacGia INT,
    FOREIGN KEY (MaTacGia) REFERENCES TacGia(MaTacGia)
);

INSERT INTO Sach (TenSach, NamXuatBan, MaTacGia) VALUES
('Cho tôi xin một vé đi tuổi thơ', 2008, 1),
('Mắt biếc', 1990, 1),
('Harry Potter và Hòn đá Phù thủy', 1997, 2),
('Harry Potter và Phòng chứa Bí mật', 1998, 2),
('Đắc nhân tâm', 1936, 4);

-- câu 6
-- Bài Thực Hành: Lọc dữ liệu với AND và OR

-- 1. Sách xuất bản từ 1990 đến 2000
SELECT * FROM Sach
WHERE NamXuatBan BETWEEN 1990 AND 2000;

-- 2. Sách có tên Harry Potter (2 cuốn)
SELECT * FROM Sach
WHERE TenSach = 'Harry Potter và Hòn đá Phù thủy'
   OR TenSach = 'Harry Potter và Phòng chứa Bí mật';

-- 3. Sách của tác giả MaTacGia = 1 và xuất bản sau năm 2000
SELECT * FROM Sach
WHERE MaTacGia = 1
  AND NamXuatBan > 2000;

-- câu 7
-- Bài thực hành: Sắp xếp dữ liệu & Tạo bảng PhieuMuon

-- 1. Sách sắp xếp theo năm xuất bản (mới → cũ)
SELECT * FROM Sach
ORDER BY NamXuatBan DESC;

-- 2. Danh sách độc giả sắp xếp tên (A → Z)
SELECT * FROM DocGia
ORDER BY TenDocGia ASC;

-- 3. Tạo bảng PhieuMuon với khóa ngoại
CREATE TABLE PhieuMuon (
    MaPhieuMuon INT PRIMARY KEY AUTO_INCREMENT,
    NgayMuon DATE,
    NgayTra DATE NULL,
    MaDocGia INT,
    MaSach INT,
    FOREIGN KEY (MaDocGia) REFERENCES DocGia(MaDocGia),
    FOREIGN KEY (MaSach) REFERENCES Sach(MaSach)
);

-- câu 8
-- Bài thực hành: ALTER TABLE + UPDATE theo điều kiện

-- 1. Thêm cột TrangThai vào bảng Sach
ALTER TABLE Sach
ADD COLUMN TrangThai VARCHAR(50);

-- 2. Cập nhật trạng thái: Còn hàng (trước năm 2000)
UPDATE Sach
SET TrangThai = 'Còn hàng'
WHERE NamXuatBan < 2000;

-- 3. Cập nhật trạng thái: Mới nhập (từ năm 2000 trở đi)
UPDATE Sach
SET TrangThai = 'Mới nhập'
WHERE NamXuatBan >= 2000;

-- câu 9
-- Bài thực hành: Chèn & Truy vấn PhieuMuon

-- 1. Thêm 5 dòng dữ liệu vào PhieuMuon
INSERT INTO PhieuMuon (MaDocGia, MaSach, NgayMuon, NgayTra) VALUES
(1, 1, '2024-01-10', '2024-01-25'),
(2, 3, '2024-02-15', NULL),
(1, 2, '2024-03-01', '2024-03-15'),
(3, 4, '2024-03-05', NULL),
(5, 5, '2024-04-20', '2024-05-01');

-- 2. Phiếu mượn của độc giả MaDocGia = 1
SELECT * FROM PhieuMuon
WHERE MaDocGia = 1;

-- 3. Các phiếu mượn chưa trả (NgayTra IS NULL)
SELECT * FROM PhieuMuon
WHERE NgayTra IS NULL;

-- câu 10
-- Bài thực hành: Quy trình xử lý phụ thuộc dữ liệu (Xuất sắc)

-- 1. Kiểm tra độc giả có sách chưa trả hay không
SELECT * FROM PhieuMuon
WHERE MaDocGia = 1
  AND NgayTra IS NULL;

-- 2. Xóa toàn bộ lịch sử mượn của độc giả
DELETE FROM PhieuMuon
WHERE MaDocGia = 1;

-- 3. Xóa độc giả khỏi bảng DocGia
DELETE FROM DocGia
WHERE MaDocGia = 1;
