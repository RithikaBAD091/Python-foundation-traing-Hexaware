
-- PART A: EQUI JOIN

-- 1. Display learner name, learner ID, enrollment ID and enrollment date
SELECT Learner.Learner_Name, Learner.Learner_ID, Enrollment.Enrollment_ID, Enrollment.Enrollment_Date FROM Learner INNER JOIN Enrollment ON Learner.Learner_ID = Enrollment.Learner_ID;

-- 2. Display course name, course fee and enrollment ID
SELECT Course.Course_Name, Course.Fee, Enrollment.Enrollment_ID FROM Course INNER JOIN Batch ON Course.Course_ID = Batch.Course_ID INNER JOIN Enrollment ON Batch.Batch_ID = Enrollment.Batch_ID;

-- 3. Display batch name along with the assigned trainer name
SELECT Batch.Batch_Name, Trainer.Trainer_Name FROM Batch INNER JOIN Trainer ON Batch.Trainer_ID = Trainer.Trainer_ID;

-- 4. Display learner name, course name and trainer name using multiple table joins
SELECT Learner.Learner_Name, Course.Course_Name, Trainer.Trainer_Name FROM Learner INNER JOIN Enrollment ON Learner.Learner_ID = Enrollment.Learner_ID INNER JOIN Batch ON Enrollment.Batch_ID = Batch.Batch_ID INNER JOIN Course ON Batch.Course_ID = Course.Course_ID INNER JOIN Trainer ON Batch.Trainer_ID = Trainer.Trainer_ID;


-- PART B: SELF JOIN

-- 5. Find pairs of batches running under the same course
SELECT B1.Batch_Name AS First_Batch, B2.Batch_Name AS Second_Batch FROM Batch B1 INNER JOIN Batch B2 ON B1.Course_ID = B2.Course_ID WHERE B1.Batch_ID < B2.Batch_ID;

-- 6. Find pairs of batches assigned to the same trainer
SELECT B1.Batch_Name AS First_Batch, B2.Batch_Name AS Second_Batch FROM Batch B1 INNER JOIN Batch B2 ON B1.Trainer_ID = B2.Trainer_ID WHERE B1.Batch_ID < B2.Batch_ID;

-- PART C: SINGLE-ROW AND MULTI-ROW SUBQUERIES

-- 7. Find courses whose fees are greater than the average course fee
SELECT * FROM Course WHERE Fee > (SELECT AVG(Fee) FROM Course);

-- 8. Find learners whose age is greater than the average age of all learners
SELECT * FROM Learner WHERE Age > (SELECT AVG(Age) FROM Learner);

-- 9. Find learners who have enrolled in at least one course using IN
SELECT * FROM Learner WHERE Learner_ID IN (SELECT Learner_ID FROM Enrollment);

-- 10. Find courses that have no enrollment records using NOT EXISTS
SELECT * FROM Course WHERE NOT EXISTS (SELECT 1 FROM Batch INNER JOIN Enrollment ON Batch.Batch_ID = Enrollment.Batch_ID WHERE Batch.Course_ID = Course.Course_ID);


-- PART D: ANY AND ALL

-- 11. Find courses whose fees are greater than the fee of at least one other course using ANY
SELECT * FROM Course WHERE Fee > ANY (SELECT Fee FROM Course WHERE Course_ID <> Course.Course_ID);

-- 12. Find the most expensive course using ALL
SELECT * FROM Course WHERE Fee >= ALL (SELECT Fee FROM Course);


-- PART E: NESTED AND CORRELATED SUBQUERIES

-- 13. Find learners enrolled in the highest-fee course
SELECT * FROM Learner WHERE Learner_ID IN (SELECT Enrollment.Learner_ID FROM Enrollment INNER JOIN Batch ON Enrollment.Batch_ID = Batch.Batch_ID WHERE Batch.Course_ID IN (SELECT Course_ID FROM Course WHERE Fee = (SELECT MAX(Fee) FROM Course)));

-- 14. Find learners whose assessment scores are greater than the overall average assessment score
SELECT DISTINCT Learner.Learner_ID, Learner.Learner_Name FROM Learner INNER JOIN Enrollment ON Learner.Learner_ID = Enrollment.Learner_ID INNER JOIN Assessment_Score ON Enrollment.Enrollment_ID = Assessment_Score.Enrollment_ID WHERE Assessment_Score.Score > (SELECT AVG(Score) FROM Assessment_Score);

-- 15. Find trainers handling more batches than the average number of batches per trainer
SELECT Trainer.Trainer_ID, Trainer.Trainer_Name FROM Trainer WHERE (SELECT COUNT(*) FROM Batch WHERE Batch.Trainer_ID = Trainer.Trainer_ID) > (SELECT AVG(CAST(BatchCount AS DECIMAL(10,2))) FROM (SELECT COUNT(Batch.Batch_ID) AS BatchCount FROM Trainer LEFT JOIN Batch ON Trainer.Trainer_ID = Batch.Trainer_ID GROUP BY Trainer.Trainer_ID) AS TrainerCounts);


-- BONUS CHALLENGE

-- 16. Find learners who have never attended any class
SELECT * FROM Learner WHERE NOT EXISTS (SELECT 1 FROM Enrollment INNER JOIN Attendance ON Enrollment.Enrollment_ID = Attendance.Enrollment_ID WHERE Enrollment.Learner_ID = Learner.Learner_ID);
