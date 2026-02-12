<a name="readme-top"></a>

# 


Skip To Content
Dashboard

    Kevin Bell
    Account
    Dashboard
    Courses
    Groups
    Calendar
    Inbox
    History
    Kaltura
    My Media
    Help


      

    CS 6550 ONL Spring 2026 31855AssignmentsModule 6 Assignment: Indices

Spring 2026

    Home
    Announcements
    Modules
    Assignments
    Discussions
    Quizzes
    Grades
    Syllabus
    People
    Chat
    Starfish
    Course Evaluations
    Zoom
    Lucid (Whiteboard)
    VitalSource Course Materials
    Simple Syllabus
    Student Resources

Module 6 Assignment: Indices
Module 6 Assignment: Indices
Due: Tue Feb 17, 2026 11:59pmDue: Tue Feb 17, 2026 11:59pm
Ungraded, 100 Possible Points100 Points Possible
Attempt
In Progress
NEXT UP: Submit Assignment
Unlimited Attempts Allowed
📜 Purpose

Understand and apply indices principles. 
🏆 Goals

    Implement index
    Verify if index creation improves performance. 
    Use B+ tree to insert/delete data

📋 Requirements

Question 1 (40 points) : 

Consider the following query. 

SELECT instructor.name, count(*) as no_of_students
FROM instructor 
INNER JOIN teaches ON instructor.ID = teaches.ID
INNER JOIN course  ON teaches.course_id = course.course_id
INNER JOIN takes  ON course.course_id = takes.course_id
GROUP BY instructor.name
ORDER BY no_of_students DESC;

For the big database, generate the query execution plan for this query. Create a non-clustered index for instructor name using SQL Server Management Studio or Query editor window. Once non-clustered index are created, have the query execution plan generated for the query. Compare both the execution plan. Did you see any difference? If so, explain the difference. 

Question 2 (60 points):

In the DB-book slides, consider the tree after Lamport's insertion. Insert Dave and Dona into the B+ tree. 

Once you add both the data, delete Katz and Kim from the B+ tree. 

Show the intermediate steps in inserting and deleting the data. 
📌 Additional Instructions
Submissions

A docx or pdf file containing an answer to question 1. Assignment6_q1.docx/pdf

A PNG, JPEG, docx, or PDF file containing the answer to question 2.  Assignment6_q2.docx/pdf/jpeg/png

 

 

Choose a submission type



<p align="right"><a href="#readme-top">back to top</a></p>
