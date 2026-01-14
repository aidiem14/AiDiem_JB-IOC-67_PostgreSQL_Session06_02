create table employee (
	id serial primary key,
	full_name varchar(100),
	department varchar(50),
	salary numeric(10,2),
	hire_date date
);

-- Thêm 6 nhân viên mới
insert into employee (full_name, department, salary, hire_date) values
('Nguyễn Văn An', 'IT', 6000000, '2023-01-01'),
('Đặng An Bình', 'IT', 10000000, '2023-02-14'),
('Trần Bình An', 'Kế Toán', 5000000, '2023-12-10'),
('Lương Ngọc Thảo', 'Kế Toán', 11000000, '2021-11-23'),
('Đặng Ngọc Trung', 'IT', 15000000, '2022-06-22'),
('Trần Văn Chương', 'IT', 6000000, '2023-07-22');

-- Cập nhật mức lương tăng 10% cho nhân viên thuộc phòng IT
update employee set salary = salary * 1.10 where department = 'IT';

-- Xóa nhân viên có mức lương dưới 6,000,000
delete from employee where salary < 6000000;

-- Liệt kê các nhân viên có tên chứa chứ "An" (không phân biệt hoa thường)
select * from employee where full_name ilike '%An%';

-- Hiển thị các nhân viên có ngày vào làm việc trong khoảng từ '2023-01-01' đến'2023-12-31'
select * from employee where hire_date between '2023-01-01' and '2023-12-31';