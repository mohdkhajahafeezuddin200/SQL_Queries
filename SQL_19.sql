-- hw
select *
from `e1.employees`

alter table `e1.employees`
rename column Name to EmployeeName

select
  e.EmployeeID,
  e.EmployeeName,
  e.Department,
  count(o.OrderID) as orders_handled,
  sum(oi.total) as total_sales
from `e1.employees` as e
inner join `e1.orders` as o
on o.EmployeeID = e.EmployeeID
inner join `e1.order_items` as oi
on o.OrderID = oi.OrderID
group by
  e.EmployeeID,
  e.EmployeeName,
  e.Department
having orders_handled>= 5 and total_sales > 50000
order by total_sales desc

select
  e.EmployeeID,
  e.EmployeeName,
  e.Department,
  count(o.OrderID) as orders_handled,
  case
    when total_sales > 50000 then 
  end as no_of_orders
  sum(oi.total) as total_sales
from `e1.employees` as e
inner join `e1.orders` as o
on o.EmployeeID = e.EmployeeID
inner join `e1.order_items` as oi
on o.OrderID = oi.OrderID
group by
  e.EmployeeID,
  e.EmployeeName,
  e.Department
having orders_handled>= 5 
order by total_sales desc

select
  o.OrderID,
  sum(oi.total) as total_order_value
from `e1.orders`as o
left join `e1.order_items` as oi
on o.OrderID = oi.OrderID
group by o.OrderID

--new table

(select
  OrderID,
  sum(total) as total_order_value
from `e1.order_items`
group by OrderID) as OrderTotal

select
  e.EmployeeID,
  e.EmployeeName,
  e.Department,
  count(distinct o.OrderID) as orders_handled,
  count(
  distinct case
    when OrderTotal.total_order_value > 50000 then o.OrderID
    end
  )  as no_of_orders,
  sum(OrderTotal.total_order_value) as total_sales
from `e1.employees` as e
inner join `e1.orders` as o
on o.EmployeeID = e.EmployeeID
inner join (select
  OrderID,
  sum(total) as total_order_value
from `e1.order_items`
group by OrderID) as OrderTotal
on o.OrderID = OrderTotal.OrderID
group by
  e.EmployeeID,
  e.EmployeeName,
  e.Department,
  OrderTotal.total_order_value
having orders_handled>= 5 
order by total_sales desc

-- q
select
  e.EmployeeID,
  e.EmployeeName,
  e.Department,
  count(distinct o.OrderID) as order_handled,
  count(distinct c.CustomerID) as customer_served
from `e1.employees` as e
inner join `e1.orders` as o
  on o.EmployeeID = e.EmployeeID
inner join `e1.customers` as c
  on c.CustomerID = o.CustomerID
group by
  e.EmployeeID,
  e.EmployeeName,
  e.Department
having order_handled >5
order by order_handled desc

select
  e.EmployeeID,
  e.EmployeeName,
  e.Department,
  count(distinct o.OrderID) as order_handled,
  count(distinct o.CustomerID) as customer_served
from `e1.employees` as e
inner join `e1.orders` as o
  on o.EmployeeID = e.EmployeeID
group by
  e.EmployeeID,
  e.EmployeeName,
  e.Department
having order_handled >5
order by order_handled desc

-- q.
select distinct city from `e1.customers`

select
  c.City,
  count(distinct c.CustomerID) as no_of_customers,
  count(distinct o.OrderID) as no_of_orders,
  sum(oi.Total) as total_sales,
  avg(oi.Total) as avg_sale
from `e1.customers` as c
inner join `e1.orders` as o
on o.CustomerID = c.CustomerID
inner join `e1.order_items` as oi
on o.OrderID = oi.OrderID
group by c.City
order by total_sales desc

select
  c.City,
  count(distinct c.CustomerID) as no_of_customers,
  count(distinct o.OrderID) as no_of_orders,
  sum(oi.Total) as total_sales,
  avg(oi.Total) as avg_sale
