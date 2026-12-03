--union (all in table a and b wihout duplicate )
select name from xyz 
UNION 
select name from abc 

--union all ( all in table a and b)
select name from xyz 
UNION ALL 
select name from abc 

--intersect (coomon records ke liye common in a and b ) 
select name from xyz 
INTERSECT 
select name from abc 

--except (only table a records jo b miein na ho )
select name from xyz 
except 
select name from abc 



--tempoary data and column name 
select name as naam , 'Coding' as club from coding_club; 

--name.            club 
--aman.            Coding 
--rahul.           Coding 
--karan.           Coding




--QUESTION 
--1) Using tables Coding_Club and Music_Club, write an
-- SQL query to display the names of all students who are
--members of either club. Each name should appear only once, 
--and the result should be sorted alphabetically by name.

select name from coding_club 
union 
select name from music_club 

order by name ;

--2) Using Coding_Club and Music_Club, display the following columns:
-- student_id
-- name
-- club (Coding or Music)
--A student belonging to both clubs should appear twice.
--Sort the result by student_id and then club.
select student_id,name , 'Coding' as club from Coding_club
union all 
select student_id,name,'Music' as club from music_club 
order by student_id,club;

-- 3)Write an SQL query to display the student_id and name of 
--students who are members of both Coding_Club and Music_Club. 
--Sort the result by student_id.

select student_id,name from coding_club 
intersect 
select student_id,name from music_club
order by student_id;

--Write an SQL query to display the student_id 
--and name of students who are members of Coding_Club but not Music_Club.
--Sort the result by student_id.

select student_id , name from coding_club except 
select student_id,name from music_club 
order by student_id;