CREATE DATABASE empdb;
USE empdb;

CREATE TABLE emp (
    empid VARCHAR(10) PRIMARY KEY,
    ename VARCHAR(50),
    age INT,
    desg VARCHAR(50),
    salary DECIMAL(10,2)
);

--Sample employee records

INSERT INTO emp VALUES
('1', 'aaa', 25, 'Twilight', 221234.00),
('2', 'bbb', 30, 'Marinette', 334567.00),
('3', 'ccc', 28, 'Sky', 440000.00),
('4', 'ddd', 35, 'Charlotte', 55123.00);

SELECT * FROM emp;
