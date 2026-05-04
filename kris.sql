SQL => Structured Query Language
here everything will be written in the query.
CRUD = > Create , Read, Update, Delete operations we can perform using queries.
SQL is a case insensitive language, so it accepts both lowercase and uppercase characters.
We can write multiple queries with a separater in between, ";" is called separater.
It denotes that particular query is ending here.

query1.............................; 
query2.............................;

SQL - is a query based language.

History of SQL:
In 1985 - 1986 - research people have developed a storage space called Database

Company A => developed database A developed langa
Company B => developed database B developed langb
for the common tech people it was difficult to understand and learn all the languages.

they want to standardise the way of accessing the database
they realised that they are in need of a standard language to communicate with the
database.

thats when the sql is developed.

SQL is a language used to communicate with the database.

It is approved ANSI => Amercican National Standards Institute in 1986
and in 1987 => it is approved by ISO Internationl Organization for standards.

Different databases available in the market now => Microsoft sql, oracle, DB2, Mysql, 
Postgres, Microsoft access, etc.
the above databases are called sql databases.

yes - if we learn SQL then we can write queries against all the above databases.
-------
Oracle => DMBS + Database => two ways we can access it 
1. using browser(not user friendly)
2. sql developer(tool to access the oracle database) Here we are going to write the queries.

Database is a place where the data is stored and can be retrieved and manipulated.

SQL => Language(Query based language) => used to communicate with the database.
it will communicate with the database using queries.
queries are nothing but the actions => add / update / remove / retrieving / manipulate

SQL -> Structured Query Language 
1. applications developed in .net, java, python, php etc
application ==SQL=> Oracle db
(Example: gmail.com => sign / signup => After filling the email, password 
when we click sign in button
the application redirects to home page where you can see your emails. 
here the emails are fetched from the database )

2. Backend support or developers (DB admin)
sql developer, sql plus etc ==SQL=> Oracle db

------------------------------
SQL is classified as DDL(Data Definition Language) and DML(Data Manipulation Language).

DDL(Data Definition Language):
--this will deals with structure of the database

1. CREATE statement
2. ALTER statement
3. TRUNCATE statement
4. DROP statement

1. CREATE statement:
is used to create various structures (table, view, procedure, trigger, function, package etc)
within the database

Table:
is the basic storage unit
--it contains rows and column, to store the data
syntax:
create table tablename(
    columnname1 datatype,
    columnname2 datatype,
    ....
    columnnamen datatype
);

create table students(
    id number(5,0),--0=>99999 =>allow only digits not alphabets
    name varchar2(50),
    doj date,
    logintimestamp timestamp(6)
);

Table - will store lot of records, that is in rows and columns 
Record - one set/row of data present in a table is called record
name, age, gender, address,     phone,      email  
ram     20   male   pune     64556456  ram@gmail.com
sujitha 21   female banglore    34234  suji@gmail.com

create table student1(
    id number(5,2),
    name varchar2(50)
);

Datatypes:

number : accepts 0-9 => 0 or 100 or 100000 or 78 or 62
number(4) => 0 - 9999
number(3) => 0 - 999
number(10) => 0 - 9999999999
number(5,2) => 123.45, 23.12, 2.23, 100.1, 100, 20, 999.99 (valid values)
            => 99999, 1234.12, 1234.1 => not valid
             22.124, 2.1234, =>it will trim or take only 2 decimal digits 
number(15,5) => 1234567890.12345

char
--accept alphanumeric
0-9 a-z A-Z symbols

char(10) => "Ram       "=>10kb
=> "Swetha    "=>10kb

varchar2 => Varying character 2
--allows to store 0-9 alphabets a-z A-Z space, special characters

varchar2(10) =>"Ram" =>3kb
"Swaroop" => 7kb

varchar2 is oracle specific standard. It is available only in oracle and not in other dbs.
varchar is available in other databases like mysql, DB2 etc.

varchar2(5) => abcde
varchar2(10) => 123aBcd_*2
varchar2(10) => "ram" => 3 kb 
it will allow a max of 32000 characters

create table sample(
    id number(4),
    name varchar(50)
);

Date :
--used to store the date value in dd-mm-yy format
--for people in usa, it will be stored as => mm-dd-yy format

timestamp:
--used to store the date + time value in dd-mm-yy hh:mi:ss millimicroseconds AM/PM format
--for people in usa, it will be stored as => mm-dd-yy hh:mi:ss millimicroseconds AM/PM format
-------------------------27th April evening class notes starts here
Large Object Datatypes:(LOB)
These datatypes are capable of storing the data in gb(s).
This LOB are classified into two types
    1. CLOB (Character Large Object)
    2. BLOB (Binary Large Object)

