--to create user 
create user 'roshan@localhost'
IDENTIFIED by 'password';

--grant ( permissions dena )
grant select,insert 
on database_name.table_name to
'roshan@localhost';

--example 
grant insert 
on College.students to 'roshan@localhost';