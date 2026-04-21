-- doan code tren bi database engine tu choi vi o tren dong select ta da su dung group by va thay vi su dung where thi su dung them having 
CREATE TABLE Bookings (
    booking_id INT,
    city VARCHAR(50),
    status VARCHAR(20),
    total_price DECIMAL(10,2)
);
INSERT INTO Bookings (booking_id, city, status, total_price) VALUES
(1, 'Hanoi', 'COMPLETED', 100),
(2, 'Hanoi', 'COMPLETED', 200),
(3, 'Hanoi', 'CANCELLED', 150),

(4, 'HCM', 'COMPLETED', 300),
(5, 'HCM', 'COMPLETED', 0),
(6, 'HCM', 'PENDING', 250),

(7, 'Danang', 'COMPLETED', 400),
(8, 'Danang', 'COMPLETED', 100),
(9, 'Danang', 'CANCELLED', 50),

(10, 'Hue', 'PENDING', 200),
(11, 'Hue', 'COMPLETED', 0);
SELECT city, SUM(total_price) AS revenue
FROM Bookings
WHERE status = 'COMPLETED'
GROUP BY city
having revenue > 0;