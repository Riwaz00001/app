CREATE DATABASE MANAGEMENT_SYSTEM;
USE MANAGEMENT_SYSTEM;
CREATE TABLE USER(
user_id INT AUTO_INCREMENT PRIMARY KEY,
username VARCHAR(255) NOT NULL,
password VARCHAR(255) NOT NULL,
email VARCHAR(255) NOT NULL,
role VARCHAR(255) NOT NULL DEFAULT 'Student'
);
CREATE TABLE STUDENT(
student_pk INT AUTO_INCREMENT PRIMARY KEY,
student_id INT,
department VARCHAR(255),
user_id INT,
FOREIGN KEY (user_id) REFERENCES User(user_id)
);
CREATE TABLE CATEGORY(
Category_id INT PRIMARY KEY,
Category_name VARCHAR(255)
);
CREATE TABLE COMPLAINT(
complaint_id INT AUTO_INCREMENT PRIMARY KEY,
title VARCHAR(255) NOT NULL,
description VARCHAR(255) NOT NULL,
status VARCHAR(255) DEFAULT 'Pending',
date_submitted DATE NOT NULL,
Category_id INT,
student_pk INT,
FOREIGN KEY(Category_id) REFERENCES CATEGORY(Category_id),
FOREIGN KEY(student_pk) REFERENCES STUDENT(student_pk)
);
#DROP TABLE USER;
#DROP TABLE STUDENT;
#INSERT INTO USER(username,password,email,role) VALUES ('krishna','krishna123','krishna@gmail.com','admin');
#INSERT INTO USER(username,password,email,role) VALUES ('season','season123','season@gmail.com','admin');
#INSERT INTO USER(username,password,email,role) VALUES ('ram','ram123','ram@gmail.com','admin');
#INSERT INTO CATEGORY(Category_id,Category_name) VALUES (1,'Hostel'),(2,'Technical'),(3,'Facility');
SELECT * FROM USER;
SELECT * FROM STUDENT;
SELECT * FROM CATEGORY;
SELECT * FROM COMPLAINT;
#to fetch complaints based on category
SELECT title,description,status,date_submitted
FROM COMPLAINT c
JOIN CATEGORY ca
ON c.Category_id=ca.Category_id
WHERE c.Category_id=3;

#to fetch all complaints of all categories
SELECT title,description,status,date_submitted
FROM COMPLAINT c
JOIN CATEGORY ca
ON c.Category_id=ca.Category_id;

SELECT COUNT(*) FROM COMPLAINT;