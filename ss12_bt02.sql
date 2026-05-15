UPDATE Appointments SET status = 'Completed' WHERE appointment_id = 104;
-- Để kiểm tra xem một lịch khám trong quá khứ đã hoàn thành hay chưa, 
-- ta phải dùng đối tượng OLD. Lý do là vì OLD chứa dữ liệu của bản ghi trước khi câu lệnh UPDATE được thực thi,
-- giúp ta biết được trạng thái ban đầu của lịch khám, trong khi NEW chứa dữ liệu mới đang được cố gắng cập nhật vào hệ thống.

DROP TRIGGER IF EXISTS PreventStatusRevert;
DELIMITER //

CREATE TRIGGER PreventStatusRevert
BEFORE UPDATE ON Appointments
FOR EACH ROW
BEGIN
    IF OLD.status = 'Completed' THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Lỗi: Không được phép thao tác trên lịch khám này!';
    END IF;
END //

DELIMITER ;