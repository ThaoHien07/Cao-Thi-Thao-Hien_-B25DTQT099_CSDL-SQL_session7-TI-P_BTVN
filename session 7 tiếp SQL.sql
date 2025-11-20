-- bài 5 --

CREATE TABLE Sales(
 transaction_id INT,
 transaction_date DATE,
 customer_id INT,
 total_amount DECIMAL(10, 2)
);

INSERT INTO Sales (transaction_id, transaction_date, customer_id, total_amount)
VALUES(101, '2023-10-02', 21, 75000.00),
(102, '2023-10-02', 35, 120000.00),
(103, '2023-10-03', 42, 350000.00),
(104, '2023-10-05', 21, 55000.00),
(105, '2023-10-07', 50, 210000.00),
(106, '2023-10-10', 35, 85000.00),
(107, '2023-10-11', 61, 450000.00),
(108, '2023-10-15', 21, 150000.00),
(109, '2023-10-18', 73, 95000.00),
(110, '2023-10-20', 42, 25000.00),
(111, '2023-10-22', 50, 320000.00),
(112, '2023-10-25', 21, 110000.00),
(113, '2023-10-27', 88, 180000.00),
(114, '2023-10-29', 35, 65000.00),
(115, '2023-10-30', 91, 295000.00);

SELECT SUM(total_amount) AS total_revenue
FROM Sales;

SELECT COUNT(*) AS total_transactions
FROM Sales;

SELECT AVG(total_amount) AS average_transaction_value
FROM Sales;

SELECT
MAX(total_amount) AS highest_transaction,
MIN(total_amount) AS lowest_transaction
FROM Sales;

SELECT 
MIN(transaction_date) AS earliest_transaction_date,
MAX(transaction_date) AS latest_transaction_date
FROM Sales;


-- bài 6 --

create table DangKyGoi (
	ma_dang_ky INT,
    ma_khach_hang INT,
    ten_goi VARCHAR(50), 
    phi_hang_thang DECIMAL(10, 2),
    ngay_bat_dau DATE
);

INSERT INTO DangKyGoi (ma_dang_ky, ma_khach_hang, ten_goi, phi_hang_thang, ngay_bat_dau) VALUES
(1, 101, 'Cơ Bản', 99000.00, '2022-01-15'),
(2, 102, 'Cao Cấp', 259000.00, '2021-06-20'),
(3, 103, 'Tiêu Chuẩn', 179000.00, '2023-03-10'),
(4, 101, 'Tiêu Chuẩn', 179000.00, '2023-05-20'),
(5, 104, 'Cao Cấp', 259000.00, '2021-11-01'),
(6, 102, 'Tiêu Chuẩn', 179000.00, '2023-01-30'),
(7, 105, 'Cơ Bản', 99000.00, '2023-08-12'),
(8, 104, 'Cao Cấp', 259000.00, '2022-11-01'),
(9, 102, 'Cơ Bản', 99000.00, '2023-09-05'),
(10, 104, 'tiêu Chuẩn', 179000.00, '2023-02-15'),
(11, 101, 'Cao Cấp', 259000.00, '2023-10-01');

select a.ten_goi , count(a.ma_dang_ky) as so_luot_dang_ky , count(a.phi_hang_thang) as tong_doang_thu
from dangkygoi a
group by ten_goi;


select a.ma_khach_hang , count(a.phi_hang_thang) as tong_doang_thu , count(a.ma_dang_ky) as so_goi_da_mua , min(ngay_bat_dau) as ngay_tham_gia_dau_tien
from dangkygoi a
group by a.ma_khach_hang;


-- bài 7 --

CREATE TABLE ChiTietDonHang (
    ma_chi_tiet INT,
    ma_don_hang INT,
    ten_san_pham VARCHAR(100),
    so_luong INT,
    don_gia DECIMAL(10, 2),
    thanh_tien DECIMAL(10, 2)
);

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

