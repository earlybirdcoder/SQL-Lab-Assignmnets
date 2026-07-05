//Create database Studentmanagementsystem contain  "Student" table with the following a columns:StudentId,FirstName,lastName
and "Course" table with the following a columns: CourseId,CourseName 
and Enrollment table with the following a columns:EnrollmentID,StudentID(Foreign key),CourseID(Foreign Key).
You want to use inner join to generate a list of all possible student-course combinations.

//database creation
create database StudentManagementSystemm;
Query OK, 1 row affected (0.02 sec)

mysql> use  StudentManagementSystemm;
Database changed
 
//creating student table
mysql> create table student(Student_id int primary key, first_name varchar(50) not null, last_name varchar(50) not null);
Query OK, 0 rows affected (0.08 sec)

//desc

mysql> desc student;
+------------+-------------+------+-----+---------+-------+
| Field      | Type        | Null | Key | Default | Extra |
+------------+-------------+------+-----+---------+-------+
| Student_id | int         | NO   | PRI | NULL    |       |
| first_name | varchar(50) | NO   |     | NULL    |       |
| last_name  | varchar(50) | NO   |     | NULL    |       |
+------------+-------------+------+-----+---------+-------+
3 rows in set (0.01 sec)

//inserting records in student table
mysql> insert into student values(1,'sabihaa','pinjari');
Query OK, 1 row affected (0.01 sec)

mysql> insert into student values(2,'samiya','shaikh');
Query OK, 1 row affected (0.01 sec)

mysql> insert into student values(3,'ariba','khan');
Query OK, 1 row affected (0.00 sec)

mysql> insert into student values(4,'neha','vishwakarma');
Query OK, 1 row affected (0.01 sec)

mysql> insert into student values(5,'priya','sharma');
Query OK, 1 row affected (0.01 sec)


//course table
mysql> create table course(course_id int primary key not null, course_name varchar(50) not null);
Query OK, 0 rows affected (0.03 sec)
//desc
mysql> desc course;
+-------------+-------------+------+-----+---------+-------+
| Field       | Type        | Null | Key | Default | Extra |
+-------------+-------------+------+-----+---------+-------+
| course_id   | int         | NO   | PRI | NULL    |       |
| course_name | varchar(50) | NO   |     | NULL    |       |
+-------------+-------------+------+-----+---------+-------+
2 rows in set (0.00 sec)


//inserting value
mysql> insert into course values(101, 'BSC IT');
Query OK, 1 row affected (0.01 sec)

mysql> insert into course values(102, 'BSC CS');
Query OK, 1 row affected (0.00 sec)

mysql> insert into course values(103, 'BSC chemistry');
Query OK, 1 row affected (0.00 sec)

mysql> insert into course values(104, 'diploma in anesthesia tech.');
Query OK, 1 row affected (0.00 sec)

mysql> insert into course values(105, 'D pharmacy');
Query OK, 1 row affected (0.00 sec)

//enrollment table
mysql> create table enrollment(enrollment_id int primary key not null, Student_id int not null, course_id int not null, foreign key(Student_id) references student(Student_id), foreign key(course_id) references course(course_id));
Query OK, 0 rows affected (0.15 sec)

//desc of table
mysql> desc enrollment;
+---------------+------+------+-----+---------+-------+
| Field         | Type | Null | Key | Default | Extra |
+---------------+------+------+-----+---------+-------+
| enrollment_id | int  | NO   | PRI | NULL    |       |
| Student_id    | int  | NO   | MUL | NULL    |       |
| course_id     | int  | NO   | MUL | NULL    |       |
+---------------+------+------+-----+---------+-------+
3 rows in set (0.00 sec)

//inserting values:

mysql> insert into enrollment values(111,1,101);
Query OK, 1 row affected (0.01 sec)

mysql> insert into enrollment values(112,2,102);
Query OK, 1 row affected (0.00 sec)

mysql> insert into enrollment values(113,3,103);
Query OK, 1 row affected (0.00 sec)

mysql> insert into enrollment values(114,4,104);
Query OK, 1 row affected (0.00 sec)

mysql> insert into enrollment values(115,5,105);
Query OK, 1 row affected (0.00 sec)



//query:

mysql> select s.student_id,s.first_name,s.last_name,c.course_id,c.course_name from student s inner join enrollment e on s.student_id = e.student_id inner join course c on e.course_id = c.course_id;
+------------+------------+-------------+-----------+-----------------------------+
| student_id | first_name | last_name   | course_id | course_name                 |
+------------+------------+-------------+-----------+-----------------------------+
|          1 | sabihaa    | pinjari     |       101 | BSC IT                      |
|          2 | samiya     | shaikh      |       102 | BSC CS                      |
|          3 | ariba      | khan        |       103 | BSC chemistry               |
|          4 | neha       | vishwakarma |       104 | diploma in anesthesia tech. |
|          5 | priya      | sharma      |       105 | D pharmacy                  |
+------------+------------+-------------+-----------+-----------------------------+
5 rows in set (0.00 sec)