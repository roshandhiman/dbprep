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
select name, 'Column' as club from coding_club; 

--name.            club 
--aman.            Coding 
--rahul.           Coding 
--karan.           Coding
