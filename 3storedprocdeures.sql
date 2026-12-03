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