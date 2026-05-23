DROP TABLE IF EXISTS Exam_student;
DROP TABLE IF EXISTS Takes;
DROP TABLE IF EXISTS section;
DROP TABLE IF EXISTS Student;
DROP TABLE IF EXISTS Instructor;
DROP TABLE IF EXISTS Hostel_Admin;
DROP TABLE IF EXISTS Exam;
DROP TABLE IF EXISTS Time_slot;
DROP TABLE IF EXISTS Classroom;
DROP TABLE IF EXISTS Courses;
DROP TABLE IF EXISTS Hostel_Room;
DROP TABLE IF EXISTS Hostel;
DROP TABLE IF EXISTS Department;


CREATE TABLE Department (
    dept_name VARCHAR(20) PRIMARY KEY,
    building VARCHAR(15),
    budget DECIMAL(12, 2)
);

CREATE TABLE Hostel (
    hostel_id INT PRIMARY KEY,
    hostel_name VARCHAR(50),
    address VARCHAR(100),
    city VARCHAR(50),
    state VARCHAR(50),
    pincode INT,
    NumberOfSeats INT
);

CREATE TABLE Hostel_Room (
    hostel_id INT,
    room_number VARCHAR(10),
    room_type VARCHAR(20),
    floor_number INT,
    PRIMARY KEY (hostel_id, room_number),
    FOREIGN KEY (hostel_id) REFERENCES Hostel(hostel_id) ON DELETE CASCADE
);

CREATE TABLE Courses (
    CourseID VARCHAR(10) PRIMARY KEY,
    CourseName VARCHAR(50),
    Duration VARCHAR(20)
);

CREATE TABLE Classroom (
    room_no VARCHAR(8),
    building VARCHAR(15),
    capacity INT,
    PRIMARY KEY (room_no, building)
);

CREATE TABLE Time_slot (
    time_slot_id VARCHAR(5) PRIMARY KEY,
    day VARCHAR(10),
    start_time TIME,
    end_time TIME
);

CREATE TABLE Exam (
    Exam_code VARCHAR(10) PRIMARY KEY,
    date DATE,
    time TIME,
    room_no VARCHAR(8)
);


CREATE TABLE Instructor (
    ID INT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    dept_name VARCHAR(20),
    salary DECIMAL(10, 2),
    FOREIGN KEY (dept_name) REFERENCES Department(dept_name) ON DELETE SET NULL
);

CREATE TABLE Hostel_Admin (
    instructor_id INT PRIMARY KEY,
    hostel_id INT,
    FOREIGN KEY (instructor_id) REFERENCES Instructor(ID) ON DELETE CASCADE,
    FOREIGN KEY (hostel_id) REFERENCES Hostel(hostel_id) ON DELETE CASCADE
);

CREATE TABLE Student (
    student_ID INT PRIMARY KEY,
    HostelID INT NULL,
    room_number VARCHAR(10) NULL,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    phone_num VARCHAR(15),
    DOB DATE,
    Age INT,
    dept_name VARCHAR(20),FOREIGN KEY (HostelID, room_number) REFERENCES Hostel_Room(hostel_id, room_number) ON DELETE CASCADE,
	    FOREIGN KEY (dept_name) REFERENCES Department(dept_name) ON DELETE CASCADE
);				  



CREATE TABLE section (
    course_id VARCHAR(10),
    sec_id VARCHAR(8),
    semester VARCHAR(10),
    year INT,
    instructor_id INT NULL,
    time_slot_id VARCHAR(5),
    building VARCHAR(15),
    room_no VARCHAR(8),
    PRIMARY KEY (course_id, sec_id, semester, year),
    FOREIGN KEY (course_id) REFERENCES Courses(CourseID) ON DELETE CASCADE,
    FOREIGN KEY (instructor_id) REFERENCES Instructor(ID) ON DELETE SET NULL,
    FOREIGN KEY (time_slot_id) REFERENCES Time_slot(time_slot_id),
    FOREIGN KEY (room_no, building) REFERENCES Classroom(room_no, building)
);


