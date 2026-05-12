#class2
constraints


mysql -u root -p


create table employees(
     eid int unique,
     ename varchar(32) not null,
    esal float check(esal>18000.18),
    gender VARCHAR(32) not null,
    loc VARCHAR(32) default'banglore'
    );

insert into employees
values
(101,'rahul gandhi',45000.45,'male','WAYANAD');


select * from employees;

insert into employees(eid,ename,esal,gender)
values
(102,,55000.55,'male');  #default_value_error

insert into employees(eid,ename,esal,gender)
values
(102,'sonia',55000.55,'male'),
(103,'ravi', 17000.70,'male');  #check_constraint


insert into employees(eid,ename,esal,gender)
values
(102,'sonia',55000.55,'male'),
(103,'ravi', 18000.70,'male');

insert into employees(ename,esal,gender)
values
(104,170000,'male');


=================================================================

#class3



create table orders(
    orderid int unique, 
    name varchar(32) not null,
    price float check(price>100),
    status varchar(32) default'open'
);

insert into orders
values
(1001,'markerpen',150.55,'delivered');

insert into orders(name,price)
values
('mi tv',25000.25),
('lenovo',45000.45);

insert  into orders
values(1002,'lenovo',50.50);



#primarykey


create table employees(
    eid int,
    ename VARCHAR(32) not null,
    esal float,
    age int check(age>18), 
    location VARCHAR(32),
    gender varchar(32),
    primary key(eid)
);

desc employees;

insert into employees
values
(101,'rahul',45000.45,52,'wayanad','male');

=================================================================

#class4

===========================================
postgres sql
cd /Library/PostgreSQL/18/bin
ln
./psql -U postgres
root1234
============================================

create table customer(
    cid int primary key,
    name varchar(32) not null,
    age int check(age>=12),
    location varchar(32) default 'bnglr');


create table orders(
    oid int primary key,
    details varchar(32) not null,
    amount float check(amount>100),
    cid int,
    status varchar(32) default'oprn',
    foreign key(cid)references customer(cid)
);

insert into customer
values
(101,'rg',52,'wayanad'),
(102,'sg',78,'new delni'),
(103,'pg',42,'new delhi'),
(104,'modi',79,'bnglr');

insert into orders
values
(10001,'mp,'),
(10002,),
(10003),
(10004),
(10005),
(10006),
(10007),
(100008),
(100009);


INSERT INTO orders
VALUES
(10001,'Mp-2',150.00,101,'Delivered'),
(10002,'MI TV',24000.00,101,'OPEN'),
(10003,'Think Pad',150000.00,101,'Success'),
(10004,'Lenovo Mouse',450.00,102,'Delivered'),
(10005,'Dustomer2',150.00,103,'OPEN'),
(10006, 'Iphone 5s',8000.00,103,'InProgress'),
(10007,'Samsung Galaxy2',34850.00,103,'Delivered'),
(10008,'Water Bolldle set',400.00,103,'OPEN'),
(10009,'Mp-3',150.00,101,'Delivered'),
(10010,'Pencils Set',150.00,101,'OPEN');

select * from orders ord, customer cust where ord.cid=cust.cid;

select o.details as order_details,
    o.amount as 'amount',
    c.name as 'customer_name',
    c.location as 'location'
    orders o, customer c where o.cid=c.cid;



SELECT 
	o.details AS "Order Details",
	o.amount AS "Amount",
	c.name AS "Customer Name",
	c.location AS  "Location"

	from
	orders o,
	customer c
WHERE o.cid = c.cid;

select 
c.cid,
c.name,
o.amount,
o.status
from orders o,
customer c
where o.cid = c.cid;


SELECT 
c.cid,
c.name,
o.oid,
o.details,
o.amount
from
orders o,
customer c
where 
o.oid=c.cid;


insert into orders 
values 
(1001,'iphone',10000,1),
(1002,'macbook',75000,1),
(1003,'lipstick',50000,2),
(1004,'face_wash',1000,2),
(1005,'anklet',500,4),
(1006,'bracelet,10000,4),
(),
();



=======================================================
#class 5

insert into employee values
(101,'Rahul','Gandhi','Wayanad',45000,52),
(102,'Sonia','Gandhi','New Delhi',55000,75),
(103,'Priyanka','Gandhi','Nodia',65000,45),
(104,'Modi','Narendra','New Delhi',75000,69),
(105,'Rajni','Kanth','Chennai',85000,65),
(106,'Vijay','Setupathi','Chennai',95000,47),
(107,'Nayana','Tara','Chennai',25000,40),
(108,'Alia','Bhut','Mumbai',45000,31),
(109,'Mahesh','Bhut','Mumbai',15000,68),
(110,'Sonam','Kapoor','Mumbai',30000,27),
(111,'Anil','Kapoor','Mumbai',38000,40),
(112,'Raj','Kapoor','Mumbai',18000,78),
(113,'Vishnu','Manchu','Hyderabad',10000,40),
(114,'Manoj','Manchu','Hyderabad',12000,35);

wild. card operatore 

% - matches one or more chracters
_ - matches exactly one character



select * from employee where age>=70;

select count(*) from employee where age>=70;

select * from employee where fname like '%h';  #first name ends with h

select count(*) from employee where lname like '%i';  #last name ends with i count

select * from employee where fname like 'm%' and city like 'h%'; #name starts with m and city starts with h

select * from employee where fname like '__j%' and city="new delhi";

select * from employee where fname like '_a%' and age>=50;

select * from employee where esal=(select max(esal) from employee); #max salary

select * from employee where esal=(select min(esal) from employee); #min salary