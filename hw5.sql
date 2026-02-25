use mydb;

## task 1
SELECT 
    od.*,
    (SELECT 
            o.customer_id
        FROM
            orders AS o
        WHERE
            o.id = od.order_id) AS customer_id
FROM
    order_details AS od;
    
## task 2
SELECT 
    od.*
FROM
    order_details AS od
WHERE
    (od.order_id IN (SELECT 
            o.id
        FROM
            orders AS o
        WHERE
            o.shipper_id = 3));
            
## task 3
SELECT 
    order_id, AVG(quantity) AS avg_quantity
FROM
    (SELECT 
        order_id, quantity
    FROM
        order_details
    WHERE
        quantity > 10) AS filtered_orders
GROUP BY order_id;

## task4
WITH TempFilteredOrders AS (
  SELECT 
    order_id, 
    quantity 
  FROM 
    order_details 
  WHERE 
    quantity > 10
) 
SELECT 
  order_id, 
  AVG(quantity) AS avg_quantity 
FROM 
  TempFilteredOrders
GROUP BY 
  order_id;
