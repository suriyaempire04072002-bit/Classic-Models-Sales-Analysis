use classicmodels;
-- overview of sales of 2004
-- breakdown by product,country,city and please include the sales value, cost of sales, and net profit

select Distinct (productName), o1.orderdate,o1.orderNumber,orderlineNumber,productLine,city,country,
Sum(buyprice * Quantityordered) as Cost_value,
sum(quantityOrdered * priceEach) as sales_as_value,
sum(quantityOrdered*priceEach) - sum(buyprice*Quantityordered)  as Netprofit
from orders as o1
inner join orderdetails as od
on o1.ordernumber=od.ordernumber
inner join products as p1
on od.productcode=p1.productcode
inner join customers as c1
on o1.customernumber=c1.customernumber
where year(orderdate) = 2004
group by o1.orderdate,o1.orderNumber,orderlineNumber,productName,productLine,city,country
order by Netprofit desc;

with product_cte as
(
select o.ordernumber,p.productline,p.productcode
from orderdetails as o
inner join products as p
on o.productcode=p.productcode
)

select distinct p1.ordernumber,p1.productline as product_one,p2.productline as product_two
from product_cte as p1
left join product_cte as p2
on p1.ordernumber=p2.ordernumber and p1.productcode <> p2.productcode;

With sales_cte as
(
select t1.Ordernumber,t1.customernumber,Productcode,quantityordered,priceeach,
priceeach * quantityordered as salesvalue,creditlimit
from orders as t1
inner join orderdetails as t2
on t1.ordernumber=t2.ordernumber
inner join customers as t3
on t1.customernumber = t3.customernumber
)

Select ordernumber,customernumber,creditlimit,
case when creditlimit < 75000 then "a: Less than 75k"
when creditlimit between 75000 and 100000 then "b:75K - 100K"
when creditlimit between 100000 and 150000 then "c: 100k -150K"
when creditlimit > 150000 then "d: More than 150k"
else "other" end as creditlimitgroup,
sum(salesvalue) as sales
from sales_cte
Group by ordernumber,customernumber,creditlimit,creditlimitgroup;

-- Can i have a view showing customers sales and include a column which show the difference value from their previous sales?
-- i want to see if new customers who make their first purchase are likely to spend more


with maincte as
(select ordernumber,orderdate,customernumber,sum(salesvalue) as salesvalue
from
(Select t1.ordernumber,orderdate,customernumber,productcode,quantityordered * priceeach as salesValue
from orders as t1
inner join orderdetails as t2
on t1.ordernumber=t2.ordernumber) main
group by ordernumber,orderdate,customernumber),

sales_query as
(select t1.*,customername,row_number() over(partition by customername order by orderdate)as purchase_number,
lag(salesvalue) over(partition by customername order by orderdate)as prev_sales
from maincte as t1
inner join customers as t2
on t1.customernumber=t2.customernumber)

select *,salesvalue - prev_sales as diff_sales from sales_query
where prev_sales is not null;

--  office located of customers
select * from offices;

with cte as
(
select t1.ordernumber,t2.productcode,t2.quantityordered ,t2.priceeach,
quantityordered * priceeach as sales_val,t3.customername,t3.city as cust_city,
t3.country as cust_country,t4.productline,t6.city as off_city,t6.country as off_country
from orders as t1
inner join orderdetails as t2
on t1.ordernumber=t2.ordernumber
inner join customers as t3
on t1.customernumber=t3.customernumber
inner join products as t4
on t2.productcode=t4.productcode
inner join employees as t5
on t3.salesrepemployeenumber=t5.employeenumber
inner join offices as t6
on t5.officecode=t6.officecode
)
select ordernumber,cust_city,cust_country,productline,off_city,off_country,sum(sales_val) as sales_value
from cte
group by ordernumber,cust_city,cust_country,productline,off_city,off_country;

--  we have discovered that shipping is
-- delayed due to the weather and its possible they will take up to 3 days to arrive can you get me a list of affected orders?

select * from orders;
select *,
date_add(shippeddate,interval 3 day) as latest_arrival,
case when date_add(shippeddate,interval 3 day) >requireddate then 1 else 0 end as late
from orders
where (case when date_add(shippeddate,interval 3 day) >requireddate then 1 else 0 end)=1;






