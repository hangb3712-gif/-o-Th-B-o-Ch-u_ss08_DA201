-- Tạo database
CREATE DATABASE QuanLyGocCaPhe;
USE QuanLyGocCaPhe;

-- Tạo bảng ChiTietDonHang
CREATE TABLE ChiTietDonHang (
    ma_chi_tiet INT,
    ma_don_hang INT,
    ten_san_pham VARCHAR(100),
    so_luong INT,
    don_gia DECIMAL(10, 2),
    thanh_tien DECIMAL(10, 2)
);

-- Chèn dữ liệu mẫu
INSERT INTO ChiTietDonHang (ma_chi_tiet, ma_don_hang, ten_san_pham, so_luong, don_gia, thanh_tien) VALUES
(1, 1001, 'Cà Phê Sữa', 2, 29000.00, 58000.00),
(2, 1001, 'Bạc Xỉu', 1, 35000.00, 35000.00),
(3, 1002, 'Trà Đào Cam Sả', 1, 45000.00, 45000.00),
(4, 1003, 'Cà Phê Sữa', 1, 29000.00, 29000.00),
(5, 1004, 'Trà Sữa Trân Châu Đường Đen', 2, 55000.00, 110000.00),
(6, 1005, 'Bạc Xỉu', 1, 35000.00, 35000.00),
(7, 1006, 'Cà Phê Sữa', 3, 29000.00, 87000.00),
(8, 1006, 'Trà Chanh Gừng Mật Ong', 1, 42000.00, 42000.00),
(9, 1007, 'Trà Đào Cam Sả', 2, 45000.00, 90000.00),
(10, 1008, 'Trà Sữa Trân Châu Đường Đen', 1, 55000.00, 55000.00),
(11, 1009, 'Cà Phê Sữa', 1, 29000.00, 29000.00),
(12, 1010, 'Trà Chanh Gừng Mật Ong', 1, 42000.00, 42000.00);
-- NHIỆM VỤ 1: BÁO CÁO HIỆU SUẤT SẢN PHẨM
SELECT 
    ten_san_pham,
    SUM(so_luong) AS tong_so_ly_ban,
    SUM(thanh_tien) AS tong_doanh_thu,
    COUNT(DISTINCT ma_don_hang) AS so_don_hang_chua_sp
FROM ChiTietDonHang
GROUP BY ten_san_pham
ORDER BY tong_doanh_thu DESC;
-- NHIỆM VỤ 2: PHÂN TÍCH & ĐỀ XUẤT CHIẾN LƯỢC
-- Viết dưới dạng comment nhiều dòng ngay tại đây
/*
PHÂN LOẠI DỰA TRÊN HIỆU SUẤT:

1. Hai sản phẩm "NGÔI SAO" (doanh thu cao + phổ biến nhiều đơn nhất):
   ✔ Cà Phê Sữa
       - Tổng ly bán: cao nhất (2 + 1 + 3 + 1 = 7 ly)
       - Doanh thu: cao nhất (58000 + 29000 + 87000 + 29000 = 203,000đ)
       - Số đơn hàng: 4 đơn → mức phổ biến cao

   ✔ Trà Sữa Trân Châu Đường Đen
       - Doanh thu: 110,000 + 55,000 = 165,000đ
       - Số đơn hàng: 2 đơn (vẫn tốt)
       - Khối lượng bán ổn (3 ly)

→ Hai sản phẩm này vừa bán nhiều, vừa revenue cao → NGÔI SAO.

2. Hai sản phẩm "CẦN XEM XÉT" (doanh thu thấp + ít được chọn trong đơn hàng):
   ⚠ Trà Chanh Gừng Mật Ong
       - Doanh thu chỉ 42k + 42k = 84,000đ
       - Chỉ xuất hiện trong 2 đơn
       - Số ly bán thấp (2 ly)

   ⚠ Bạc Xỉu
       - Doanh thu: 35k + 35k = 70,000đ → thấp nhất
       - Chỉ xuất hiện trong 2 đơn
       - Số ly bán cực thấp (2 ly)

→ Đây là 2 sản phẩm doanh thu thấp nhất và ít được ưa chuộng.

-----------------------------------------------------------
ĐỀ XUẤT CHIẾN LƯỢC

⭐ Với sản phẩm NGÔI SAO: Cà Phê Sữa
   → Đề xuất: Chạy combo "Cà Phê Sữa + Snack" giảm 10% 
     để tăng số lượng ly bán trong giờ cao điểm (7–10h sáng).
     Lý do: sản phẩm bán tốt nhất → khuyến mãi sẽ kích cầu mạnh.

⚠ Với sản phẩm CẦN XEM XÉT: Bạc Xỉu
   → Đề xuất: Chạy chương trình "Dùng thử 29k" trong 7 ngày.
     Nếu doanh số không tăng → cân nhắc loại khỏi menu.

*/
