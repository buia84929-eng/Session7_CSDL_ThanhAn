	CREATE DATABASE company_management;
    USE company_management;
    
    CREATE TABLE departments (
		dept_id INT PRIMARY KEY AUTO_INCREMENT,
		dept_name VARCHAR(100) NOT NULL,
		location VARCHAR(255) NOT NULL
    );

    CREATE TABLE employees (
		emp_id INT PRIMARY KEY AUTO_INCREMENT,
        first_name VARCHAR(50) NOT NULL,
        last_name VARCHAR(50) NOT NULL,
        salary DECIMAL(10,2) NOT NULL,
		dept_id INT,
        hire_date DATE ,
        FOREIGN KEY (dept_id ) REFERENCES departments(dept_id )
    );
    
    INSERT INTO departments(dept_name,location)
    VALUES ('IT', 'HaNoi'),
		   ('Sales', 'Ho Chi Minh'),
           ('HR', 'Da Nang'),
           ('Marketing', 'HaNoi'),
           ('Finance', 'Ho Chi Minh');
           
	 INSERT INTO employees(first_name,last_name,salary,dept_id,hire_date)
     VALUES ('Anh','Nguyen','1500.00',1,'2023-01-10'),
			('Binh','Le','2500.00',1,'2022-05-15'),
            ('Chi','Tran','1200.00',2,'2024-02-20'),
            ('Dung','Pham','3000.00',2,'2021-11-05'),
            ('Giang','Vu','1800.00',3,'2023-08-12'),
            ('Hoang','Do','2200.00',NULL,'2024-01-01'),
            ('Huong','Ly','2100.00',4,'2023-03-15'),
            ('Khanh','Ngo','1700.00',4,'2022-12-01'),
            ('Lan','Mai','2800.00',1,'2021-06-20'),
            ('Minh','Phan','1400.00',5,'2024-04-10');

-- Câu số 6: Viết câu lệnh lấy ra first_name, last_name và salary của tất cả nhân viên, sắp xếp theo thứ tự lương giảm dần.
SELECT first_name,last_name,salary 
FROM employees
ORDER BY salary DESC;

-- Câu số 7: Sử dụng INNER JOIN để hiển thị danh sách gồm tên nhân viên và tên phòng ban mà họ đang làm việc.
SELECT CONCAT(e.first_name,' ' ,e.last_name) AS full_name, d.dept_name
FROM employees e
INNER JOIN departments d
ON e.dept_id = d.dept_id;
     
-- Câu số 8: Sử dụng LEFT JOIN để hiển thị tất cả nhân viên (kể cả những người chưa có phòng ban) và tên phòng ban tương ứng của họ.

SELECT CONCAT(e.first_name,' ' ,e.last_name) AS full_name, d.dept_name
FROM employees e
LEFT JOIN departments d
ON e.dept_id = d.dept_id;

-- Câu số 9: Sử dụng truy vấn lồng (Subquery) với toán tử IN để tìm danh sách nhân viên làm việc tại địa điểm 'Hanoi'.
-- Danh sách nhân viên làm việc tại địa điểm Hanoi 
SELECT * FROM employees
WHERE dept_id = 1;
-- Lấy ra id phòng ban có tên là Hanoi 
SELECT dept_id
FROM departments
WHERE location = 'Hanoi';

SELECT *
FROM employees
WHERE dept_id IN (
    SELECT dept_id
    FROM departments
    WHERE location = 'Hanoi'
);

-- Câu số 10: Sử dụng truy vấn lồng để tìm những nhân viên có mức lương cao hơn mức lương trung bình của toàn bộ công ty.
 SELECT AVG(salary)
    FROM employees;

SELECT *
FROM employees
WHERE salary > (
    SELECT AVG(salary)
    FROM employees
);

-- Câu số 11: Sử dụng truy vấn lồng để tìm những nhân viên có mức lương cao hơn mức lương trung bình của chính phòng ban mà nhân viên đó đang làm việc.
SELECT AVG(salary)
FROM employees
WHERE dept_id = e.dept_id;

SELECT *
FROM employees e
WHERE salary > (
    SELECT AVG(salary)
    FROM employees
    WHERE dept_id = e.dept_id
);
     
     
     