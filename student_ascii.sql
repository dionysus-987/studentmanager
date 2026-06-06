-- ASCII-only fallback if Chinese import fails (same structure, English sample data)
SET NAMES utf8mb4;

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
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE utf8mb4_unicode_ci;

INSERT INTO student (id, name, sex, age, grade, score) VALUES
(1, 'Zhang San', 'M', 22, 'CS09-3', 80.00),
(2, 'Li Si', 'F', 23, 'CS09-1', 90.00);