from `e1.customers` as c
inner join `e1.orders` as o
on o.CustomerID = c.CustomerID
inner join `e1.order_items` as oi
on o.OrderID = oi.OrderID
group by c.City
having total_sales > 300000
order by total_sales desc

select 
  p.ProductID,
  count(distinct o.OrderID) as prd_sold
from `e1.products` as p
inner join `e1.order_items` as o
  on p.ProductID = o.ProductID
group by p.ProductID
-- q.
select
  p.ProductID,
  p.ProductName,
  count(distinct oi.ProductID) as no_of_orders,
  sum(oi.Quantity) as qty_sold,
  avg(oi.SellingPrice) as avg_sp
from `e1.products` as p
inner join `e1.order_items` as oi
on p.ProductID = oi.ProductID
group by
  p.ProductID,
  p.ProductName
having avg_sp > 15000
order by avg_sp desc

-- q.
select
  c.CategoryID,
  count(distinct p.ProductID) as no_of_products,
  max(p.MRP) as max_mrp,
  min(p.MRP) as min_mrp,
  (max(MRP) - min(mrp)) as difference_amt
from `e1.categories` as c
inner join `e1.products` as p
on c.CategoryID = p.CategoryID
group by c.CategoryID
-- having difference_amt > 10000

select
  c.CategoryID,
  count(distinct p.ProductID) as no_of_products,
  max(p.MRP) as max_mrp,
  min(p.MRP) as min_mrp,
  (max(MRP) - min(mrp)) as difference_amt
from `e1.categories` as c
inner join `e1.products` as p
on c.CategoryID = p.CategoryID
group by c.CategoryID
having difference_amt > 1000

select distinct status
from `e1.payments`

-- q.
select 
  p.Method,
  count(distinct p.PaymentID)as no_of_transcation,
  sum(p.Amount) as total_amt,
  avg(p.Amount) as avg_amt,
  max(p.Amount) as max_amt
from `e1.payments` as p
group by p.Method
having  no_of_transcation> 10
order by avg_amt desc

select 
  p.Method,
  count(distinct p.PaymentID)as no_of_transcation,
  sum(p.Amount) as total_amt,
  avg(p.Amount) as avg_amt,
  max(p.Amount) as max_amt
from `e1.payments` as p
where p.Status = "Success"
group by p.Method
having  no_of_transcation> 10
order by avg_amt desc

-- adv. q
select
  p.ProductID,
  p.ProductName,
  c.CategoryName,
  sum(oi.Quantity) as total_qty,
  sum(oi.Total) as total_sales
from `e1.products` as p
inner join `e1.order_items` as oi
  on p.ProductID = oi.ProductID
inner join `e1.categories` as c
  on c.CategoryID = p.CategoryID
group by 
  p.ProductID,
  p.ProductName,
  c.CategoryName
order by total_qty desc
limit 15
-- q.\
select
  w.WarehouseID,
  w.Warehouse,
  count(i.WarehouseID) as no_of_inventories,
  sum(i.Stock) as totaL_stock,
  avg(i.Stock) as avg_stock,
  max(i.Stock) as max_record
from `e1.warehouses` as w
inner join `e1.inventory` as i
on w.WarehouseID = i.WarehouseID
group by
  w.WarehouseID,
  w.Warehouse
having avg_stock > 100
order by totaL_stock desc
select
  w.WarehouseID,
  w.Warehouse,
  count(i.WarehouseID) as no_of_inventories,
  sum(i.Stock) as totaL_stock,
  round(avg(i.Stock),2) as avg_stock,
  max(i.Stock) as max_record
from `e1.warehouses` as w
inner join `e1.inventory` as i
on w.WarehouseID = i.WarehouseID
group by
  w.WarehouseID,
  w.Warehouse
having avg_stock > 100
order by totaL_stock desc