CREATE TABLE Takes (
    student_ID INT,
    course_id VARCHAR(10),
    sec_id VARCHAR(8),
    semester VARCHAR(10),
    year INT,
    grade VARCHAR(2),
    PRIMARY KEY (student_ID, course_id, sec_id, semester, year),
    FOREIGN KEY (student_ID) REFERENCES Student(student_ID) ON DELETE CASCADE,
    FOREIGN KEY (course_id, sec_id, semester, year) REFERENCES section(course_id, sec_id, semester, year) ON DELETE CASCADE
);

CREATE TABLE Exam_student (
    Exam_code VARCHAR(10),
    Student_ID INT,
    PRIMARY KEY (Exam_code, Student_ID),
    FOREIGN KEY (Exam_code) REFERENCES Exam(Exam_code) ON DELETE CASCADE,
    FOREIGN KEY (Student_ID) REFERENCES Student(student_ID) ON DELETE CASCADE
);


INSERT INTO Department (dept_name, building, budget) VALUES
('Comp. Sci.', 'Taylor', 900000.00),
('Physics', 'Watson', 750000.00),
('Finance', 'Painter', 600000.00);


INSERT INTO Hostel (hostel_id, hostel_name, address, city, state, pincode, NumberOfSeats) VALUES
(101, 'Emerald Hall', '123 Main St', 'CityA', 'StateX', 10001, 300),
(102, 'Ruby Residence', '456 Oak Ave', 'CityA', 'StateX', 10001, 250);


INSERT INTO Hostel_Room (hostel_id, room_number, room_type, floor_number) VALUES
(101, '101A', 'Single', 1),
(101, '102B', 'Double', 1),
(102, '201', 'Single', 2),
(102, '202', 'Double', 2);


INSERT INTO Courses (CourseID, CourseName, Duration) VALUES
('CS101', 'Intro to Programming', '15 weeks'),
('CS305', 'Database Systems', '15 weeks'),
('PHY201', 'Classical Mechanics', '15 weeks');


INSERT INTO Classroom (room_no, building, capacity) VALUES
('305', 'Taylor', 40),
('A101', 'Watson', 60),
('B203', 'Painter', 30);


INSERT INTO Time_slot (time_slot_id, day, start_time, end_time) VALUES
('TS1', 'Mon', '09:00:00', '10:15:00'),
('TS2', 'Tue', '13:00:00', '14:30:00'),
('TS3', 'Wed', '10:30:00', '11:45:00');


INSERT INTO Exam (Exam_code, date, time, room_no) VALUES
('E_CS305', '2025-12-15', '14:00:00', 'A101'),
('E_PHY201', '2025-12-18', '09:00:00', '305');


INSERT INTO Instructor (ID, name, dept_name, salary) VALUES
(101, 'Alice Smith', 'Comp. Sci.', 85000.00),
(102, 'Bob Johnson', 'Physics', 78000.00),
(103, 'Charlie Brown', 'Finance', 92000.00);


INSERT INTO Hostel_Admin (instructor_id, hostel_id) VALUES
(101, 101), 
(102, 102); 


INSERT INTO Student (student_ID, HostelID, room_number, first_name, last_name, phone_num, DOB, Age, dept_name) VALUES
(1001, 101, '101A', 'David', 'Lee', '555-0001', '2005-01-20', 20, 'Comp. Sci.'),
(1002, 101, '102B', 'Eva', 'Green', '555-0002', '2004-11-05', 21, 'Comp. Sci.'),
(1003, 102, '201', 'Frank', 'Harris', '555-0003', '2003-08-10', 22, 'Physics');


INSERT INTO section (course_id, sec_id, semester, year, instructor_id, time_slot_id, building, room_no) VALUES
('CS305', '1', 'Fall', 2025, 101, 'TS1', 'Taylor', '305'),
('PHY201', '1', 'Fall', 2025, 102, 'TS2', 'Watson', 'A101');


