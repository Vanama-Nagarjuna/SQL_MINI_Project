
SQL>
SQL> create table TUStudents
  2  (
  3    Student_id INT,
  4    name VARCHAR(20),
  5    Course VARCHAR(20),
  6    marks INT
  7  );

Table created.

SQL> insert into TuStudents(1,'Ramesh','Java',50);
insert into TuStudents(1,'Ramesh','Java',50)
                       *
ERROR at line 1:
ORA-00928: missing SELECT keyword


SQL> insert into TuStudents VALUES(1,'Ramesh','Java',50);

1 row created.

SQL> insert into TuStudents VALUES
  2  (2, 'Naga','Python',300),
  3  (3, 'Arjun','C++', 50),
  4  (4, 'Krishna','.Net',60);
(2, 'Naga','Python',300),
                        *
ERROR at line 2:
ORA-00933: SQL command not properly ended


SQL> insert into TuStudents VALUES(1,'Kiran','Python',70);

1 row created.

SQL> insert into TuStudents VALUES(3,'Hari','.Net',80);

1 row created.

SQL> insert into TuStudents VALUES(4,'Bablu','.Net',65);

1 row created.

SQL> insert into TuStudents VALUES(5,'Geeta','SAP',89);

1 row created.

SQL> select *from TUStudents;

STUDENT_ID NAME                 COURSE                    MARKS
---------- -------------------- -------------------- ----------
         1 Ramesh               Java                         50
         1 Kiran                Python                       70
         3 Hari                 .Net                         80
         4 Bablu                .Net                         65
         5 Geeta                SAP                          89

SQL> select name ,marks from TuStudents;

NAME                      MARKS
-------------------- ----------
Ramesh                       50
Kiran                        70
Hari                         80
Bablu                        65
Geeta                        89

SQL> select name from TUStudents;

NAME
--------------------
Ramesh
Kiran
Hari
Bablu
Geeta

SQL> select marks from TUStudents;

     MARKS
----------
        50
        70
        80
        65
        89

SQL> select course from TUStudents;

COURSE
--------------------
Java
Python
.Net
.Net
SAP

SQL> select *from TUStudents where course="Python"
  2  ;
select *from TUStudents where course="Python"
                                     *
ERROR at line 1:
ORA-00904: "Python": invalid identifier


SQL> select *from TUStudents where course='Python';

STUDENT_ID NAME                 COURSE                    MARKS
---------- -------------------- -------------------- ----------
         1 Kiran                Python                       70

SQL> select *from TUStudents where course='.Net';

STUDENT_ID NAME                 COURSE                    MARKS
---------- -------------------- -------------------- ----------
         3 Hari                 .Net                         80
         4 Bablu                .Net                         65

SQL> select*from TUStudents where course='C++';

no rows selected

SQL> select *from TUStudents where course ='Java';

STUDENT_ID NAME                 COURSE                    MARKS
---------- -------------------- -------------------- ----------
         1 Ramesh               Java                         50

SQL> select *from TUStudents where name='Naga';

no rows selected

SQL> select *from Tustudents where name='krishna';

no rows selected

SQL> select *from TuStundents;
select *from TuStundents
             *
ERROR at line 1:
ORA-00942: table or view does not exist


SQL> select *from TUStudents;

STUDENT_ID NAME                 COURSE                    MARKS
---------- -------------------- -------------------- ----------
         1 Ramesh               Java                         50
         1 Kiran                Python                       70
         3 Hari                 .Net                         80
         4 Bablu                .Net                         65
         5 Geeta                SAP                          89

SQL> select *from TUStudents ORDER BY marks
  2  DESC;

STUDENT_ID NAME                 COURSE                    MARKS
---------- -------------------- -------------------- ----------
         5 Geeta                SAP                          89
         3 Hari                 .Net                         80
         1 Kiran                Python                       70
         4 Bablu                .Net                         65
         1 Ramesh               Java                         50

SQL> select *from TUStudents ORDER BY name;

STUDENT_ID NAME                 COURSE                    MARKS
---------- -------------------- -------------------- ----------
         4 Bablu                .Net                         65
         5 Geeta                SAP                          89
         3 Hari                 .Net                         80
         1 Kiran                Python                       70
         1 Ramesh               Java                         50

SQL> select *from TUStudents ORDER BY course;

STUDENT_ID NAME                 COURSE                    MARKS
---------- -------------------- -------------------- ----------
         3 Hari                 .Net                         80
         4 Bablu                .Net                         65
         1 Ramesh               Java                         50
         1 Kiran                Python                       70
         5 Geeta                SAP                          89

SQL> select *from TUStudnts ORDER BY STUDENT_ID;
select *from TUStudnts ORDER BY STUDENT_ID
             *
ERROR at line 1:
ORA-00942: table or view does not exist


SQL>
SQL> select AVG(marks) AS avg_marks FROM TUStudents;

 AVG_MARKS
----------
      70.8

SQL> select AVG(marks) AS avg_marks FROM TUStundets;
select AVG(marks) AS avg_marks FROM TUStundets
                                    *
ERROR at line 1:
ORA-00942: table or view does not exist


SQL> select count(*) As total_TUStudents from TUStudents;

TOTAL_TUSTUDENTS
----------------
               5

SQL> select count(*) As total_TUstudents from TUStudents;

TOTAL_TUSTUDENTS
----------------
               5

SQL> select MAX(marks) from Students;
select MAX(marks) from Students
           *
ERROR at line 1:
ORA-00904: "MARKS": invalid identifier


SQL> select MAX(marks) from TUStudents;

MAX(MARKS)
----------
        89

SQL> select MIN(marks) from TUStudents;

MIN(MARKS)
----------
        50

SQL> select course, count(*) from TUStudents GROUP BY Course;

COURSE                 COUNT(*)
-------------------- ----------
SAP                           1
.Net                          2
Java                          1
Python                        1

SQL> select course, AVG(marks)
  2  from TUStudents
  3  Group BY Course
  4  Having AVG(marks)>75;

COURSE               AVG(MARKS)
-------------------- ----------
SAP                          89