1.CLOB
--is used to store huge volume of characters
Example : 
1. online books
2. comments / feedback

2. BLOB
--is used to store the data as binary values
Example :
1. word file / pdf
2. Images / pictures
3. Audio files => mp3
4. Video files => mpeg / mp4

create table student_info(
    id number(4),
    summary clob,
    profile_pic blob
);

2. Alter Statement:
--is used to alter the table structure

i. Add a new column to the existing table
ii. Modify the existing column size
iii. Drop a column from the table
iv. Rename the existing column name

i. Add a new column to the existing table
syntax:
alter table tablename add columnname1 datatype;
Example :
alter table students add phone number(15);

syntax for adding more than one column;
alter table tablename add (columnname1 datatype, columnname2 datatype,...);
Example:
alter table students add (address varchar2(50), city varchar2(50));

ii.Modify the existing column size
syntax:
alter table tablename modify columnname datatype(new size);

if the new size > old size then its fine
if the new size < old size then there is a chance of data loss.

Example:
alter table students modify address varchar2(60);
alter table students modify (address varchar2(100), phone number(30));

iii.Drop a column from the table
syntax:
alter table tablename drop column columnname;
alter table students drop column phone;

alter table tablename drop (columnname1, columnname2);
alter table students drop (address, city);

iv. Rename the existing column name:
syntax:
alter table tablename rename column oldcolumnname to newcolumnname;
alter table students rename column doj to dateofjoining;

----------------------

3. TRUNCATE statement
--is used to clear / wipe out all the data from the table.
syntax:
truncate table tablename;
truncate table students;

4.DROP statement:
--is used to remove the table along with all the data

syntax:
drop table tablename;
drop table students;

-----

Difference between 
truncate                            DRop
1. will clear only the data        1. will remove the structure along with the data
2. this will not remove the        2. will remove the entire structure
structure
-------------28th April morning class notes starts here
2. DML - Data Manipulation Language:
--this deals completely with the data.
this helps to add, update, delete, and view the data from the table/source.

We have 4 types of DML statements
1. insert statement
2. update statement
3. delete statement
4. select statement

1. insert statement:
--used to add data to the table
syntax1:
insert into tablename(column1, column2,...columnn)
values(value1, value2,...valuen);

create table students(
    id number(4),
    name varchar2(50),
    doj date,
    logintimestamp timestamp(6)
);

insert into students(id, name, doj, logintimestamp)
values(2, 'Rakesh', '20-09-25', '20-09-25 10:32:23 AM');

insert into students(name)
values('Pooja');

syntax2:
insert into tablename
values(value1, value2,...valuen);
--while using this syntax we must pass values for all the columns in the table

insert into students
values(8, 'Sanjay', '21-09-25', '21-09-25 09:15:30 AM');

insert into students
values(9, 'Vimal');

---want to insert partial data
insert into students(id, name)
values(9, 'Vimal');
---------------------
2. Update statement:
--is used to update a change to the existing value

syntax:
update tablename set columnname = value;--update value to one column

update tablename set columnname1 = value1, columnname2 = value2;

the above queries will update all the record in the table

update students set doj='10-10-25';

--update exact record using filter;
update students set doj='10-10-25' where id=9;

3. Delete statement
--is used to delete one or more record from the table
--this will delete a row or the record
syntax:
delete from tablename;
--this query will delete all the record from the table.
delete from students;

--to delete a particular record use where condition
delete from tablename where condition;
delete from students where id=9;

--if you want to delete/clear the column value then it is a update
--not delete, so you use the update statement
update students set logintimestamp='';
commit;
-----------------
4.Select statement:
--is used to view the data present in the table
syntax:
select * from tablename;
* => all columns

select * from students;--all rows and all columns will be displayed

--select specific column
select id, name from students;--all rows and specific column will be displayed

--select all columns but specific record
select * from tablename where condition;
select * from students where id =1;

--select specific column and specific record
select id, name from students where id =1;

------------------------------04th May class notes starts here
select * from students;

select id, name from students;

select * from students where id=1;

select id, name from students where id =1;
-----------------

Conditional operators used in where condition:

1. = => Equals
2. <> or != => Not equals
3. < => Less than
4. > => Greater than
5. <= => Greater than or equal to
5  >= => Less than or equal to


