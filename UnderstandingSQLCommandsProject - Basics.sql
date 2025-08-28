/*
Q1: Who is the senior most employee based on job title?
Q2: Which countries have the most invoices?
Q3: What are top 3 values of total incoice
Q4: Which city has the best customers? We would like ot throw a promotional Music Festival in the city
we made the most money. Write a query that returns one city that has the highest sum of incoice totals.
Return both the cirt name & sum of all invoice totals. Return both the city name & sum of all incoice totals.
Q5: Who is the best customer? The customer who has spent the most money will be declared the best customer.
Write a query that return the person who has spent the most money.
*/

--Who is the senior most employee based on job title?
select * from employee
-- We can determine that by the level
Order by levels Desc
-- We can further isolate the highest position using the limit command
limit 1

--Q2: Which countries have the most invoices?

select billing_country, COUNT(*) AS count
from invoice
group by billing_country --Groups the results to where it's a unqie country per row
order by count desc

--Q3: What are top 3 values of total incoice

select * from invoice
order by total desc
limit 3

/*
Q4: Which city has the best customers? We would like ot throw a promotional Music Festival in the city
we made the most money. Write a query that returns one city that has the highest sum of incoice totals.
Return both the cirt name & sum of all invoice totals. Return both the city name & sum of all incoice totals.
*/

select SUM(total) as invoice_total, billing_city
from invoice
group by billing_city
order by invoice_total desc

/*
We can create a subquery to use to filer or join later on the aggregated results
SELECT billing_city, invoice_total
FROM(
	SELECT biling_city, SUM(total) as invoice_total
	FROM invoices
	GROUP BY billing_city
) as sub;
*/

/*
Q5: Who is the best customer? The customer who has spent the most money will be declared the best customer.
Write a query that return the person who has spent the most money.
*/

select customer.customer_id, customer.first_name, customer.last_name, SUM(invoice.total) as total
from customer
JOIN invoice ON customer.customer_id = invoice.customer_id --For each row in the custome table, look for rows in the invoice table with the same customer_id
GROUP BY customer.customer_id
ORDER BY  total DESC
limit 1