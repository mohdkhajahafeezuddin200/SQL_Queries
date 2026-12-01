--NEW CONCEPT
  ex:
| Product | Sales | 
| ------- | ----: | 
| P001    | 10000 | 
| P002    |  9000 | 
| P003    |  9000 | 
| P004    |  7000 | 
 
row_number() --> 
p1->1 
p2->2 
p3->3 
p4->4 
 
rank() 
p1 -> 1 
p2 -> 2 
p3 -> 2 
p4 -> 4 
 
dense_rank() 
p1 -> 1 
p2 -> 2 
p3 -> 2 
p4 -> 3 

For every product, assign a row number to its order-item records 
based on sales from highest to lowest. 

-- CTE -> common table expression

with product_sales as (
  select
    ProductID,
    sum(total) as total_sales
  from `e1.order_items`
  group by ProductID
)
-- rank()
select
  productid,
  product_sales.total_sales
  rank() over(order by total_sales desc) as sales_rank
from product_sales

---dense_rank()
with product_sales as (
  select
    ProductID,
    sum(total) as total_sales
  from `e1.order_items`
  group by ProductID
)

select
  productID,
  total_sales,
  dense_rank() over(order by total_sales desc) as sales_rank
from product_sales

select
  CustomerID,
  coalesce(count(OrderID) over(partition by CustomerID) ,0) as no_of_orders
from `e1.orders`
-- q.
select
  o.CustomerID,
  coalesce(count(o.OrderID) over(partition by c.CustomerID),0) as no_of_orders
from `e1.orders` as o
right join `e1.customers` as c
on c.CustomerID = o.CustomerID
order by no_of_orders desc

select
  o.CustomerID,
  coalesce(count(o.OrderID) over(partition by c.CustomerID),0) as no_of_orders
from `e1.orders` as o
right join `e1.customers` as c
on c.CustomerID = o.CustomerID
having no_of_orders

-- q.
select
  c.Name,
  p.ProductName,
  cat.CategoryName,
  oi.Quantity,
  oi.SellingPrice,
  oi.Total
from `e1.orders` as o
inner join `e1.customers` as c
  on c.CustomerID = o.CustomerID
inner join `e1.order_items` as oi
  on o.OrderID = oi.OrderID
inner join `e1.products` as p
  on p.ProductID = oi.productID
inner join `e1.categories` as cat
  on cat.CategoryID = p.CategoryID
group by
  o.OrderID,
  c.Name,
  p.ProductName,
  cat.CategoryName,
  oi.Quantity,
  oi.SellingPrice,
  oi.Total

-- sales per categoryID and SupplierID basis
select
  c.Name,
  p.ProductName,
  cat.CategoryName,
  oi.Quantity,
  oi.SellingPrice,
  sum(oi.Total) over(partition by cat.CategoryID, s.supplierID) as sales_perCat_Suppliers
from `e1.orders` as o
inner join `e1.customers` as c
  on c.CustomerID = o.CustomerID
inner join `e1.order_items` as oi
  on o.OrderID = oi.OrderID
inner join `e1.products` as p
  on p.ProductID = oi.productID
inner join `e1.categories` as cat
  on cat.CategoryID = p.CategoryID
inner join `e1.suppliers` as s
  on s.supplierID = p.SupplierID
--

select
  c.CategoryID,
  s.supplierID,
  sum(oi.Total) over(partition by c.CategoryID ,s.supplierID) as sales_per_cat_suppliers
from `e1.categories` as c
inner join `e1.products` as p
  on c.CategoryID = p.CategoryID
inner join `e1.suppliers` as s
  on s.supplierID = p.SupplierID
inner join `e1.order_items` as oi
  on oi.ProductID = p.ProductID
--

select
  c.Name,
  count(distinct p.ProductID) as different_products_purchased
from `e1.customers` as c
inner join `e1.orders` as o
on o.CustomerID = c.CustomerID
inner join `e1.order_items` as oi
on oi.orderID = o.OrderID
inner join `e1.products` as p
on p.ProductID = oi.ProductID
group by c.Name
order by different_products_purchased desc
--
select
  c.CategoryID,
  c.CategoryName,
  sum(oi.total) as total_sales,
  count(distinct p.ProductID) as no_of_diff_prds
from `e1.products` as p
inner join `e1.categories` as c
  on c.CategoryID = p.CategoryID
inner join `e1.order_items` as oi
  on p.ProductID= oi.ProductID
group by 
  c.CategoryID,
  c.CategoryName
having total_sales > 100000
order by total_sales desc
---

select
  c.CustomerID,
  c.Name,
  c.City,
  sum(oi.Total) as total_amt_spent
from `e1.customers` as c
inner join `e1.orders` as o
  on o.CustomerID = c.CustomerID
inner join `e1.order_items` as oi
  on o.OrderID = oi.OrderID
group by 
  c.CustomerID,
  c.Name,
  c.City
having total_amt_spent > 50000
order by total_amt_spent desc
-----

select 
  s.supplierID,
  s.suppliername,
  count(p.ProductID) as no_of_prd_supplied,
  sum(oi.Total) as total_sales,
from `e1.suppliers` as s
inner join `e1.products` as p
on p.SupplierID = s.supplierID
inner join `e1.order_items` as oi
on oi.ProductID = p.ProductID 
group by
  s.supplierID,
  s.suppliername
having total_sales > 200000
order by total_sales desc
