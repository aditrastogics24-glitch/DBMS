show databases;
create database insurance;
use insurance;
create table person(driver_id varchar(10), name varchar(20),
address varchar(30), primary key(driver_id));
desc person;

create table car(reg_no varchar(10), model varchar(20),
year int, primary key(reg_no));

create table accident(report_no int, accident_date date, 
location varchar(30), primary key(report_no));

create table owns(driver_id varchar(10), reg_no varchar(10),
primary key(driver_id, reg_no),
foreign key(driver_id) references person(driver_id),
foreign key(reg_no) references car(reg_no));

create table participated(driver_id varchar(10),
reg_no varchar(10), report_no int, damage_amount int,
primary key(driver_id, reg_no, report_no), 
foreign key(driver_id) references person(driver_id),
foreign key(reg_no) references car(reg_no),
foreign key(report_no) references accident(report_no));

insert into person(driver_id, name, address) 
values('A01','Richard','srinivas nagar'),
('A02','Pradeep','Rajaji nagar'),
('A03','Smith','Ashok nagar'),
('A04','Venu','NR colony'),
('A05','Jhon','Hanumanth nagar');
select * from person;

insert into car(reg_no, model, year) values
('KA052250','Indica',1990),
('KA031181', 'Lancer', 1957),
('KA095477', 'Toyota', 1998),
('KA053408', 'Honda', 2008),
('KA041702', 'Audi', 2005);
select * from car;

insert into owns(driver_id, reg_no) values
('A01', 'KA052250'),
('A02' ,'KA053408'),
('A03', 'KA031181'),
('A04', 'KA095477'),
('A05', 'KA041702');
select * from owns;

insert into accident(report_no, accident_date, location) values
(11, '2003-01-01', 'Mysore Road'),
(12,'2004-02-02', 'South end Circle'),
(13, '2003-01-21', 'Bull temple Road'),
(14, '2008-02-17', 'Mysore Road'),
(15,' 2004-03-05', 'Kanakpura Road');
select * from accident;

insert into participated(driver_id, reg_no, report_no,
damage_amount) values 
('A01', 'KA052250', 11, 10000),
('A02', 'KA053408', 12, 50000),
('A03', 'KA095477', 13, 25000),
('A04', 'KA031181', 14, 3000),
('A05', 'KA041702', 15, 5000);
select * from participated;

select * from participated order by damage_amount desc;  

select avg(damage_amount) from participated;

SET SQL_SAFE_UPDATES = 0;

DELETE FROM participated
WHERE damage_amount < (
    SELECT avg_damage FROM (
        SELECT AVG(damage_amount) AS avg_damage FROM participated
    ) AS temp_avg
);

SELECT NAME FROM PERSON A, PARTICIPATED B 
WHERE A.DRIVER_ID = B.DRIVER_ID AND
DAMAGE_AMOUNT>(SELECT AVG(DAMAGE_AMOUNT) FROM PARTICIPATED);

select max(damage_amount) from participated;

select count(model) from car A, participated B, accident C 
where A.model='Lancer' and A.reg_no = B.reg_no And B.report_no=C.report_no;