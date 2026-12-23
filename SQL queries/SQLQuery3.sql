USE TMS_PracticeDB;
GO

CREATE TABLE Course
(
    Course_ID INT PRIMARY KEY,
    Course_Name VARCHAR(50) NOT NULL,
    Duration_Days INT,
    Fee DECIMAL(10,2)
);

SELECT * FROM Course;

CREATE TABLE Trainer
(
    Trainer_ID INT PRIMARY KEY,
    Trainer_Name VARCHAR(50) NOT NULL,
    Email VARCHAR(100) UNIQUE,
    Experience INT
);
SELECT * FROM Trainer;
CREATE TABLE Batch
(
    Batch_ID INT PRIMARY KEY,
    Batch_Name VARCHAR(50) NOT NULL,
    Course_ID INT,
    Trainer_ID INT,
    Start_Date DATE,

    FOREIGN KEY (Course_ID)
        REFERENCES Course(Course_ID),

    FOREIGN KEY (Trainer_ID)
        REFERENCES Trainer(Trainer_ID)
);
SELECT * FROM Batch;
CREATE TABLE Enrollment
(
    Enrollment_ID INT PRIMARY KEY,
    Learner_ID INT,
    Batch_ID INT,
    Enrollment_Date DATE,

    FOREIGN KEY (Learner_ID)
        REFERENCES Learner(Learner_ID),

    FOREIGN KEY (Batch_ID)
        REFERENCES Batch(Batch_ID)
);
SELECT * FROM Enrollment;
CREATE TABLE Attendance
(
    Attendance_ID INT PRIMARY KEY,
    Enrollment_ID INT,
    Attendance_Date DATE,
    Status VARCHAR(10),

    FOREIGN KEY (Enrollment_ID)
        REFERENCES Enrollment(Enrollment_ID),

    CHECK (Status IN ('Present', 'Absent'))
);
select * from Attendance;


USE TMS_PracticeDB;
GO

-- 1. Insert Course records
INSERT INTO Course (Course_ID, Course_Name, Duration_Days, Fee)
VALUES
(1, 'Python', 30, 5000),
(2, 'SQL', 20, 3000),
(3, 'Data Science', 45, 7000),
(4, 'Java', 35, 6000);


-- 2. Insert Trainer records
INSERT INTO Trainer (Trainer_ID, Trainer_Name, Email, Experience)
VALUES
(201, 'Ramesh', 'ramesh@gmail.com', 5),
(202, 'Priya', 'priya@gmail.com', 3),
(203, 'Karthik', 'karthik@gmail.com', 7);


-- 3. Insert Batch records
INSERT INTO Batch
(Batch_ID, Batch_Name, Course_ID, Trainer_ID, Start_Date)
VALUES
(301, 'Python Morning', 1, 201, '2026-12-01'),
(302, 'SQL Evening', 2, 202, '2026-12-05'),
(303, 'Data Science Weekend', 3, 203, '2026-12-10'),
(304, 'Python Evening', 1, 201, '2026-12-15');


-- 4. Insert Enrollment records
INSERT INTO Enrollment
(Enrollment_ID, Learner_ID, Batch_ID, Enrollment_Date)
VALUES
(501, 101, 301, '2026-12-01'),
(502, 102, 301, '2026-12-01'),
(503, 103, 302, '2026-12-05'),
(504, 104, 303, '2026-12-10');


-- 5. Insert Attendance records
INSERT INTO Attendance
(Attendance_ID, Enrollment_ID, Attendance_Date, Status)
VALUES
(601, 501, '2026-12-16', 'Present'),
(602, 501, '2026-12-17', 'Absent'),
(603, 502, '2026-12-16', 'Present'),
(604, 503, '2026-12-16', 'Absent'),
(605, 504, '2026-12-16', 'Present'),
(606, 504, '2026-12-17', 'Present');


-- 6. Verify all tables
SELECT * FROM Learner;
SELECT * FROM Course;
SELECT * FROM Trainer;
SELECT * FROM Batch;
SELECT * FROM Enrollment;
SELECT * FROM Attendance;

