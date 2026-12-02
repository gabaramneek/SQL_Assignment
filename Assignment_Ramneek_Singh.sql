show databases;
use sakila;

show tables;

------1--------
select c.first_name, c.last_name, r.rental_date
from customer as c
inner join rental as r
  on c.customer_id = r.customer_id
  
------2---------
select c.first_name, c.last_name, a.address
from customer as c
inner join address as a
   on c.address_id = a.address_id
   where a.district = 'Alberta' or a.district = 'Texas';

------3---------
select f.title, c.name
from film as f
left join film_category as fc
		  on f.film_id = fc.film_id 
left join   category as c
           on fc.category_id = c.category_id
order by  c.name asc;

-----4---------

select count(r.rental_id), s.store_id 
from rental as r
left join inventory as i
          on r.inventory_id = i.inventory_id
left join store as s
          on i.store_id = s.store_id
group by s.store_id;

------5---------

select c.name, count(f.film_id) as film_count
from category as c
inner join film_category as f
         on c.category_id = f.category_id
group by c.category_id, c.name
having film_count > 50;


-------6-------
select distinct f.title
from film as f
inner join inventory as i
           on f.film_id = i.film_id
inner join rental as r
           on i.inventory_id = r.inventory_id
where r.customer_id = (
      select customer_id
      from customer
      where first_name = 'Mary' and last_name = 'Smith'
      );

------7--------
select sum(p.amount) as total_income, f.title
from film as f
    inner join inventory as i
			on f.film_id = i.film_id
	inner join rental as r
            on i.inventory_id = r.inventory_id
	inner join payment as p
            on r.rental_id = p.rental_id
group by f.film_id, f.title;

-----8---------

select a.actor_id, a.first_name, a.last_name, count(fa.film_id) as film_count
from actor as a 
    inner join film_actor as fa
            on a.actor_id = fa.actor_id
group by a.actor_id;


-------9---------

select rental_id,
       customer_id,
	CASE 
       when customer_id > 300 then 'New Customer'
       else 'Regular Customer'
	end as customer_type
from rental
order by rental_id;

--------10---------
select distinct f.title, f.release_year
from film as f
inner join inventory as i
      on f.film_id = i.film_id
where f.title like 'A%';


---------11-----------

-------create database------
create database student_db;
use student_db;

--------create table-------
create table student_marks (
    Student_ID int primary key,
    Marks int
    );
    
---------insert records-----    
insert into student_marks (Student_ID, Marks)
values (101,88),
	   (102,94);
       
select * from student_marks;
       
--------rename columns--------
alter table student_marks
rename column marks to score;

---------delete table---------
drop table student_marks;

--------delete database--------
drop database student_db;


















