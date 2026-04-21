use ss6;
CREATE TABLE Bookings (
    booking_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    status VARCHAR(20) NOT NULL,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);
SELECT user_id
FROM Bookings
GROUP BY user_id
HAVING 
    COUNT(*) >= 10
    -- count là dùng để đếm tổng số dòng
    AND SUM(status = 'CANCELLED') > 5;
-- dung select duyet qua tat ca human_id 
-- dung having loc lai theo yeu cau de bai
    