select a.ten_san_pham, sum(a.so_luong)AS tong_so_ly_ban, sum(a.don_gia)AS tong_doanh_thu, count(a.ma_don_hang) AS so_don_hang_chua_sp
from chitietdonhang a
group by a.ten_san_pham;

/*
Phân loại sản phẩm:
--------------------
Sản phẩm "Ngôi Sao" (Hiệu suất tốt nhất):
1. Cà Phê Sữa:
   - Lý do: Mặc dù tổng doanh thu (174.000) không cao nhất do giá đơn vị thấp, nhưng nó có số lượt bán (7 ly) và **mức độ phổ biến** (4 đơn hàng) cao nhất. Đây là sản phẩm "mồi" quan trọng, khách hàng thường xuyên mua.
2. Trà Sữa Trân Châu Đường Đen:
   - Lý do: Có **tổng doanh thu cao nhất (165.000)** với chỉ 2 đơn hàng, cho thấy đây là sản phẩm có giá trị cao, được mua với số lượng lớn (2 ly/lần) trong các giao dịch.

Sản phẩm "Cần Xem Xét" (Hiệu suất thấp nhất):
1. Bạc Xỉu:
   - Lý do: Tổng doanh thu và số lượng bán đều thấp nhất (2 ly, 70.000) trong số các sản phẩm được mua trong 2 đơn hàng. Nó có vẻ không nổi bật so với các sản phẩm khác cùng mức giá.
2. Trà Chanh Gừng Mật Ong:
   - Lý do: Tổng doanh thu (84.000) và số lượng bán (2 ly) cũng ở mức thấp. Mặc dù là đồ uống theo mùa/lựa chọn sức khỏe, nó cần thêm sự quảng bá.

Đề xuất chiến lược:
--------------------
Đối với sản phẩm "Ngôi sao" (Ví dụ: Cà Phê Sữa):
- **Chương trình khuyến mãi:** Áp dụng chiến lược "Bán chéo" (Cross-sell): **"Thêm 5.000 VND để nâng cấp Cà Phê Sữa thành combo Bánh ngọt nhỏ"**. Điều này sẽ giúp tăng giá trị đơn hàng (AOV) trên sản phẩm đã phổ biến.

Đối với sản phẩm "Cần Xem Xét" (Ví dụ: Bạc Xỉu):
- **Hành động cụ thể:** **Giảm giá dùng thử và đổi tên/công thức:** Giảm 10% giá Bạc Xỉu trong một tuần. Đồng thời, xem xét thay đổi công thức hoặc đổi tên thành "Bạc Xỉu Truyền Thống" để nhấn mạnh giá trị hương vị hoặc làm nổi bật sự khác biệt của nó. Nếu không cải thiện, nên cân nhắc loại bỏ để tối ưu hóa menu.
*/



-- bài 8 --


CREATE TABLE DonHang (
    ma_don_hang INT,
    ma_khach_hang INT,
    ngay_dat_hang DATE,
    tong_gia_tri DECIMAL(12, 2)
);

INSERT INTO DonHang (ma_don_hang, ma_khach_hang, ngay_dat_hang, tong_gia_tri) VALUES
(1, 101, '2023-01-20', 350000.00),
(2, 102, '2023-02-10', 1250000.00),
(3, 103, '2023-02-15', 180000.00),
(4, 101, '2023-03-05', 450000.00),
(5, 104, '2023-03-22', 850000.00),
(6, 102, '2023-04-11', 980000.00),
(7, 105, '2023-04-18', 250000.00),
(8, 101, '2023-05-25', 220000.00),
(9, 103, '2023-06-01', 320000.00),
(10, 104, '2023-06-30', 1500000.00),
(11, 102, '2023-07-14', 750000.00),
(12, 101, '2023-08-09', 650000.00),
(13, 106, '2023-09-01', 2800000.00),
(14, 103, '2023-09-20', 250000.00),
(15, 102, '2023-10-10', 1150000.00),
(16, 104, '2023-11-05', 450000.00),
(17, 101, '2023-11-28', 150000.00),
(18, 102, '2023-12-15', 2100000.00);

