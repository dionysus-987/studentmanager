-- 学生信息管理数据库脚本 (UTF-8)
-- 导入方式见 README 或实验说明，勿用 PowerShell 管道: Get-Content | mysql

SET NAMES utf8mb4;
SET CHARACTER_SET_CLIENT = utf8mb4;
SET CHARACTER_SET_CONNECTION = utf8mb4;
SET CHARACTER_SET_RESULTS = utf8mb4;

DROP DATABASE IF EXISTS students;
CREATE DATABASE students DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE students;

CREATE TABLE student (
    id INT(11) NOT NULL AUTO_INCREMENT,
    name VARCHAR(20) DEFAULT NULL,
    sex VARCHAR(4) DEFAULT NULL,
    age INT(11) DEFAULT NULL,
    grade VARCHAR(20) DEFAULT NULL,
    score DECIMAL(10,2) DEFAULT NULL,
    PRIMARY KEY (id)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO student (id, name, sex, age, grade, score) VALUES
(1, '张三', '男', 22, '09计算机3班', 80.00),
(2, '李四', '女', 23, '09计算机1班', 90.00);
