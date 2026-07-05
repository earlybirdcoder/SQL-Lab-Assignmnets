//Creation of Database

mysql> create database demoo;
Query OK, 1 row affected (0.01 sec)

mysql> use demoo;
Database changed

//Table creation 

mysql> create table student(stud_id varchar(10) not null primary key, FirstName varchar(50) not null, LastName varchar(50) not null, Age int not null, PhoneNo varchar(10) not null, Address varchar(90) not null);
Query OK, 0 rows affected (0.05 sec)

mysql> desc student;
+-----------+-------------+------+-----+---------+-------+
| Field     | Type        | Null | Key | Default | Extra |
+-----------+-------------+------+-----+---------+-------+
| stud_id   | varchar(10) | NO   | PRI | NULL    |       |
| FirstName | varchar(50) | NO   |     | NULL    |       |
| LastName  | varchar(50) | NO   |     | NULL    |       |
| Age       | int         | NO   |     | NULL    |       |
| PhoneNo   | varchar(10) | NO   |     | NULL    |       |
| Address   | varchar(90) | NO   |     | NULL    |       |
+-----------+-------------+------+-----+---------+-------+
6 rows in set (0.01 sec)

//Inserting 5 records

mysql> insert into student values('S1','Sabihaa','Pinjari',20,'8876554098','102, satyam chs');
Query OK, 1 row affected (0.01 sec)

mysql> insert into student values('S2','Priya','Sharma',20,'9874554098','301, lulas arcade');
Query OK, 1 row affected (0.00 sec)

mysql> insert into student values('S3','Minakshi','Yadav',20,'9864782657','402, shrinivas apartment');
Query OK, 1 row affected (0.00 sec)

mysql> insert into student values('S4','Mansi','Yadav',19,'9865832657','104, shivam CHS');
Query OK, 1 row affected (0.00 sec)

mysql> insert into student values('S5','Samira','Shaikh',19,'7696530932','204, aslaaf apartment');
Query OK, 1 row affected (0.00 sec)

mysql>select * from student;
+---------+-----------+----------+-----+------------+--------------------------+
| stud_id | FirstName | LastName | Age | PhoneNo    | Address                  |
+---------+-----------+----------+-----+------------+--------------------------+
| S1      | Sabihaa   | Pinjari  |  20 | 8876554098 | 102, satyam chs          |
| S2      | Priya     | Sharma   |  20 | 9874554098 | 301, lulas arcade        |
| S3      | Minakshi  | Yadav    |  20 | 9864782657 | 402, shrinivas apartment |
| S4      | Mansi     | Yadav    |  19 | 9865832657 | 104, shivam CHS          |
| S5      | Samira    | Shaikh   |  19 | 7696530932 | 204, aslaaf apartment    |
+---------+-----------+----------+-----+------------+--------------------------+
5 rows in set (0.00 sec)

//displaying last names  of the student in ascending order

mysql> select * from student order by LastName asc;
+---------+-----------+----------+-----+------------+--------------------------+
| stud_id | FirstName | LastName | Age | PhoneNo    | Address                  |
+---------+-----------+----------+-----+------------+--------------------------+
| S1      | Sabihaa   | Pinjari  |  20 | 8876554098 | 102, satyam chs          |
| S5      | Samira    | Shaikh   |  19 | 7696530932 | 204, aslaaf apartment    |
| S2      | Priya     | Sharma   |  20 | 9874554098 | 301, lulas arcade        |
| S3      | Minakshi  | Yadav    |  20 | 9864782657 | 402, shrinivas apartment |
| S4      | Mansi     | Yadav    |  19 | 9865832657 | 104, shivam CHS          |
+---------+-----------+----------+-----+------------+--------------------------+
5 rows in set (0.00 sec)
