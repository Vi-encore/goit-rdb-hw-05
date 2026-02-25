# Homework 5 for Neoversity

## Тема 5. Вкладені запити. Повторне використання коду

## Опис домашнього завдання:

У рамках цього домашнього завдання ви отримаєте можливість застосувати вкладені SQL запити, що є важливою складовою вивчення реляційних баз даних. Використання вкладених запитів в SQL є потужним інструментом для вибірки та обробки даних з різних таблиць, дозволяючи розв’язувати складні завдання та оптимізувати роботу з базами даних.

### Завдання 1

Напишіть SQL запит, який буде відображати таблицю order_details та поле customer_id з таблиці orders відповідно для кожного поля запису з таблиці order_details.
Це має бути зроблено за допомогою вкладеного запиту в операторі SELECT.

```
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
```

![task 1](p1_subquery_select.png)

### Завдання 2

Напишіть SQL запит, який буде відображати таблицю order_details. Відфільтруйте результати так, щоб відповідний запис із таблиці orders виконував умову shipper_id=3.
Це має бути зроблено за допомогою вкладеного запиту в операторі WHERE.

```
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
```

![task 2](p2_subquerry_where.png)

### Завдання 3

Напишіть SQL запит, вкладений в операторі FROM, який буде обирати рядки з умовою quantity>10 з таблиці order_details. Для отриманих даних знайдіть середнє значення поля quantity — групувати слід за order_id.

```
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
```

![task 3](p3_subquerry_from.png)

### Завдання 4

Розв’яжіть завдання 3, використовуючи оператор WITH для створення тимчасової таблиці temp. Якщо ваша версія MySQL більш рання, ніж 8.0, створіть цей запит за аналогією до того, як це зроблено в конспекті.

```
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
```

![task 4](p4_subquerry_with.png)

### Завдання 5

Створіть функцію з двома параметрами, яка буде ділити перший параметр на другий. Обидва параметри та значення, що повертається, повинні мати тип FLOAT.
Використайте конструкцію DROP FUNCTION IF EXISTS. Застосуйте функцію до атрибута quantity таблиці order_details . Другим параметром може бути довільне число на ваш розсуд.

```
DROP FUNCTION IF EXISTS divide_floats;
DELIMITER //

CREATE FUNCTION divide_floats(input_num_1 FLOAT, input_num_2 FLOAT)
RETURNS FLOAT
DETERMINISTIC
NO SQL
BEGIN
DECLARE result FLOAT;
SET result = input_num_1 / input_num_2;
RETURN result ;
 END // DELIMITER ;

SELECT
    id,
    order_id,
    quantity,
    DIVIDE_FLOATS(quantity, 2) AS divided_quntity
FROM
    order_details;
```

![task 5](p5_function.png)
