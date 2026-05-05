CREATE DATABASE HospitalDB;
USE HospitalDB;

-- Tạo bảng Patients
CREATE TABLE Patients (
    patient_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100),
    phone VARCHAR(15),
    address TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Procedure để chèn 500,000 dòng dữ liệu giả lập
DELIMITER //
CREATE PROCEDURE SeedPatients()
BEGIN
    DECLARE i INT DEFAULT 1;
    SET i = 1;
    WHILE i <= 500000 DO
        INSERT INTO Patients (full_name, phone, address) 
        VALUES (
            CONCAT('Patient Name ', i), 
            CONCAT('09', LPAD(FLOOR(RAND() * 100000000), 8, '0')), 
            'Hanoi, Vietnam'
        );
        SET i = i + 1;
    END WHILE;
END //
DELIMITER ;

-- Thực thi chèn dữ liệu (Quá trình này có thể mất vài phút tùy cấu hình máy)
CALL SeedPatients();

-- Đo thời gian thực thi (Bật profile)
SET profiling = 1;

SELECT * FROM Patients WHERE phone = '0912345678'; -- Thay bằng số phone bất kỳ trong DB

-- Kiểm tra cách vận hành
EXPLAIN SELECT * FROM Patients WHERE phone = '0912345678';

CREATE INDEX idx_phone ON Patients(phone);

SELECT * FROM Patients WHERE phone = '0912345678';

EXPLAIN SELECT * FROM Patients WHERE phone = '0912345678';