1. = => Equals:
select * from students where id = 1;
select * from students where id = '4';
select * from students where name = 'Pooja';
select * from students where name = Pooja;--this query will through an error

2. <> or != => Not equals
select * from students where id <> 1;
select * from students where id != '4';
select * from students where name != 'Pooja';

3. < => Less than
select * from students where id<3;

4. > => Greater than
select * from students where id>3;

5. <= => Less than
select * from students where id<=3;

6. >= => Greater than
select * from students where id>=3;

--------------------------------------------------

Keywords used in where clause:

We have some of the keywords that can be used in where clause
1. in
2. not in
3. between
4. like

1. in 
--is used to find the multiple exact match values in the table column

select * from students where id in (1, 2, 4, 10);
select * from students where name in ('Raj', 'Krishna', 'Pooja', 'Tej');

2. not in:
--works opposite to the in query, meaning it will return the data that are not equals to the given set of value
select * from students where id not in (1, 2, 4, 10);
select * from students where name not in ('Raj', 'Krishna', 'Pooja', 'Tej');

3. between :
--is used to find the values that occurs between the startrange and the endrange
--both startrange and endrange values are included as part of the result

select * from students where id between 1 and 5;
select * from students where doj between '01-01-26' and '31-05-26';

4. like
--is used to find the values that are of partial text values
--the like keyword is used in query along with % symbol

select * from tablename where columnname like '%';

based on the usage of the % symbol this filter is of three types
1. begins with search / filter
2. ends with search / filter
3. contains search / filter

1. begins with search / filter
--here the % symbol will be used at the end of the text
select * from students where name like 'R%';
--above query will filter the names that starts with the character R

2. ends with search / filter:
--here the % symbol will be used at the beginning of the text
select * from students where name like '%n';
--above query will filter the names that ends with the character n

3. Contains search / filter:
--here the % symbol will be used both at the beginning and end of the text
select * from students where name like '%a%';
--the above query will return the data that contains the character a anywhere inside the name
select * from students where name like '%r%';

---------------------------

AND, OR 
--if we want to connect more than one condition then we can use these operators
1. Using AND operator:
select * from students where condition1 AND condition2;

Condition1     Condition2      Output
  true             true        true
  true             false       false
  false            true        false
  false            false       false

select * from students where id=1 and name='Raj';
                             true       true
both the conditions in the above query are true so it is returning the result.

select * from students where id=1 and name='Raja';
                             true       false
--All the condition should match, then only it will return result

2. Using OR operator:
select * from students where condition1 OR condition2;
--if anyone condition is matching/true then it will return the result
--it will not depend on the second condition

Condition1     Condition2      Output
  true             true        true(yes Result wiil be shown)
  true             false       true(yes Result wiil be shown)
  false            true        true(yes Result wiil be shown)
  false            false       false(no Result wiil not be shown)

select * from students where id=1 OR name='Raj';
                             true       true

select * from students where id=1 OR name='Raja';
                             true       false
                             
----------------------------------

Ordering of data:

select * from students;
--the results of the above query are not in proper order
--so to get them aligned in an order that is ascending or descending order
--here we are going to use asc for ascending sort and desc for descending sort

select * from students order by columnname asc/desc;

ascending(that is asc) -- will sort the data from small to big value
descending(that is desc) -- will sort the data from big to small value

select * from students order by id asc;
select * from students order by id desc;

select * from students order by name asc; for name column asc sort will do in this order 0-9, A-Z, a-z
select * from students order by name desc; z-a Z-A 9-0

select * from students order by doj asc;
select * from students order by doj desc;

------------------------
Grouping of data : 
--this is also called as aggregation
--this grouping will club or group the similar data together

--get me the unique id value from the students table

syntax:
select columnname from tablename [where_clause] group by columnname;
select columnname1, columnname2  from tablename [where_clause] group by columnname1, columnname2;

select id from students;--25 rows returned
select id from students group by id;--22 rows returned because this query has removed the duplicate and shows only the unique data

select id, name from students;--28 rows returned
select id, name from students group by id, name;--22 rows returned because this query has removed the duplicate and shows only the unique data

---
find the count of the duplicate records:
select id, count(*) from students group by id;

--using having count(*) filter
select id, count(*) from students group by id having count(*)=1;
select id, count(*) from students group by id having count(*)=2;
select id, count(*) from students group by id having count(*)=3;
select id, count(*) from students group by id having count(*)>1;
select id, count(*) from students group by id having count(*)!=1;
select id, count(*) from students group by id having count(*)<3;
