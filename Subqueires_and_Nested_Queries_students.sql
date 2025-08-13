Use college;
Drop Table if exists student_details;
CREATE TABLE student_details
(Stu_id INT PRIMARY KEY,
Name VARCHAR(100) Not Null,
Gender VARCHAR(10),
Date_of_Birth VARCHAR(10),
Course VARCHAR(50),
Marks INT
);

INSERT INTO student_details Values
(300, 'Ankit', 'Male', '10-06-2003', "Life Science", 82),
(301, 'Gaurav', 'Male', '22-03-2002', "Psycology", 94),
(302, 'Aditi', 'Female', '31-11-2004', "Computer Science", 95),
(303, 'Peter', 'Male', '15-02-2003', "Life Science", 99),
(304, 'Kashish', 'Female', '11-07-2003', "Life Science", 89),
(305, 'Shaurya', 'Male', '21-12-2004', "Chemistry", 90),
(306, 'Ella', 'Female', '29-08-2002', "Psycology", 84),
(307, 'Ritika', 'Female', '04-12-2004', "Chemistry", 77),
(308, 'Aditya', 'Male', '23-10-2004', "Computer Science", 91),
(309, 'Daniel', 'Male', '30-09-2003', "French", 96),
(310, 'Anna', 'Female', '13-10-2002', "French", 93),
(311, 'Nakul', 'Male', '28-05-2002', "Chemistry", 75);

Select * from student_details;

-- Scalar Subquery
Select Stu_id, Name, Course, Marks from student_details
Where Marks > (
   Select Avg(Marks)  
   from student_details);
   
--  Correlated Subquery
Select teacher_Id, t_Name, Department, Salary
from teacher_details t
Where Salary > (
     Select Avg(Salary)
     from teacher_details
     Where Department = t.department);

-- Nested Query
SELECT Teacher_id, t_name, Department, Salary
FROM (
    SELECT Teacher_id, t_name, Department, Salary,
           (SELECT AVG(Salary)
            FROM teacher_details
            WHERE Department = outer_table.Department) AS dept_avg_salary
    FROM teacher_details AS outer_table
) AS sub
WHERE Salary > dept_avg_salary;

Select * from student_details s
Where Marks < (
   Select Avg(Marks)
   from student_details
   Where Stu_id= s.Stu_id);

-- Subqueries witn IN
Select Stu_id, Name, Course from student_details
Where Course IN(
    Select Department
    from teacher_details);
    
Select Stu_id, Name, Course from student_details
Where Course IN( 
    Select Department
    from teacher_details
    Where t_Name = "Vaibhav Singh");

-- Subqueries with Exists
Select Stu_id, Name, Course, Marks 
from student_details s
Where Exists(
   Select 1
   from teacher_details t
   Where t.Department = s.Course
   And Marks >= 95);
   
-- Subqueries with ( = )
   Select Teacher_Id, t_Name, Department, Salary
   from teacher_details
   Where Salary = (
     Select Max(Salary)
     from teacher_details);
    
-- Nested QuerY
Select Stu_id, Name, Course, Marks
From(
     Select Stu_id, Name, Course, Marks,
       (Select Avg(Marks)
       from student_details 
	   Where Course= s.Course) As Course_Avg
	 From student_details s
) As Crs
Where Marks > Course_Avg;



