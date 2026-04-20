/*
 1. Input (Dữ liệu đầu vào)
min_trust_score (INT)
 Điểm tối thiểu từ hệ thống (VD: 80)
(Ngầm định trong DB):
status
trust_score
distance_km
 2. Output (Kết quả)
Danh sách tài xế:
 Đang hoạt động (AVAILABLE)
 Đủ điểm uy tín
 Sắp xếp:
Gần nhất trước
Nếu bằng khoảng cách → điểm cao hơn trước
*/
USE sesion05;
CREATE TABLE Drivers (
    id INT PRIMARY KEY AUTO_INCREMENT,
    driver_name VARCHAR(100),
    status VARCHAR(20),          
    trust_score INT,            
    distance_km DECIMAL(5,2)     
);
INSERT INTO Drivers (driver_name, status, trust_score, distance_km) VALUES
('Tài xế A', 'AVAILABLE', 90, 1.2),
('Tài xế B', 'AVAILABLE', 85, 1.5),
('Tài xế C', 'BUSY', 95, 0.8),
('Tài xế D', 'AVAILABLE', 70, 1.0),
('Tài xế E', 'AVAILABLE', 88, 1.5),
('Tài xế F', 'BLOCKED', 92, 0.5);

SET @min_trust_score = 80;

SET @min_trust_score = IF(@min_trust_score < 0, 0, @min_trust_score);

-- 6. Truy vấn Driver Matching 
SELECT 
    id,
    driver_name,
    trust_score,
    distance_km
FROM Drivers
WHERE status = 'AVAILABLE'
  AND trust_score >= @min_trust_score
ORDER BY 
    distance_km ASC,     
    trust_score DESC;    

-- 7. Tối ưu hiệu năng
CREATE INDEX idx_driver_match 
ON Drivers (status, trust_score, distance_km);