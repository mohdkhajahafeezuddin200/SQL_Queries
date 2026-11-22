select
  CustomerID,
  Gender,
  case
    when Gender="F" then "female"
    when Gender="M"then "male"
  end as gender_customers
from `e1.customers` as c
-- pending que

select
  o.OrderID,
  o.OrderDate,
  c.Name,
  sum(oi.total) as total_per_order,
  case
    when sum(oi.total)>= 50000 then "High value"
    when sum(oi.total)>=20000 and sum(oi.total)<50000 then "Medium value"
    when sum(oi.total)< 20000 then "Low value"
  end as order_category
from `e1.orders` as o
inner join `e1.order_items` as oi
  on o.OrderID = oi.OrderID
inner join `e1.customers` as c
  on o.CustomerID = c.CustomerID
group by
  o.OrderID,  
  o.OrderDate,
  c.Name
order by total_per_order desc

-- mentose zindagi
select distinct(order_category)
from (select
  o.OrderID,
  o.OrderDate,
  c.Name,
  sum(oi.total) as total_per_order,
  case
    when sum(oi.total)>= 50000 then "High value"
    when sum(oi.total)>=20000 and sum(oi.total)<50000 then "Medium value"
    when sum(oi.total)< 20000 then "Low value"
  end as order_category
from `e1.orders` as o
inner join `e1.order_items` as oi
  on o.OrderID = oi.OrderID
inner join `e1.customers` as c
  on o.CustomerID = c.CustomerID
group by
  o.OrderID,  
  o.OrderDate,
  c.Name
order by total_per_order desc
)

select
  o.OrderID,
  o.OrderDate,
  c.Name,
  sum(oi.total) as total_per_order,
  case
    when sum(oi.total)>= 50000 then "High value"
    when sum(oi.total)>=20000  then "Medium value"
    else "Low value"
  end as order_category
from `e1.orders` as o
inner join `e1.order_items` as oi
  on o.OrderID = oi.OrderID
inner join `e1.customers` as c
  on o.CustomerID = c.CustomerID
group by
  o.OrderID,  
  o.OrderDate,
  c.Name
order by total_per_order desc

-- counting no.of low values and med_value

select
  distinct(order_category),
  count(*) as count_category
from (select
  o.OrderID,
  o.OrderDate,
  c.Name,
  sum(oi.total) as total_per_order,
  case
    when sum(oi.total)>= 50000 then "High value"
    when sum(oi.total)>=20000 and sum(oi.total)<50000 then "Medium value"
    when sum(oi.total)< 20000 then "Low value"
  end as order_category
from `e1.orders` as o
inner join `e1.order_items` as oi
  on o.OrderID = oi.OrderID
inner join `e1.customers` as c
  on o.CustomerID = c.CustomerID
group by
  o.OrderID,  
  o.OrderDate,
  c.Name
order by total_per_order desc)
group by order_category


-- this is hardest question
select
  c.CategoryID,
  c.CategoryName,
  count(distinct p.ProductID) as no_of_products,
  count(distinct oi.ProductID) as no_of_different_prd_sold,
  sum(oi.Quantity) as qty_sold,
  sum(oi.total) as total_sales,
  avg(oi.SellingPrice) as avg_sp
from `e1.categories` as c
inner join `e1.products` as p
  on c.CategoryID = p.CategoryID
inner join `e1.order_items` as oi
  on p.ProductID = oi.ProductID
where oi.SellingPrice > 1000
group by 
  c.CategoryID,
  c.CategoryName
having total_sales > 50000
order by total_sales desc

select
  c.CategoryID,
  c.CategoryName,
  count(distinct p.ProductID) as no_of_products,
  count(distinct oi.ProductID) as no_of_different_prd_sold,
  sum(oi.Quantity) as qty_sold,
  sum(oi.total) as total_sales,
  round(avg(oi.SellingPrice),2) as avg_sp
from `e1.categories` as c
inner join `e1.products` as p
  on c.CategoryID = p.CategoryID
inner join `e1.order_items` as oi
  on p.ProductID = oi.ProductID
where oi.SellingPrice > 1000
group by 
  c.CategoryID,
  c.CategoryName
having total_sales > 5000
order by total_sales desc

select *
from `e1.products`


-- q.
select
  p.ProductID,
  p.ProductName,
  c.CategoryName,
  p.MRP,
  p.SellingPrice,
  (p.MRP - p.SellingPrice)*100/p.MRP as discount_percentage,
  sum(oi.total) as total_sales
from `e1.products` as p
inner join `e1.categories` as c
on p.CategoryID = c.CategoryID
inner join `e1.order_items` as oi
on p.ProductID = oi.ProductID
where p.MRP > 15000
group by
  p.ProductID,
  p.ProductName,
  c.CategoryName,
  p.MRP,
  p.SellingPrice
having discount_percentage>20 and total_sales > 75000
order by discount_percentage desc

-- derived field = (mrp-sp)*100/sp => discount %

select
  p.ProductID,
  p.ProductName,
  c.CategoryName,
  p.MRP,
  p.SellingPrice,
  (p.MRP - p.SellingPrice)*100/p.MRP as discount_percentage,
  sum(oi.total) as total_sales
from `e1.products` as p
inner join `e1.categories` as c
on p.CategoryID = c.CategoryID
inner join `e1.order_items` as oi
on p.ProductID = oi.ProductID
where p.MRP > 1500
group by
  p.ProductID,
  p.ProductName,
  c.CategoryName,
  p.MRP,
  p.SellingPrice
having discount_percentage>20 and total_sales > 7500
order by discount_percentage desc