select a.ma_Khach_hang , sum(a.tong_gia_tri) AS tong_chi_tieu , count(a.ma_don_hang) AS tong_so_don_hang , avg(a.tong_gia_tri) AS chi_tieu_trung_binh , min(a.ngay_dat_hang) as ngay_dau_tien ,max(a.ngay_dat_hang) as ngay_gan_nhat
from donhang a
group by ma_khach_hang;

/*
HỆ THỐNG PHÂN HẠNG KHÁCH HÀNG (Loyalty Program)

1. Hạng BẠC (Bronze) 
--------------------
Tiêu chí Phân hạng:
- KHÔNG đáp ứng tiêu chí Vàng hoặc Bạch Kim.
- Tổng chi tiêu (tong_chi_tieu) < 1,500,000 VND.
- HOẶC (Tổng chi tiêu < 2,500,000 VND và Tổng số đơn hàng < 3).

Quyền lợi Đặc biệt:
- Nhận thông báo sớm về các chương trình khuyến mãi chung.
- Tích điểm thưởng cơ bản (100 VND = 1 điểm).
- Giảm giá 5% cho đơn hàng đầu tiên của tháng.

2. Hạng VÀNG (Gold) 
--------------------
Tiêu chí Phân hạng:
- Tổng chi tiêu (tong_chi_tieu) >= 1,500,000 VND
- VÀ Tổng số đơn hàng (tong_so_don_hang) >= 3.
- VÀ Tổng chi tiêu < 4,000,000 VND.

Quyền lợi Đặc biệt:
- Miễn phí vận chuyển cho các đơn hàng từ 500,000 VND.
- Giảm giá cố định 10% tất cả các ngày trong tuần.
- Quà tặng sinh nhật trị giá 100,000 VND.
- Tích điểm thưởng nâng cao (100 VND = 1.5 điểm).

3. Hạng BẠCH KIM (Platinum) 
--------------------
Tiêu chí Phân hạng:
- Tổng chi tiêu (tong_chi_tieu) >= 4,000,000 VND
- HOẶC (Tổng chi tiêu >= 2,500,000 VND VÀ chi_tieu_trung_binh >= 1,000,000 VND).

Quyền lợi Đặc biệt:
- Miễn phí vận chuyển cho TẤT CẢ các đơn hàng.
- Giảm giá cố định 15% tất cả các ngày trong tuần.
- Ưu tiên hỗ trợ qua hotline/chat riêng.
- Tặng 01 sản phẩm mới ra mắt miễn phí hàng quý.
- Tích điểm thưởng cao nhất (100 VND = 2 điểm).

Lập luận về Tiêu chí Phân hạng:
------------------------------
Các ngưỡng chi tiêu và số đơn hàng được thiết lập dựa trên sự phân bổ thực tế của dữ liệu để đảm bảo các hạng có ý nghĩa và phân tách được các nhóm khách hàng khác nhau.
- **Bạch Kim:** Ngưỡng 4,000,000 VND được chọn để cô lập **Khách hàng chi tiêu cao nhất (High Spenders)** (như KH 102). Tiêu chí thay thế (>= 2,500,000 VND và đơn trung bình >= 1,000,000 VND) được thêm vào để công nhận những khách hàng có **Giá trị đơn hàng cao (High Value)**, ngay cả khi họ không mua thường xuyên (như KH 106, người chỉ có 1 đơn hàng nhưng trị giá rất lớn).
- **Vàng:** Ngưỡng 1,500,000 VND và >= 3 đơn hàng được thiết lập để xác định nhóm **Khách hàng trung thành, mua thường xuyên (Loyal, Frequent Shoppers)** (như KH 101). Họ là những người mang lại dòng tiền ổn định và cần được khuyến khích để tăng chi tiêu lên hạng Bạch Kim.
- **Bạc:** Đây là nhóm khách hàng cơ bản, mới hoặc chỉ mua một lần với giá trị thấp. Quyền lợi ở mức cơ bản để khuyến khích họ quay lại và đạt tới hạng Vàng.
*/