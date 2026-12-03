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



---- 1)Bright Store wants a friendly message when its billing screen starts. Create a stored procedure welcome_store (no parameters) that displays the message 'Welcome to Bright Store' as a column named message. Use a BEGIN...END block.

delimiter @@ 
begin
create procedure welcome_store()
select "welcome to bright store" as messgae ;
end @@ 
delimiter ;



--- 2) The store manager wants a quick summary of the shop. Using the table Product (columns product_id, product_name, category, price, stock), create a stored procedure store_summary that declares two INT variables total and s_stock, stores in them the number of rows in Product and the total of the stock column of Product (use SELECT ... INTO), and displays them as total_products and total_stock. 
delimiter mathely 
create procedure store_summary()
begin
declare v_total int;
declare v_stocks int;
select count(*) into v_total from product ;
select sum(stock) into v_stocks from product;
select v_total as tota_products , v stocks as total_stock;
end mathely 
delimiter ;


-- 3) The billing clerk wants the details of the product with product_id 4 from the table Product. Create a stored procedure price_info that declares a VARCHAR(50) variable v_name and a DECIMAL(10,2) variable v_price, reads the product_name and price of that product into them, and displays them as product_name and price.
delimiter roshan 
create procedure price_info()
begin 
declare v_name varchar(50) ;
declare v_price decimal(8,2);
select product_name into v_name , price into v_price
from product where prodcut_id = 4 ;
select v_name as product_name , v_price as price;
end roshan
delimiter ;


