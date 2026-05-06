use project_shopping_trends;

select * from shopping_table;

SELECT COUNT(Customer_ID) as total_cust
FROM shopping_table;

SELECT COUNT(Customer_ID) FROM shopping_table;

SELECT COUNT(Customer_ID) 
FROM shopping_table
WHERE Gender = "Male";

SELECT COUNT(Customer_ID) AS Female_count
FROM shopping_table
WHERE Gender = "Female";

SELECT COUNT(Gender="Male") AS Subscribed
FROM shopping_table 
WHERE Subscription_Status ="No";



SELECT COUNT(Gender="Female") AS Subscribed
FROM shopping_table 
WHERE Subscription_Status ="No";

SELECT COUNT(Review_Rating) AS GOOD
FROM shopping_table
WHERE Review_Rating = "4.5";

SELECT COUNT(Review_Rating) AS GOOD
FROM shopping_table
WHERE Review_Rating = "4.4";

SELECT Customer_ID,Purchase_Amount_USD
FROM shopping_table
WHERE Purchase_Amount_USD > (SELECT MIN(Purchase_Amount_USD) FROM shopping_table);

SELECT 
    Customer_ID,
    Purchase_Amount_USD,
    (SELECT AVG(Purchase_Amount_USD) FROM shopping_table) AS Avg_Purchase
FROM shopping_table
WHERE Purchase_Amount_USD > (
    SELECT AVG(Purchase_Amount_USD) 
    FROM shopping_table
);

SELECT COUNT(Location) AS CITY_COUNT 
FROM shopping_table
WHERE Location = "Massachusetts" ;
