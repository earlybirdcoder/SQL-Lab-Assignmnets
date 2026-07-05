/*● Create a database with the name StudentManagementSystem. 

Create a table with named Student with attributes

● StudentID (Primary Key) ● FirstName ● LastName ● DateOfBirth ● Gender ● Email ● Phone

Insert 5 Records in students table*/



 create database StudentManagementSystem;
Query OK, 1 row affected (0.02 sec)

mysql> use StudentManagementSystem;
Database changed
mysql> create table Student(StudentID varchar(10) not null primary key, FirstName varchar(30) not null, LastName varchar(30) not null,DateOfBirth DateTime not null, Gender varchar(10) not null, Email varchar(30) not null, Phone varchar(10) not null);
Query OK, 0 rows affected (0.14 sec)

mysql> desc Student;
+-------------+-------------+------+-----+---------+-------+
| Field       | Type        | Null | Key | Default | Extra |
+-------------+-------------+------+-----+---------+-------+
| StudentID   | varchar(10) | NO   | PRI | NULL    |       |
| FirstName   | varchar(30) | NO   |     | NULL    |       |
| LastName    | varchar(30) | NO   |     | NULL    |       |
| DateOfBirth | datetime    | NO   |     | NULL    |       |
| Gender      | varchar(10) | NO   |     | NULL    |       |
| Email       | varchar(30) | NO   |     | NULL    |       |
| Phone       | varchar(10) | NO   |     | NULL    |       |
+-------------+-------------+------+-----+---------+-------+
7 rows in set (0.01 sec)

mysql> Insert into Student values('S01', 'Sneha', 'Sharma', '2002-05-14', 'Female', 'sneharsharma@gmail.com', '9876543210'), ('S02', 'Alisha', 'Shaikh', '2003-08-22', 'Female', 'alishashk2003@gmail.com', '7656543223'), ('S03', 'Rohan', 'Verma', '2001-11-10', 'Male', 'rohanverma2001@gmail.com', '8876512212'),('S04', 'Priya', 'Nair', '2002-03-18', 'Female', 'priyanair123@gmail.com', '884754323'),('S05', 'Arjun', 'Singh', '2003-07-29', 'Male', 'arjunsingh@gmail.com', '9876543564');
Query OK, 5 rows affected (0.01 sec)
Records: 5  Duplicates: 0  Warnings: 0

mysql> select * from student;
+-----------+-----------+----------+---------------------+--------+--------------------------+------------+
| StudentID | FirstName | LastName | DateOfBirth         | Gender | Email                    | Phone      |
+-----------+-----------+----------+---------------------+--------+--------------------------+------------+
| S01       | Sneha     | Sharma   | 2002-05-14 00:00:00 | Female | sneharsharma@gmail.com   | 9876543210 |
| S02       | Alisha    | Shaikh   | 2003-08-22 00:00:00 | Female | alishashk2003@gmail.com  | 7656543223 |
| S03       | Rohan     | Verma    | 2001-11-10 00:00:00 | Male   | rohanverma2001@gmail.com | 8876512212 |
| S04       | Priya     | Nair     | 2002-03-18 00:00:00 | Female | priyanair123@gmail.com   | 884754323  |
| S05       | Arjun     | Singh    | 2003-07-29 00:00:00 | Male   | arjunsingh@gmail.com     | 9876543564 |
+-----------+-----------+----------+---------------------+--------+--------------------------+------------+
5 rows in set (0.00 sec)

mysql>











