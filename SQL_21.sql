
-- syntax: 
--   windows function
-- function() over(partition by column order by column)

to select entire table == > over()

-- q.1
-- avg mrp of all pro
select avg(mrp) as avg_mrp
from `e1.products`

select * from `e1.products` order by mrp desc

select 
  p.ProductID,
  p.ProductName,
  c.CategoryName,
  p.MRP
from `e1.products` as p
inner join `e1.categories` as c
on c.CategoryID = p.ProductID
where p.MRP > ( select avg(mrp) as avg_mrp
                from `e1.products`
              )
group by 
  p.ProductID,
  p.ProductName,
  c.CategoryName,
  p.MRP
order by p.mrp desc
select 
  p.ProductID,
  p.ProductName,
  c.CategoryName,
  p.MRP
from `e1.products` as p
inner join `e1.categories` as c
on c.CategoryID = p.ProductID
where p.MRP > ( select avg(mrp) as avg_mrp
                from `e1.products`
              )
order by p.mrp desc

-- 2.
select 
  w.WarehouseID,
  w.Warehouse,
  sum(i.Stock) as total_stock,
  avg(i.Stock) as avg_stock,
  case
    when sum(i.Stock)>= 5000 then "High Stock"
    when sum(i.Stock) >= 2500 then "Medium Stock"
    else "Low stock"
  end as stock_classification
from `e1.warehouses` as w
inner join `e1.inventory` as i
on i.WarehouseID = w.WarehouseID
group by 
  w.WarehouseID,
  w.Warehouse
order by total_stock desc

select 
  w.WarehouseID,
  w.Warehouse,
  sum(i.Stock) as total_stock,
  round(avg(i.Stock),2) as avg_stock,
  case
    when sum(i.Stock)>= 5000 then "High Stock"
    when sum(i.Stock) >= 2500 then "Medium Stock"
    else "Low stock"
  end as stock_classification
from `e1.warehouses` as w
inner join `e1.inventory` as i
on i.WarehouseID = w.WarehouseID
group by 
  w.WarehouseID,
  w.Warehouse
order by total_stock desc

-- 3.
select 
  c.CustomerID,
  c.Name,
  count(distinct o.OrderDate) as no_of_diff_order_dates,
  count(o.OrderID) as total_orders,
  sum(oi.Quantity)as totaL_qty
from `e1.customers` as c
inner join `e1.orders` as o
on c.CustomerID = o.CustomerID
inner join `e1.order_items` as oi
on o.OrderID = oi.OrderID
group by 
  c.CustomerID,
  c.Name
order by no_of_diff_order_dates desc

select 
  c.CustomerID,
  c.Name,
  count(distinct o.OrderDate) as no_of_diff_order_dates,
  count(o.OrderID) as total_orders,
  sum(oi.Quantity)as totaL_qty
from `e1.customers` as c
inner join `e1.orders` as o
on c.CustomerID = o.CustomerID
inner join `e1.order_items` as oi
on o.OrderID = oi.OrderID
group by 
  c.CustomerID,
  c.Name
having no_of_diff_order_dates >2
order by no_of_diff_order_dates desc
-- q.
select -- try again!!
  c.CategoryName,
  p.ProductID,
  p.ProductName,
  p.MRP
from `e1.products` as p
inner join `e1.categories` as c
on p.CategoryID = c.CategoryID
where p.MRP > (select 
                  max(p.MRP) as max_mrp
                from `e1.products` as p
                inner join `e1.categories` as c
                on c.CategoryID = p.CategoryID
) 
group by 
  c.CategoryID,
  c.CategoryName,
  p.ProductID,
  p.ProductName,
  p.MRP
order by c.CategoryName asc


select 
  c.CategoryID,
  c.CategoryName,
  max(p.MRP) as max_mrp
from `e1.products` as p
inner join `e1.categories` as c
on c.CategoryID = p.CategoryID
group by
  c.CategoryID,
  c.CategoryName
-- q.
select
  ProductID,
  sum(Total) as total_sales
from `e1.order_items`
group by ProductID

-- q.
select 
  OrderID,
  sum(total) as total_sales
from `e1.order_items`
group by OrderID
-- new concept

select
  ProductID,
  OrderID,
  total,
  sum(total) over(partition by ProductID) as product_total_sales
from `e1.order_items`

-- q.
select
  ProductID,
  SellingPrice,
  avg(SellingPrice) over(partition by ProductID) as avg_sp_product
from `e1.order_items`

.3

select
  ProductID,
  OrderID,
  count(OrderID) over(partition by ProductID) as no_orderitem_prd
from `e1.order_items`

select
  ProductID,
  OrderID,
  Total,
  sum(Total) over(partition by ProductID,OrderID,OrderItemID)
from `e1.order_items`

select
  OrderID,
  ProductID,
  Total,
  sum(total) over() as overall_sales
from `e1.order_items`

q. what is the contribution of O003 in total company sales?

select 
  OrderID,
  ProductID,
  Total,
  overall_sales,
  (Total)*100/overall_sales as contribution_of_prd
from (select
  OrderID,
  ProductID,
  Total,
  sum(total) over() as overall_sales
  from `e1.order_items`
)

Display every order-item record and assign a row number based on 
Total, from highest to lowest. 
---new concept row_number()
select 
  OrderID, 
  ProductID, 
  Total, 
  row_number() over(order by total desc) as row_num 
from `e1.order_items` 
