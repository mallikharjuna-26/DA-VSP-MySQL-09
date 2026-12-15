
USE DA9;
-- Q1. Find products priced higher than ALL products in the 'Furniture' category.
SELECT PRODUCT_NAME,PRICE
FROM PRODUCTS
WHERE PRICE>ALL(SELECT PRICE FROM PRODUCTS WHERE CATEGORY='FURNITURE');

-- Q4. Find orders with an amount greater than ALL orders placed for 'Furniture' category products.
SELECT ORDER_ID,AMOUNT
FROM ORDERS WHERE AMOUNT>ALL(SELECT AMOUNT FROM ORDERS WHERE PRODUCT_ID IN
                     (SELECT PRODUCT_ID FROM PRODUCTS WHERE CATEGORY='FURNITURE')); -- 3,4,6


-- Q1. Find the name(s) of the customer(s) who ordered the most expensive product.
SELECT CUSTOMER_NAME FROM CUSTOMERS
WHERE CUSTOMER_ID IN(
SELECT CUSTOMER_ID FROM ORDERS
      WHERE PRODUCT_ID=(SELECT PRODUCT_ID FROM PRODUCTS WHERE PRICE=(SELECT MAX(PRICE)FROM PRODUCTS)));
      
      -- Q2. Find the category of the product bought in the highest-amount order.
      SELECT CATEGORY FROM PRODUCTS
      WHERE PRODUCT_ID=(SELECT PRODUCT_ID FROM ORDERS WHERE AMOUNT=(SELECT MAX(AMOUNT)FROM ORDERS));
      -- Q3. Find the city (or cities) of the customer(s) who bought the cheapest product.
      
-- Find the names of customers who live in the same city as the customer who placed the highest-amount order.
SELECT CUSTOMER_NAME FROM CUSTOMERS
    WHERE CITY=(SELECT CITY FROM CUSTOMERS WHERE CUSTOMER_ID=(
                                     SELECT CUSTOMER_ID FROM ORDERS WHERE AMOUNT=(
                                                                          SELECT MAX(AMOUNT)FROM ORDERS)));
                                                                          
		-- Q1. Find customers who have placed more than one order.
        SELECT CUSTOMER_NAME FROM CUSTOMERS c
        WHERE(SELECT COUNT(*)FROM ORDERS O WHERE O.CUSTOMER_ID=C.CUSTOMER_ID)>1;
        
        -- Q2. Find the highest-amount order placed by each customer.
        SELECT O1.ORDER_ID,O1.CUSTOMER_ID,O1.AMOUNT
        FROM ORDERS O1
        WHERE O1.AMOUNT=(
        SELECT MAX(O2.AMOUNT)FROM ORDERS O2
        WHERE O2.CUSTOMER_ID=O1.CUSTOMER_ID
	);
    
    SELECT CUSTOMER_NAME FROM CUSTOMERS C WHERE NOT EXISTS(SELECT 1 FROM ORDERS O WHERE O.CUSTOMER_ID=C.CUSTOMER_ID);
    