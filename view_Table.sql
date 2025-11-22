use studentregistration;
show databases;

select * from student;

select * from course;

select * from employees;

CREATE VIEW full_view AS
SELECT 
    s.studentID,
    s.f_name,
    s.email,
    c.courseId,
    c.courseName,
	e.emp_id,
    e.enrollemnt_date
FROM employees e
JOIN student s ON e.studentID = s.studentID
JOIN course c ON e.courseID = c.courseID;

select * from full_view;

update full_view 
set f_name = "Kanomozhi" where studentID = 1;

select * from full_view;

