--stored procedure ik type nal fucntion hunde ne 
CREATE PROCEDURE hello1()BEGIN
    SELECT 'Hello World';
    SELECT 'roshan';
END;


CREATE PROCEDURE hello()
SELECT 'Hello World';
SELECT 'roshan';
call hello();

------- 
DELIMITER $$
CREATE PROCEDURE demo()
BEGIN
    SELECT 'Hello';
    SELECT 'Bye';
END $$
DELIMITER ;
CALL demo(); 

 ---- desi 
 delimiter (*)
create procedure hello()
begin
select 'i am roshan' as abc ;
select 'she is mathely' as xyz;
end (*)
delimiter ;
call hello()

------ value declare 
create procedure hello()
begin 
  declare name varchar(15) default 'roshan';
  select name;
end (*)
delimiter ;
call hello()





----
create table roshan (age int default 50); 
insert into roshan values (10000);
select * from roshan;
--
delimiter mathely 
create procedure hello()
begin
  declare a int; 
  select age into a from roshan;
  select a  as  "meri age hai"; 
end mathely 
delimiter ; 
call hello()



-------basic basic aa ji
create table roshan (age int ); 
insert into roshan values (10000);
select * from roshan;
--
delimiter mathely 
create procedure hello()
begin
  declare a int; 
  select age into a from roshan;
  set a=a+100;
  select a  as  "meri age hai"; 
end mathely 
delimiter ; 
call hello()
 


--session 
set @x=10;
select @x;