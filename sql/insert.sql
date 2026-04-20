USE online_learning_db;

INSERT INTO User VALUES
(1,'Aman','aman@gmail.com','student'),
(2,'Riya','riya@gmail.com','student'),
(3,'Dr. Sharma','sharma@gmail.com','instructor'),
(4,'Admin','admin@gmail.com','admin');

INSERT INTO Course VALUES
(101,'DBMS Basics',3),
(102,'Operating Systems',3);

INSERT INTO Module VALUES
(201,101,'Introduction'),
(202,101,'Normalization');

INSERT INTO Content VALUES
(301,201,'DBMS Overview'),
(302,202,'Normal Forms');

INSERT INTO Content_Version VALUES
(1,301,1,'Intro v1',CURRENT_TIMESTAMP),
(2,301,2,'Intro updated',CURRENT_TIMESTAMP);

INSERT INTO Enrollment VALUES
(1,1,101),
(2,2,101);

INSERT INTO Access_Control VALUES
(1,'student','view'),
(2,'instructor','edit'),
(3,'admin','full_access');