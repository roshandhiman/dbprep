--to create user 
create user 'roshan'@'localhost'
IDENTIFIED by 'password';

--grant ( permissions dena )
grant select,insert 
on database_name.table_name to
'roshan'@'localhost';

--example 
grant insert 
on College.students to 'roshan'@'localhost';


--question 1) Create a new MySQL user named store_user with password Store123 on localhost.

--Grant the user SELECT and INSERT permissions on the products table of the store_db database.
create user 'store_user'@'localhost' 
identified by 'Store123';

grant select,insert on store_db.products
to 'store_user'@'localhost'; 




--2 ) The account 'fest_user'@'localhost' already has the SELECT, INSERT and UPDATE privileges on Event_Registration. The college now decides that the clerk may only read the data. Use REVOKE to remove the INSERT and UPDATE privileges on Event_Registration from this user.
 revoke insert,update on event_registeration from 
 'fest_user'@'localhost';