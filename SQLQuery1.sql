Create Table Student(
StudentID int Primary Key,
FullName varchar(100) not null,
Email varchar(100) Unique not null,
age int check (age >= 18)
);

Create Table Instructor(
InstructorID int Primary Key,
FullName varchar(100),
Email varchar(100) Unique
);

Create Table Course(
courseID int Primary Key,
CourseName varchar(100),
InstructorID int,
Foreign key (InstructorID) References Instructor (InstructorId)
);

Create Table Enrollment(
EnrollmentID int Primary Key,
StudentID int,
CourseID int,
EnrollementDate Date Default GETDATE(),
Foreign key (StudentID) References Student(StudentID),
Foreign key (CourseID) References Course(CourseID)
);

--Inserting in to above tables
Insert into Instructor Values(1, 'Dr. Smith', 'Smith@gmail.com'); 
Insert into Instructor Values (2, 'Prof ManiZ', 'Mani@gmail.com');

--inserting course tables vaulse
insert into course values(101, 'Data Science', 1);
insert into Course values(102, 'web Developmnet', 2);

--inserting into Student
Insert into student values (1, 'Rohit', 'Rohit@gUCla.Uk', 17);-- will not work as age is above 18
Insert into student values (1, 'Rohit', 'Rohit@gUCla.Uk', 19);

Insert into student values (2, 'Rohit', 'Rohit2@gUCla.Uk', 19);

Insert into student values (3,'Rohit', 'Rohit3@gUCla.Uk', 19);

--inserting values with Enrollement

insert into Enrollment values( 1001, 1, 101,GETDATE());
insert into Enrollment values( 1002, 2, 102,GETDATE());
insert into Enrollment values( 1001, 1, 101,GETDATE());
Select * from Enrollment;


--for above to week we have to create login and users
Create login auditor with Password = 'StrongPassword123';
Create user auditor for login auditor;

--Grant and Revoke for auditor
Grant select on Student to auditor;
Grant select on Student to auditor;
Grant select on Enrollment to auditor;



Revoke Select on Student From Auditor;--For revoking access after some time

--Implementing a transaction with commit and roll back

begin transaction;
insert into student values(5,'Alex', 'Alex@HWD.edu', 21);

insert into Enrollment values(1005,5,101,Getdate());
commit;

--ROLLBACK TRANSACTION
Begin Transaction;
Insert into Student values (6,'Angle','Angle@cla.um',18);
RollBack;

-- 1. Which Students are enrolled in which courses?
SELECT s.Name, c.CourseName
FROM Enrollment e
JOIN Student s ON e.StudentID = s.StudentID
JOIN Course c ON e.CourseID = c.CourseID;

-- 2. Who is teaching each course?
SELECT c.CourseName, i.FullName
FROM Course c
JOIN Instructor i ON c.InstructorID = i.InstructorID;
