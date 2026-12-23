use TMS_PracticeDB
--Part a--
SELECT *
FROM Course
WHERE Fee > (
    SELECT AVG(Fee)
    FROM Course
);

select * FROM Learner
WHERE Age = (
    SELECT MAX(Age)
    FROM Learner
);


SELECT *
FROM Assessment_Score
WHERE Score > (
    SELECT AVG(Score)
    FROM Assessment_Score
);

--Part B--

SELECT *
FROM Learner
WHERE Learner_ID IN (
    SELECT Learner_ID
    FROM Enrollment
);


SELECT *
FROM Course
WHERE Course_ID IN (
    SELECT B.Course_ID
    FROM Batch B
    INNER JOIN Enrollment E
        ON B.Batch_ID = E.Batch_ID
);

SELECT *
FROM Learner L
WHERE NOT EXISTS (
    SELECT 1
    FROM Enrollment E
    WHERE E.Learner_ID = L.Learner_ID
);

--Part c--

SELECT *
FROM Learner L
WHERE EXISTS (
    SELECT 1
    FROM Enrollment E
    WHERE E.Learner_ID = L.Learner_ID
);

SELECT *
FROM Course C
WHERE NOT EXISTS (
    SELECT 1
    FROM Batch B
    INNER JOIN Enrollment E
        ON B.Batch_ID = E.Batch_ID
    WHERE B.Course_ID = C.Course_ID
);

--Part D--

SELECT *
FROM Course
WHERE Fee > ANY (
    SELECT Fee
    FROM Course
);


SELECT *
FROM Course C
WHERE Fee > ALL (
    SELECT Fee
    FROM Course
    WHERE Course_ID <> C.Course_ID
);

--Part e--

SELECT *
FROM Learner
WHERE Learner_ID IN (
    SELECT E.Learner_ID
    FROM Enrollment E
    INNER JOIN Batch B
        ON E.Batch_ID = B.Batch_ID
    WHERE B.Course_ID = (
        SELECT TOP 1 Course_ID
        FROM Course
        ORDER BY Fee DESC
    )
);

SELECT
    C.Course_Name,
    A.Score
FROM Course C
INNER JOIN Batch B
    ON C.Course_ID = B.Course_ID
INNER JOIN Enrollment E
    ON B.Batch_ID = E.Batch_ID
INNER JOIN Assessment_Score A
    ON E.Enrollment_ID = A.Enrollment_ID
WHERE A.Score = (
    SELECT MAX(A2.Score)
    FROM Assessment_Score A2
    INNER JOIN Enrollment E2
        ON A2.Enrollment_ID = E2.Enrollment_ID
    INNER JOIN Batch B2
        ON E2.Batch_ID = B2.Batch_ID
    WHERE B2.Course_ID = C.Course_ID
);


WITH LearnerAttendance AS (
    SELECT
        L.Learner_ID,
        L.Learner_Name,
        COUNT(A.Attendance_ID) AS Attendance_Count
    FROM Learner L
    LEFT JOIN Enrollment E
        ON L.Learner_ID = E.Learner_ID
    LEFT JOIN Attendance A
        ON E.Enrollment_ID = A.Enrollment_ID
    GROUP BY
        L.Learner_ID,
        L.Learner_Name
)
SELECT *
FROM LearnerAttendance
WHERE Attendance_Count > (
    SELECT AVG(CAST(Attendance_Count AS DECIMAL(10,2)))
    FROM LearnerAttendance
);

SELECT
    C.Course_Name,
    ISNULL(D.Total_Enrollments, 0) AS Total_Enrollments
FROM Course C
LEFT JOIN (
    SELECT
        B.Course_ID,
        COUNT(E.Enrollment_ID) AS Total_Enrollments
    FROM Batch B
    INNER JOIN Enrollment E
        ON B.Batch_ID = E.Batch_ID
    GROUP BY B.Course_ID
) AS D
    ON C.Course_ID = D.Course_ID;


    WITH TrainerBatchCounts AS (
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
FROM TrainerBatchCounts
WHERE Total_Batches > (
    SELECT AVG(CAST(Total_Batches AS DECIMAL(10,2)))
    FROM TrainerBatchCounts
);

SELECT *
FROM Learner
WHERE Learner_ID IN (
    SELECT E.Learner_ID
    FROM Enrollment E
    INNER JOIN Batch B ON E.Batch_ID = B.Batch_ID
    INNER JOIN Course C ON B.Course_ID = C.Course_ID
    WHERE C.Course_Name IN ('Python', 'Java')
);


SELECT *
FROM Course C
WHERE NOT EXISTS (
    SELECT 1
    FROM Batch B
    INNER JOIN Enrollment E ON B.Batch_ID = E.Batch_ID
    WHERE B.Course_ID = C.Course_ID
);

WITH TrainerBatchCount AS (
    SELECT
        T.Trainer_ID,
        T.Trainer_Name,
        COUNT(B.Batch_ID) AS Total_Batches
    FROM Trainer T
    LEFT JOIN Batch B
        ON T.Trainer_ID = B.Trainer_ID
    GROUP BY T.Trainer_ID, T.Trainer_Name
)
SELECT *
FROM TrainerBatchCount
WHERE Total_Batches > (
    SELECT AVG(CAST(Total_Batches AS DECIMAL(10,2)))
    FROM TrainerBatchCount
);