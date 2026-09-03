select * from Sales.SalesOrderHeader
select * from Sales.SalesTerritory

---Creating a view that has queries that show executive sales

create view Sales_summary
as
select
	s.SalesOrderID,
	s.OrderDate,
	YEAR(s.OrderDate) as Order_year,
	MONTH(s.OrderDate) as Order_month,
	s.CustomerID,

	case 
	when s.OnlineOrderFlag = 1 then 'Online_order' --setting the sales channel based on the onlineorderflag
	else 'Store_sale'--(offline store purchase)
	end as Saleschannel,
	
	t.Name as Territory_name,
	t.Region as Sales_Region,
	s.SubTotal as Netrevenue,
	s.TaxAMt as Tax,
	s.Freight,
	s.TotalDue as Gross_revenue

from Sales.SalesOrderHeader as s
inner join Sales.SalesTerritory as t on s.TerritoryID = t.TerritoryID -- inner join on salesorderheader and salesterritory table which gives matching rsults from both the table

select  * from Sales_summary;

--- Eg: Querying year over year  sales channel performance using the view created

select
ss.Order_year,
ss.Saleschannel,
sum(ss.Netrevenue) as Total_revenue,
Count(ss.SalesOrderID) as Number_of_sales
from Sales_summary as ss
group by ss.Order_year,ss.Saleschannel
order by ss.Order_year desc,ss.Saleschannel;


---RFM analysis: (customer segmentation,rfm score calculation)

create view rfm_segmentation 
as 
with customer_rfm as (
select
s.CustomerID,
--
DATEDIFF(day, MAX(s.OrderDate), (select MAX(OrderDate) from Sales.SalesOrderHeader)) AS raw_recency, -- using the datediff function to get the difference b/w the  order date and the max  order date of the dataset 
--
COUNT(s.SalesOrderID) as raw_frequency, -- number of times ordered
--
SUM(h.SubTotal) as raw_monetary-- currency value of the sales
from Sales_summary as s
inner  join Sales.SalesOrderHeader as h on s.CustomerID = h.CustomerID
group by s.CustomerID
),
rfm_score as (
select
c.CustomerID,
c.raw_recency,
c.raw_frequency,
c.raw_monetary,
ntile(5) over (order by c.raw_recency desc) as r_score,-- using the ntile function which is set from 1 to 5 to give values to the descending ordered recency(most recent - 5, least recent -1)
ntile(5) over (order by c.raw_frequency desc) as f_score, -- same for both frequency and monetary 
ntile(5) over (order by c.raw_monetary desc) as m_score
from customer_rfm as c)
select 
r.CustomerID,
r.raw_recency as Days_since_lastorder,
r.raw_frequency as Frequency_of_visits,
r.raw_monetary as monetary_value,
(r.r_score + r.f_score + r.m_score)/3.0 as  avg_rfm_score, ---taking avg of r f and m scores by 3.0(no of values)
case
when r_score >= 4 and f_score >= 4 and m_score >= 4 then 'Champions/most valuable' -- assigning the status label using the case function
when r_score >=3 and f_score >= 3 and m_score >= 1 then 'Active buyers'
when r_score <=2 and  f_score >= 3 and m_score >=3 then 'At risk/ slipping away'
when r_score <= 1 then 'Lost'
else 'new customers'
end as customer_segment-- the labels are given into seperate column
from rfm_score as r

---eg:

select * from rfm_segmentation as s
where s.customer_segment like 'At%'

-----------
create view churned__reason
as
select 
r.CustomerID,
h.SalesOrderID,
p.ProductID,
p.Name as Product_name,
c.Name as Prodcut_category,
d.LineTotal,
d.OrderQty,
datediff(day,h.DueDate,h.ShipDate) as Days_delayed -- finding the date difference in terms of no of days between the due date(date that was supposed to be shipped) and the actual shipped date to check the delay
from rfm_segmentation as r
inner join sales.SalesOrderHeader as h on r.CustomerID = h.CustomerID
inner join Sales.SalesOrderDetail as d on h.SalesOrderID = d.SalesOrderID
inner join Production.Product as p  on d.ProductID = p.ProductID
inner join Production.ProductSubcategory as sb on sb.ProductSubcategoryID = p.ProductSubcategoryID
inner join Production.ProductCategory as c on sb.ProductCategoryID = c.ProductCategoryID
where r.customer_segment like 'lost';---- only need churned customers so that we can analyse what products are causing the churn and the revenue lost
--so that the defects  of the products can be rectified to prevent future churn

select * from churned__reason;

select top 10 
r.Prodcut_category,
r.Product_name,
count(distinct r.CustomerID) as Affected_customers,
sum(r.OrderQty) as Total_order_qty,
ROUND(sum(r.LineTotal),2) as Revenue_lost,
avg(r.Days_delayed)as days_delayed_past_duedate
from churned__reason as r
group by r.Prodcut_category,r.Product_name
order by Revenue_lost desc;



