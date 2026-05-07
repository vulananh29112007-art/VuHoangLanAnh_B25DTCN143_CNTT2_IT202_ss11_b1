use hospital_2;
/*Quy tắc hệ thống: Chỉ được phép hủy những lịch khám đang ở trạng thái 'Pending'.
 Vấn đề hiện tại 

Một lịch khám đã hoàn tất vẫn bị hệ thống cho phép hủy, gây sai lệch dữ liệu và ảnh hưởng đến việc chốt sổ của kế toán.
*/

DELIMITER //

CREATE PROCEDURE CancelAppointment(IN p_appointment_id INT)
BEGIN
declare v_status varchar(20);

select status 
into v_status 
from Appointments
where appointment_id = p_appointment_id;

if v_status = 'Pending' then
UPDATE Appointments
SET status = 'Cancelled'
WHERE appointment_id = p_appointment_id;
end if;
END //

DELIMITER ;
call CancelAppointment('104');

-- Cập nhật trạng thái lịch khám thành "Đã hủy"
-- sai logic vì Chỉ được phép hủy những lịch khám đang ở trạng thái 'Pending', nhưng trong phần code, ko có chỗ nào thể hiện rằng trạng thái đang ở pending mà lại update rồi
