CREATE DATABASE IF NOT EXISTS teacher_dept_db;
USE teacher_dept_db;

CREATE TABLE dept (
    id INT PRIMARY KEY,
    dept_name VARCHAR(50) NOT NULL
);

CREATE TABLE teacher (
    id INT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    dept_id INT,
    CONSTRAINT fk_teacher_dept
        FOREIGN KEY (dept_id) REFERENCES dept(id)
);