SELECT
    L.Learner_Name,
    B.Batch_Name
FROM Learner L
INNER JOIN Enrollment E
    ON L.Learner_ID = E.Learner_ID
INNER JOIN Batch B
    ON E.Batch_ID = B.Batch_ID;

    SELECT
    B.Batch_Name,
    C.Course_Name,
    T.Trainer_Name
FROM Batch B
INNER JOIN Course C
    ON B.Course_ID = C.Course_ID
INNER JOIN Trainer T
    ON B.Trainer_ID = T.Trainer_ID;

    SELECT
    L.Learner_Name,
    E.Enrollment_ID,
    E.Batch_ID
FROM Learner L
LEFT JOIN Enrollment E
    ON L.Learner_ID = E.Learner_ID;

    SELECT
    C.Course_Name,
    B.Batch_Name
FROM Course C
LEFT JOIN Batch B
    ON C.Course_ID = B.Course_ID;

    SELECT
    B.Batch_Name,
    L.Learner_Name
FROM Batch B
LEFT JOIN Enrollment E
    ON B.Batch_ID = E.Batch_ID
LEFT JOIN Learner L
    ON E.Learner_ID = L.Learner_ID;

    SELECT
    B.Batch_Name,
    COUNT(E.Learner_ID) AS Total_Learners
FROM Batch B
LEFT JOIN Enrollment E
    ON B.Batch_ID = E.Batch_ID
GROUP BY B.Batch_ID, B.Batch_Name;

SELECT
    L.Learner_Name,
    B.Batch_Name,
    A.Attendance_Date,
    A.Status
FROM Learner L
INNER JOIN Enrollment E
    ON L.Learner_ID = E.Learner_ID
INNER JOIN Batch B
    ON E.Batch_ID = B.Batch_ID
INNER JOIN Attendance A
    ON E.Enrollment_ID = A.Enrollment_ID
WHERE A.Status = 'Absent';

SELECT
    C.Course_Name,
    B.Batch_Name,
    COUNT(DISTINCT E.Learner_ID) AS Total_Learners,
    SUM(CASE
        WHEN A.Status = 'Present' THEN 1
        ELSE 0
    END) AS Total_Present,
    SUM(CASE
        WHEN A.Status = 'Absent' THEN 1
        ELSE 0
    END) AS Total_Absent
FROM Course C
INNER JOIN Batch B
    ON C.Course_ID = B.Course_ID
LEFT JOIN Enrollment E
    ON B.Batch_ID = E.Batch_ID
LEFT JOIN Attendance A
    ON E.Enrollment_ID = A.Enrollment_ID
GROUP BY C.Course_ID, C.Course_Name, B.Batch_ID, B.Batch_Name;

USE TMS_PracticeDB;
GO

SELECT
    YEAR(Attendance_Date) AS Attendance_Year,
    MONTH(Attendance_Date) AS Attendance_Month,
    COUNT(*) AS Total_Sessions,

    SUM(CASE
        WHEN Status = 'Present' THEN 1
        ELSE 0
    END) AS Present_Sessions,

    CAST(
        100.0 * SUM(CASE
            WHEN Status = 'Present' THEN 1
            ELSE 0
        END) / NULLIF(COUNT(*), 0)
        AS DECIMAL(5,2)
    ) AS Attendance_Percentage

FROM Attendance

GROUP BY
    YEAR(Attendance_Date),
    MONTH(Attendance_Date)

ORDER BY
    Attendance_Year,
    Attendance_Month;

    WITH TrainerLoad AS
(
    SELECT
        T.Trainer_ID,
        T.Trainer_Name,
        COUNT(B.Batch_ID) AS Total_Batches

    FROM Trainer T

    LEFT JOIN Batch B
        ON T.Trainer_ID = B.Trainer_ID

    GROUP BY
        T.Trainer_ID,
        T.Trainer_Name
)

SELECT *
FROM TrainerLoad

WHERE Total_Batches >
(
    SELECT AVG(CAST(Total_Batches AS DECIMAL(10,2)))
    FROM TrainerLoad
);


