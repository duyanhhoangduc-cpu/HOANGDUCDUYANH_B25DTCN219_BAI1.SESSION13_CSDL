create database bai1_session13;
use bai1_session13;

update appointments
set appointment_date = '2025-01-15 09:00:00'
where appointment_id = 104;

drop trigger if exists preventpastappointments;

delimiter //

create trigger preventpastappointments
before update on appointments
for each row
begin

    if new.appointment_date < now() then
        signal sqlstate '45000'
        set message_text = 'loi: khong the dat lich kham vao thoi diem trong qua khu';
    end if;

end //

delimiter ;

-- old.appointment_date là giá trị lịch khám trước khi cập nhật
-- new.appointment_date là giá trị lịch khám mới sau khi cập nhật
-- trigger cũ kiểm tra old.appointment_date nên không chặn được trường hợp người dùng sửa lịch mới về quá khứ