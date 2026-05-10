DELIMITER //
CREATE TRIGGER PreventStatusRevert
BEFORE UPDATE ON Appointments
FOR EACH ROW
BEGIN
    -- Lôi logic: Dùng NEW thay vì OLD khiến toàn bộ hệ thông bị "tê liệt"
    IF new.status = 'Completed' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Lỗi: Không được phép thao tác trên lịch khám đã hoàn thành!';
    END IF;
END //
DELIMITER ;
-- lỗi logic ở đây là dùng new thay vì dùng old 
UPDATE Appointments SET status = 'Cancelled' WHERE id = 1;
-- Lỗi: Không được phép thao tác trên lịch khám đã hoàn thành
drop trigger PreventStatusRevert ;
-- sửa lại code mới
DELIMITER //
CREATE TRIGGER PreventStatusRevert
BEFORE UPDATE ON Appointments
FOR EACH ROW
BEGIN
    -- thay new băng old
    IF OLD.status = 'Completed' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Lỗi: Không được phép thao tác trên lịch khám đã hoàn thành!';
    END IF;
END //
DELIMITER ;
