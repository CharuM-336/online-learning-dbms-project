CREATE DATABASE online_learning_db;
USE online_learning_db;

CREATE TABLE User (
    user_id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    role VARCHAR(20)
);

CREATE TABLE Course (
    course_id INT PRIMARY KEY,
    title VARCHAR(100),
    instructor_id INT,
    FOREIGN KEY (instructor_id) REFERENCES User(user_id)
);

CREATE TABLE Module (
    module_id INT PRIMARY KEY,
    course_id INT,
    title VARCHAR(100),
    FOREIGN KEY (course_id) REFERENCES Course(course_id)
);

CREATE TABLE Content (
    content_id INT PRIMARY KEY,
    module_id INT,
    title VARCHAR(100),
    FOREIGN KEY (module_id) REFERENCES Module(module_id)
);

CREATE TABLE Content_Version (
    version_id INT PRIMARY KEY,
    content_id INT,
    version_number INT,
    data TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (content_id) REFERENCES Content(content_id)
);

CREATE TABLE Enrollment (
    enrollment_id INT PRIMARY KEY,
    user_id INT,
    course_id INT,
    FOREIGN KEY (user_id) REFERENCES User(user_id),
    FOREIGN KEY (course_id) REFERENCES Course(course_id)
);

CREATE TABLE Access_Control (
    access_id INT PRIMARY KEY,
    role VARCHAR(20),
    permission VARCHAR(50)
);