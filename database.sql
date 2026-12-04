-- CSC584 Individual Assignment 2: Student Profile Management System
-- Database: StudentProfilesDB (Apache Derby / Java DB)
-- Connection URL: jdbc:derby://localhost:1527/StudentProfilesDB
-- Username: app | Password: app

CREATE TABLE Profile (
    studentID VARCHAR(20) PRIMARY KEY,
    studentname VARCHAR(100),
    programme VARCHAR(100),
    email VARCHAR(100),
    hobbies VARCHAR(255),
    introduction VARCHAR(500)
);
