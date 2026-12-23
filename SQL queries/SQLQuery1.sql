USE TMS_Data;

-- Insert Enrollment data
INSERT INTO Enrollment
(Enrollment_ID, Learner_ID, Course_ID, Batch_ID, Enrollment_Date)
VALUES
(501, 101, 201, 401, '2026-12-01'),
(502, 102, 202, 402, '2026-12-02'),
(503, 103, 203, 403, '2026-12-03'),
(504, 104, 204, 404, '2026-12-04'),
(505, 105, 205, 405, '2026-12-05');

-- Insert Attendance data
INSERT INTO Attendance
(Attendance_ID, Enrollment_ID, Attendance_Date)
VALUES
(601, 501, '2026-12-07'),
(602, 502, '2026-12-07'),
(603, 503, '2026-12-07'),
(604, 501, '2026-12-08'),
(605, 502, '2026-12-08');

-- Insert Assessment Score data
INSERT INTO Assessment_Score
(Score_ID, Enrollment_ID, Assessment_Name, Score)
VALUES
(701, 501, 'Python Test', 85.50),
(702, 502, 'Java Test', 90.00),
(703, 503, 'SQL Test', 78.50),
(704, 504, 'Data Science Test', 88.00),
(705, 505, 'Web Development Test', 92.00);