INSERT INTO Takes (student_ID, course_id, sec_id, semester, year, grade) VALUES
(1001, 'CS305', '1', 'Fall', 2025, 'A'),
(1002, 'CS305', '1', 'Fall', 2025, 'B+'),
(1003, 'PHY201', '1', 'Fall', 2025, NULL);


INSERT INTO Exam_student (Exam_code, Student_ID) VALUES
('E_CS305', 1001),
('E_CS305', 1002),
('E_PHY201', 1003);

--TOP 5 STUDENTS WITH HIGHEST ENROLLMEANT
SELECT
    s.student_ID,
    s.first_name,
    s.last_name,
    COUNT(t.course_id) AS NumberOfEnrolledCourses
FROM
    Student AS s
JOIN
    Takes AS t ON s.student_ID = t.student_ID
GROUP BY
    s.student_ID, s.first_name, s.last_name
ORDER BY
    NumberOfEnrolledCourses DESC
LIMIT 5;

--NAME OF ALL COURSES ALNG WITH TOTAL STUDENTS AND TEACHERS RESP.

SELECT
    C.CourseID,
    C.CourseName,
    COUNT(DISTINCT T.student_ID) AS TotalStudentsEnrolled,
    COUNT(DISTINCT S.instructor_id) AS TotalFacultyAssigned
FROM
    Courses AS C
LEFT JOIN
    section AS S ON C.CourseID = S.course_id
LEFT JOIN
    Takes AS T ON S.course_id = T.course_id
              AND S.sec_id = T.sec_id
              AND S.semester = T.semester
              AND S.year = T.year
GROUP BY
    C.CourseID, C.CourseName
ORDER BY
    C.CourseID;

--HOSTEL FILLED MORE THAN 80% OF ITS CAPACITY

SELECT
    H.hostel_name,
    H.NumberOfSeats AS TotalCapacity,
    COUNT(S.student_ID) AS CurrentStudents,
    (COUNT(S.student_ID) * 100.0 / H.NumberOfSeats) AS OccupancyPercentage
FROM
    Hostel AS H
LEFT JOIN
    Student AS S ON H.hostel_id = S.HostelID
GROUP BY
    H.hostel_id, H.hostel_name, H.NumberOfSeats
HAVING
    (COUNT(S.student_ID) * 1.0 / H.NumberOfSeats) >= 0.8
ORDER BY
    OccupancyPercentage DESC;

--COURSE WITH 0 ENROLLMENT

SELECT
    C.CourseID,
    C.CourseName
FROM
    Courses AS C
LEFT JOIN
    section AS S ON C.CourseID = S.course_id
LEFT JOIN
    Takes AS T ON S.course_id = T.course_id
              AND S.sec_id = T.sec_id
              AND S.semester = T.semester
              AND S.year = T.year
GROUP BY
    C.CourseID, C.CourseName
HAVING
    COUNT(T.student_ID) = 0;

--BOTH AS HOSTEL ADMIN AND INSTRUCTOR

SELECT
    I.name AS NameInBothRoles
FROM
    Instructor AS I
JOIN
    Hostel_Admin AS HA ON I.ID = HA.instructor_id
ORDER BY
    I.name;

--FACULTY COMMON IN ETC AND CSE

SELECT DISTINCT
    I.name AS FacultyName
FROM
    Instructor AS I
WHERE
    I.dept_name IN ('Comp. Sci.', 'ETC')
    AND I.ID IN (SELECT instructor_id FROM section)
ORDER BY
    I.name;


INSERT INTO Department (dept_name, building, budget) VALUES
('Electrical', 'Watson', 800000.00),
('History', 'Painter', 450000.00);

Select * from Courses;




INSERT INTO Hostel (hostel_id, hostel_name, address, city, state, pincode, NumberOfSeats) VALUES
(103, 'Sapphire Tower', '789 Elm Rd', 'CityB', 'StateY', 20002, 400);


