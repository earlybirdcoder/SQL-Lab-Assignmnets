//Consider a simple database  Demo with one tables: Employee Employee Table:

 ● Columns:emp_id (Primary Key), first_name, last_name, age, email 

mysql> create database Demo;
Query OK, 1 row affected (0.01 sec)

mysql> use Demo;
Database changed

mysql> create table Employee(emp_id varchar(10) not null primary key, first_name varchar(50) not null, last_name varchar(50) not null, age int not null, email varchar(80) not null);
Query OK, 0 rows affected (0.03 sec)

mysql> desc employee;
+------------+-------------+------+-----+---------+-------+
| Field      | Type        | Null | Key | Default | Extra |
+------------+-------------+------+-----+---------+-------+
| emp_id     | varchar(10) | NO   | PRI | NULL    |       |
| first_name | varchar(50) | NO   |     | NULL    |       |
| last_name  | varchar(50) | NO   |     | NULL    |       |
| age        | int         | NO   |     | NULL    |       |
| email      | varchar(80) | NO   |     | NULL    |       |
+------------+-------------+------+-----+---------+-------+
5 rows in set (0.00 sec)

//Task 1: Insert Data Write an SQL INSERT statement to insert data into the Employee table. 

mysql> insert into employee values('E1','Mustafa','Pinjari',32,'mustafapinjari@gmail.com');
Query OK, 1 row affected (0.01 sec)

mysql> insert into employee values('E2','Swapnil','Kadam',31,'swapnikadam@gmail.com');
Query OK, 1 row affected (0.00 sec)

mysql> insert into employee values('E3','Samiya','Shaikh',20,'samiyashaikh@gmail.com');
Query OK, 1 row affected (0.00 sec)

mysql> insert into employee values('E4','Priya','Sharma',25,'priyasharma2005@gmail.com');
Query OK, 1 row affected (0.00 sec)

mysql> insert into employee values('E5','Austin','thomas',23,'austinthomas@gmail.com');
Query OK, 1 row affected (0.00 sec)

//Task 2: Retrieving Data Write an SQL SELECT statement to retrieve the first_name and last_name of all employees from the Employee table. 

mysql> select first_name,last_name from employee;
+------------+-----------+
| first_name | last_name |
+------------+-----------+
| Mustafa    | Pinjari   |
| Swapnil    | Kadam     |
| Samiya     | Shaikh    |
| Priya      | Sharma    |
| Austin     | thomas    |
+------------+-----------+
5 rows in set (0.00 sec)

//Task 3: Filtering Data Write an SQL SELECT statement to retrieve the first_name, last_name, and age of employees who are older than 30 years. 

mysql> select first_name,last_name,age from employee where age>30;
+------------+-----------+-----+
| first_name | last_name | age |
+------------+-----------+-----+
| Mustafa    | Pinjari   |  32 |
| Swapnil    | Kadam     |  31 |
+------------+-----------+-----+
2 rows in set (0.00 sec)

//Task 4: Updating Data Write an SQL UPDATE statement to increase the age of employees by 1 year for all employees older than 2

mysql> UPDATE Employee SET age = age + 1 WHERE age > 2;
Query OK, 5 rows affected (0.00 sec)
Rows matched: 5  Changed: 5  Warnings: 0

mysql> select * from employee;
+--------+------------+-----------+-----+---------------------------+
| emp_id | first_name | last_name | age | email                     |
+--------+------------+-----------+-----+---------------------------+
| E1     | Mustafa    | Pinjari   |  34 | mustafapinjari@gmail.com  |
| E2     | Swapnil    | Kadam     |  33 | swapnikadam@gmail.com     |
| E3     | Samiya     | Shaikh    |  21 | samiyashaikh@gmail.com    |
| E4     | Priya      | Sharma    |  26 | priyasharma2005@gmail.com |
| E5     | Austin     | thomas    |  24 | austinthomas@gmail.com    |
+--------+------------+-----------+-----+---------------------------+
5 rows in set (0.00 sec)













