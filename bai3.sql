CREATE TABLE bookings (
    id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT,
    status VARCHAR(20)
);

INSERT INTO bookings (user_id, status) VALUES -- lấy dữ liệu mẫu tham khảo 
-- User 1: ĐỦ điều kiện (12 đơn, 6 cancelled)
(1,'CONFIRMED'), (1,'CONFIRMED'), (1,'CONFIRMED'),
(1,'CONFIRMED'), (1,'CONFIRMED'), (1,'CONFIRMED'),
(1,'CANCELLED'), (1,'CANCELLED'), (1,'CANCELLED'),
(1,'CANCELLED'), (1,'CANCELLED'), (1,'CANCELLED'),

-- User 2: KHÔNG đủ (10 đơn, nhưng chỉ 5 cancelled)
(2,'CONFIRMED'), (2,'CONFIRMED'), (2,'CONFIRMED'),
(2,'CONFIRMED'), (2,'CONFIRMED'),
(2,'CANCELLED'), (2,'CANCELLED'), (2,'CANCELLED'),
(2,'CANCELLED'), (2,'CANCELLED'),

-- User 3: KHÔNG đủ (8 đơn < 10)
(3,'CONFIRMED'), (3,'CONFIRMED'), (3,'CONFIRMED'),
(3,'CANCELLED'), (3,'CANCELLED'), (3,'CANCELLED'),
(3,'CANCELLED'), (3,'CANCELLED'),

-- User 4: ĐỦ điều kiện (15 đơn, 7 cancelled)
(4,'CONFIRMED'), (4,'CONFIRMED'), (4,'CONFIRMED'),
(4,'CONFIRMED'), (4,'CONFIRMED'), (4,'CONFIRMED'),
(4,'CONFIRMED'), (4,'CONFIRMED'),
(4,'CANCELLED'), (4,'CANCELLED'), (4,'CANCELLED'),
(4,'CANCELLED'), (4,'CANCELLED'), (4,'CANCELLED'),
(4,'CANCELLED'),

-- User 5: KHÔNG đủ (10 đơn nhưng 0 cancelled)
(5,'CONFIRMED'), (5,'CONFIRMED'), (5,'CONFIRMED'),
(5,'CONFIRMED'), (5,'CONFIRMED'),
(5,'CONFIRMED'), (5,'CONFIRMED'), (5,'CONFIRMED'),
(5,'CONFIRMED'), (5,'CONFIRMED');

SELECT 
    user_id
FROM bookings
GROUP BY user_id
HAVING 
    COUNT(*) >= 10
    AND SUM(status = 'CANCELLED') > 5;
/*
Trình bày ý tưởng 
	bảng bookings (giả sử có user_id, status)
    Output: danh sách user_id thỏa mãn:
		Tổng đơn ≥ 10
		Số đơn CANCELLED > 5

*/
SELECT 
    user_id
FROM bookings
GROUP BY user_id
HAVING 
    COUNT(*) >= 10
    AND SUM(status = 'CANCELLED') > 5;