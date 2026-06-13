
CREATE TABLE superstore (
    row_id INT,
    order_id VARCHAR(50),
    order_date DATE,
    ship_date DATE,
    ship_mode VARCHAR(50),
    customer_id VARCHAR(50),
    customer_name VARCHAR(100),
    segment VARCHAR(50),
    "country/Region" VARCHAR(100),
    city VARCHAR(100),
    "state/Province" VARCHAR(100),
    postal_code VARCHAR(20),
    region VARCHAR(50),
    product_id VARCHAR(50),
    category VARCHAR(50),
    sub_category VARCHAR(50),
    product_name TEXT,
    sales NUMERIC,
    quantity INT,
    discount NUMERIC,
    profit NUMERIC
);
select *from superstore;


--1) Total sales

select sum(sales)as total_sales
from superstore;

--2) total profit
select sum(profit) as total_profit
from superstore;

--3) total  orders count
select count(order_id) as total_orders
from superstore;

--4) total customers count
select count(customer_id) as total_customers
from superstore;

--5) category-wise sales
select category,sum(sales) as total_sales
from superstore 
group by category
order by total_sales asc;

--6) region-wise profit
select region,sum(profit) as total_profit
from superstore
group by region
order by total_profit;

--7)segment-wise sales
select segment,sum(sales) as total_sales
from superstore
group by segment
order by total_sales;

--8)city-wise sales
select city,sum(sales) as total_sales
from superstore
group by city
order by total_sales desc
limit 20;

--9) display all records where profit is negative
select *from superstore
where profit<0;

--10) display all resord from technology category
select *from superstore
where category = 'Technology';

--11)find all orders where discount is greater than 20%
select order_id ,discount
from superstore
where discount>0.20;

--12)find the categort with total sales greater than 820000
select category,sum(sales) as total_sales
from superstore
group by category
having sum(sales)<820000.000;

--13)find the region with total profit greater than 50000
select region, sum(profit) as total_profit
from superstore
group by region
having sum(profit)>50000.000;

--14) find the customer who placed more than 10 orders
select customer_name,count(order_id) 
from superstore
group by customer_name
having count(order_id)>10;

--15)find products whose total sales exceed 10,000
select product_name ,sum(sales) as total_sales
from superstore
group by product_name
having sum(sales)>10000;

--16)find stats with average profits greater than 100
select city,avg(profit) as total_profit
from superstore
group by city
having avg(profit)>100;

select*from superstore

--17)which category generate the highest profit
select category,sum(profit) as total_profit
from superstore
group by category
order by total_profit desc
limit 1;

--18)which region has highest sales but lowest price
select region ,sum(sales) as total_sales,sum(profit) as total_profit
from superstore
group by region
order by total_sales desc;

--19)which customer generate the highest revenue
select  customer_name,sum(sales) as total_sales
from superstore
group by customer_name 
order by total_sales desc
limit 1;

--20) profit margin(%) for each category
select category,
sum(sales) as total_sales ,
sum(profit) as total_profit,
(sum(profit) * 100.0/ sum(sales)) as profit_margin_percent
from superstore 
group by category; 