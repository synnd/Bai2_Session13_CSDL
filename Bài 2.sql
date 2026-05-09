-- Đoạn mã lệnh lỗi
DELIMITER //
CREATE TRIGGER PreventStatusRevert
BEFORE UPDATE ON Appointments
FOR EACH ROW
BEGIN
-- Lôi logic: Dùng NEW thay vì OLD khiến toàn bộ hệ thống bị "tê liệt"
	IF NEW.status = 'Completed' THEN
	SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Lôi: Không được phép thao tác trên lịch khám
	này!';
	END IF;
END //
DELIMITER ;

update appointments
set status= 'Completed'
where appointment_id = 104;

-- Để kiểm tra lịch khám trong quá khứ đã hoàn thành hay chưa ra cần sử dụng OLD để lấy dữ liệu 
-- trước khi update để kiểm tra
drop trigger PreventStatusRevert;
DELIMITER //
CREATE TRIGGER PreventStatusRevert
BEFORE UPDATE ON Appointments
FOR EACH ROW
BEGIN
-- Lôi logic: Dùng NEW thay vì OLD khiến toàn bộ hệ thống bị "tê liệt"
	IF OLD.status = 'Completed' THEN
	SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Lôi: Không được phép thao tác trên lịch khám
	này!';
	END IF;
END //
DELIMITER ;