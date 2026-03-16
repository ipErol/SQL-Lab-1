CREATE DATABASE Stud;
USE Stud;


CREATE TABLE STUDENTS (
    StudentID INT IDENTITY(1,1) PRIMARY KEY,
    FirstName NVARCHAR(50),
    LastName NVARCHAR(50),
    MiddleName NVARCHAR(50),
    BirthDate DATE,
    GroupID INT,
    FOREIGN KEY (GroupID) REFERENCES GROUPS(GroupID)
);

CREATE TABLE GROUPS (
    GroupID INT IDENTITY(1,1) PRIMARY KEY,
    GroupName NVARCHAR(50),
    Course INT
);

CREATE TABLE [PLAN] (
    GroupID INT,
    SubjectID INT,
    PRIMARY KEY (GroupID, SubjectID),
    FOREIGN KEY (GroupID) REFERENCES GROUPS(GroupID),
    FOREIGN KEY (SubjectID) REFERENCES SUBJECTS(SubjectID)
);

CREATE TABLE SUBJECTS (
    SubjectID INT IDENTITY(1,1) PRIMARY KEY,
    SubjectName NVARCHAR(100),
    Hours INT
);

INSERT INTO GROUPS VALUES 
( 'ПО135', 1),
( 'ПО235', 2),
( 'ПО335', 3);

INSERT INTO SUBJECTS VALUES 
( 'Физика', 200),
( 'Математика', 120),
( 'Основы алгоритмизации', 70),
( 'Проектирование баз данных', 130),
( 'Средства визуального программирования', 90),
( 'Объектно-ориентированное программирование', 70);

INSERT INTO STUDENTS VALUES 
( 'П', 'Федоренко', 'Р.', '1997-12-25', 1),
( 'О', 'Зингель', NULL, '1985-12-25', 1),
( 'Н', 'Савицкая', NULL, '1987-09-22', 2),
( 'М', 'Ковальчук', 'Е.', '1992-06-17', 2),
( 'Т', 'Ковриго', 'Р.', '1992-05-13', 3),
( 'Н', 'Шарапо', NULL, '1992-08-14', 3);

INSERT INTO [PLAN] VALUES 
(1, 1), (1, 2),
(2, 3), (2, 4),
(3, 5), (3, 6);


UPDATE GROUPS
SET GroupName = 'ПО134'
WHERE GroupName = 'ПО135';

DELETE FROM GROUPS
WHERE GroupName = 'ПО135';

UPDATE SUBJECTS
SET Hours += 30
WHERE SubjectName IN ('Средства визуального программирования', 'Объектно-ориентированное программирование');

ALTER TABLE SUBJECTS
ADD AssessmentType NVARCHAR(8);

UPDATE SUBJECTS
SET AssessmentType = 'Зачёт'
WHERE SubjectName = 'Основы алгоритмизации';

UPDATE SUBJECTS
SET AssessmentType = 'Экзамен'
WHERE SubjectName != 'Основы алгоритмизации';

ALTER TABLE STUDENTS
DROP COLUMN MiddleName;

SELECT * FROM STUDENTS;
SELECT * FROM GROUPS;
SELECT * FROM [PLAN];
SELECT * FROM SUBJECTS;