INSERT INTO Hostel_Room (hostel_id, room_number, room_type, floor_number) VALUES
(101, '103B', 'Double', 1),
(102, '203', 'Single', 2),
(103, '301C', 'Triple', 3),
(103, '302A', 'Single', 3);


INSERT INTO Courses (CourseID, CourseName, Duration) VALUES
('EE201', 'Circuit Analysis', '15 weeks'),
('HIS101', 'World History', '12 weeks');


INSERT INTO Classroom (room_no, building, capacity) VALUES
('C401', 'Taylor', 50);


INSERT INTO Time_slot (time_slot_id, day, start_time, end_time) VALUES
('TS4', 'Thu', '14:00:00', '15:15:00'),
('TS5', 'Fri', '11:00:00', '12:30:00');


INSERT INTO Exam (Exam_code, date, time, room_no) VALUES
('E_EE201', '2025-12-20', '11:00:00', 'C401');



INSERT INTO Instructor (ID, name, dept_name, salary) VALUES
(104, 'Diana Prince', 'Electrical', 88000.00),
(105, 'Edward Nigma', 'History', 70000.00);


INSERT INTO Hostel_Admin (instructor_id, hostel_id) VALUES
(105, 103); 


INSERT INTO Student (student_ID, HostelID, room_number, first_name, last_name, phone_num, DOB, Age, dept_name) VALUES
(1004, 101, '103B', 'Grace', 'Hopper', '555-0004', '2005-05-15', 20, 'Electrical'),
(1005, 102, '202', 'Henry', 'Ford', '555-0005', '2006-03-25', 19, 'Comp. Sci.'),
(1006, 103, '301C', 'Ivy', 'Stone', '555-0006', '2004-10-10', 21, 'History');


INSERT INTO section (course_id, sec_id, semester, year, instructor_id, time_slot_id, building, room_no) VALUES
('EE201', '1', 'Fall', 2025, 104, 'TS4', 'Taylor', 'C401'),
('HIS101', '1', 'Fall', 2025, 105, 'TS5', 'Painter', 'B203'),
('CS305', '2', 'Fall', 2025, 101, 'TS3', 'Taylor', '305');


INSERT INTO Takes (student_ID, course_id, sec_id, semester, year, grade) VALUES
(1004, 'EE201', '1', 'Fall', 2025, 'B'),
(1005, 'CS305', '1', 'Fall', 2025, 'A-'),
(1005, 'CS305', '2', 'Fall', 2025, 'A'), 
(1006, 'HIS101', '1', 'Fall', 2025, 'B+'),
(1001, 'EE201', '1', 'Fall', 2025, 'C+'); 


INSERT INTO Exam_student (Exam_code, Student_ID) VALUES
('E_EE201', 1004),
('E_EE201', 1001),
('E_CS305', 1005),
('E_CS305', 1006);

INSERT INTO Courses (CourseID, CourseName, Duration) VALUES
('EE222', 'Digital Circuit', '15 weeks');

SELECT * FROM Hostel_Admin;

SELECT * FROM Instructor;




Select * from Student;

CREATE OR REPLACE FUNCTION update_total_credits()
RETURNS TRIGGER AS $$
DECLARE
    total_credits INT;
BEGIN
    SELECT SUM(c.credits) INTO total_credits
    FROM Takes t
    JOIN Courses c ON t.course_id = c.CourseID
    WHERE t.student_ID = NEW.student_ID;

    IF total_credits IS NULL THEN
        total_credits := 0;
    END IF;

    UPDATE Student
    SET total_credits = total_credits
    WHERE student_ID = NEW.student_ID;

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_update_total_credits_insert
AFTER INSERT ON Takes
FOR EACH ROW
EXECUTE FUNCTION update_total_credits();

select * from Student;

insert into Student values(1007,102,201,'Avi','More','555-0007','2004-11-26',22,'Comp. Sci.',0);


