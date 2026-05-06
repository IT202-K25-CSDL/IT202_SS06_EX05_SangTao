CREATE DATABASE IF NOT EXISTS TourismManagement;
USE TourismManagement; 

CREATE TABLE Rooms (
    room_id INT PRIMARY KEY,
    room_name VARCHAR(100)
);

CREATE TABLE Bookings (
    id INT PRIMARY KEY,
    user_id INT,
    room_id INT, 
    city VARCHAR(50),
    total_price DECIMAL(15,0),
    status VARCHAR(20)
);

INSERT INTO Rooms (room_id, room_name) VALUES 
(1, 'Phòng Deluxe 01'), (2, 'Phòng Deluxe 02'), (3, 'Phòng Suite 01');

INSERT INTO Bookings (id, user_id, room_id, city, total_price, status) VALUES
(20, 101, 1, 'Đà Nẵng', 500000, 'CANCELLED'),
(21, 101, 2, 'Đà Nẵng', 500000, 'COMPLETED');

SELECT 
    r.room_id, 
    r.room_name
FROM 
    Rooms r
WHERE NOT EXISTS (
    SELECT 1 
    FROM Bookings b 
    WHERE b.room_id = r.room_id
);

/*
WHERE room_id NOT IN (SELECT room_id FROM Bookings)

Nếu trong bảng Bookings có ít nhất một dòng mà room_id mang giá trị NULL
Giả sử tập hợp trong Subquery là {1, 2, NULL}.

Biểu thức trở thành: room_id <> 1 AND room_id <> 2 AND room_id <> NULL.
bất cứ phép so sánh nào với NULL (như room_id <> NULL) đều trả về kết quả là UNKNOWN.
Vì dùng phép AND, chỉ cần một vế là UNKNOWN thì toàn bộ biểu thức sẽ không bao giờ trả về TRUE.
Hậu quả: Hệ thống sẽ trả về kết quả rỗng (0 dòng), khiến bạn bỏ sót toàn bộ danh sách "Phòng Chết", dù thực tế có rất nhiều phòng chưa được đặt.

Sử dụng NOT EXISTS
NOT EXISTS kiểm tra sự tồn tại của dòng dữ liệu và không bị ảnh hưởng bởi giá trị NULL trong cột so sánh. Nó xử lý logic hiệu quả hơn NOT IN.
*/