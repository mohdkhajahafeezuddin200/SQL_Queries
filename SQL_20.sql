
select
  w.WarehouseID,
  w.Warehouse,
  count(i.WarehouseID) as noOfInventory,
  sum(i.Stock) as total_stock,
  round(avg(i.Stock),3) as avg_stock,
  max(i.Stock) as max_stock
from `e1.warehouses` as w
inner join `e1.inventory` as i
on w.WarehouseID = i.WarehouseID
group by
  w.WarehouseID,
  w.Warehouse
having avg_stock > 100
order by total_stock desc

-- q.2 is left   


-- q.3
select
  s.suppliername,
  count(distinct p.ProductID) as no_of_products,
  round(avg(p.MRP) , 2) as avg_mrp,
  max(p.MRP) as max_mrp,
  min(p.MRP) as min_mrp,
  case
    when avg(p.MRP) >=30000 then "Premium supplier"
    when avg(p.MRP) >= 15000 then "Mid range supplier"
    else "Budget supplier"
  end as supplier_category
from `e1.suppliers` as s
inner join `e1.products` as p
on s.supplierID = p.SupplierID
group by s.suppliername
order by avg_mrp desc

select * from `e1.customers`
-- q.4
select
  c.CustomerID,
  c.name,
  count(distinct p.CategoryID) as no_of_differnet_category,
  sum(oi.Quantity) as total_qty,
  sum(oi.total) as totaL_sales
from `e1.customers` as c
inner join `e1.orders` as o
  on c.CustomerID = o.CustomerID
inner join `e1.order_items` as oi
  on oi.OrderID = o.OrderID
inner join `e1.products` as p
  on p.ProductID = oi.ProductID
group by 
  c.CustomerID,
  c.name
having no_of_differnet_category >= 3
order by no_of_differnet_category desc

select *  from `e1.payments`

-- q.5 --> pending do it!!!
select
  c.CustomerID,
  c.Name,
  count(p.OrderID) as noOfOrdersFailed,
  sum(p.Amount) as total_amt
from `e1.payments` as p
inner join `e1.orders` as o
on o.OrderID = p.OrderID
inner join `e1.customers` as c
on c.CustomerID = o.CustomerID
where p.Status = "Failed"
group by 
  c.CustomerID,
  c.Name
order by noOfOrdersFailed desc
