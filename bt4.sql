-- 1. HƯỚNG TIẾP CẬN 1 (LỌC TRỄ - BAD PRACTICE)
/*

Ý tưởng:

- GROUP BY toàn bộ dữ liệu
- Bao gồm:
  + COMPLETED
  + CANCELLED
  + FAILED
  + PENDING

Sau đó mới dùng HAVING để lọc.

Ví dụ:

SELECT hotel_id
FROM Bookings
GROUP BY hotel_id
HAVING
    SUM(
        CASE
            WHEN status = 'COMPLETED' THEN 1
            ELSE 0
        END
    ) >= 50
AND AVG(
        CASE
            WHEN status = 'COMPLETED' THEN total_price
        END
    ) > 3000000;


Nhược điểm:

- Database phải GROUP BY toàn bộ dữ liệu
- Bao gồm cả hàng triệu đơn lỗi/hủy không cần thiết
- Tốn RAM để gom nhóm
- Tốn CPU để tính toán SUM/AVG
- Tăng thời gian xử lý query

*/

-- 2. HƯỚNG TIẾP CẬN 2 (LỌC SỚM - CLEAN CODE)

/*

Ý tưởng:

Bước 1:
WHERE status = 'COMPLETED'
=> Loại bỏ dữ liệu rác ngay từ đầu

Bước 2:
GROUP BY hotel_id

Bước 3:
HAVING:
- COUNT(*) >= 50
- AVG(total_price) > 3000000

Ưu điểm:

- Giảm số lượng dòng cần GROUP BY
- Giảm RAM sử dụng
- Giảm CPU tính toán
- Query nhanh hơn
- Dễ đọc và dễ bảo trì

*/

-- 3. SO SÁNH HIỆU NĂNG

/*

Cách 1:
- GROUP BY toàn bộ dữ liệu trước
- Sau đó mới loại bỏ dữ liệu không cần

=> Database phải xử lý:
- nhiều dòng hơn
- nhiều phép tính hơn
- nhiều bộ nhớ hơn

Cách 2:
- WHERE lọc sớm dữ liệu cần thiết
- Chỉ GROUP BY dữ liệu hợp lệ

=> Database:
- giảm tải CPU
- giảm tải RAM
- tối ưu tốc độ query

*/

-- 4. CÂU SQL TỐI ƯU NHẤT
SELECT
    hotel_id,
    COUNT(*) AS total_completed_bookings,
    AVG(total_price) AS average_revenue
FROM Bookings
WHERE status = 'COMPLETED'
GROUP BY hotel_id
HAVING COUNT(*) >= 50
AND AVG(total_price) > 3000000;