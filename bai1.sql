-- Phân tích: toán tử AND có thứ tự ưu tiên cao hơn toán tử OR nên 
-- phần code trên được hiểu rằng lọc ra nhà hàng ở quận 1 hoặc nhà hàng ở quận 3 có rating cao hơn 4.0
-- Thực thi: 
CREATE DATABASE session_5_bai_1;
USE session_5_bai_1;

CREATE TABLE Restaurants (
	restaurant_id INT PRIMARY KEY AUTO_INCREMENT,
    restaurant_name VARCHAR(100) NOT NULL,
    district VARCHAR(100) NOT NULL,
    rating FLOAT CHECK (rating BETWEEN 0.0 AND 5.0)
);

INSERT INTO Restaurants (restaurant_name, district, rating) VALUES
('Quán Ăn Ngon Phố Cổ', 'Quận Hoàn Kiếm', 4.5),
('Nhà Hàng Biển Xanh', 'Quận Sơn Trà', 4.8),
('Sushi 365', 'Quận 1', 4.2),
('Góc Đà Lạt Cafe', 'Quận 3', 3.9),
('Phở Gia Truyền', 'Quận Ba Đình', 4.7);

SELECT restaurant_name, district, rating 
FROM Restaurants
WHERE district IN ('Quân 1', 'Quận 3') AND rating > 4.0;