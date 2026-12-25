--Q1. Which 10 cities have the most restaurants?
select top 10 city,
count(res_id) total_restaurants,
average_cost_for_two
from restaurants
group by city
order  by total_restaurants desc


--list has both Nashik (644) and Nasik (83). It's the same city spelled two ways
update dbo.restaurants set city  ='Nashik' where city = 'Nasik'
select*
from dbo.restaurants
where city = 'Nashik'


--Q2. For those 10 cities, what are the average rating and average cost for two?
select
top 10 city,
round(avg(1.0*average_cost_for_two),0) avg_cost_for_two,
round(AVG(CASE WHEN rating_status = 'Rated' THEN aggregate_rating END),1) avg_ratings,
count(res_id) total_restaurants
from dbo.restaurants
group by city 
order  by total_restaurants desc



--Q3. What share of restaurants offers delivery in each of those 10 cities?
WITH top_cities AS (
    SELECT TOP 10
        city,
        COUNT(*) AS total_restaurants,
        CAST(100.0 * SUM(CASE WHEN has_delivery = 'Yes' THEN 1 ELSE 0 END)
             / COUNT(*) AS DECIMAL(5,2)) AS delivery_percent
    FROM dbo.restaurants
    GROUP BY city
    ORDER BY COUNT(*) DESC
)
SELECT * FROM top_cities
ORDER BY delivery_percent DESC,



--Q4. name the top 10,  top rated restaurants and their city name and ratings. 
select top 10 name,
city,
aggregate_rating
from restaurants
order by aggregate_rating desc




--Q5. What are the top 3 cuisines by customer votes in each of these cities: Bangalore, Mumbai, Pune, Chennai and New Delhi?
WITH ranked AS (
    SELECT  city,primary_cuisine, SUM(votes) AS total_votes,
        RANK() OVER (PARTITION BY city ORDER BY SUM(votes) DESC) AS cuisine_rank
    FROM dbo.restaurants
    WHERE city IN ('Bangalore', 'Mumbai', 'Pune', 'Chennai',  'New Delhi')
    GROUP BY city,primary_cuisine
)
SELECT * FROM ranked
WHERE cuisine_rank <= 3
ORDER BY city, cuisine_rank;


--Q6. Which restaurants are rated above their city's average? Show the top 20 in Indore.
WITH city_rating AS (
    SELECT city, round(AVG(aggregate_rating),1) AS city_avg
    FROM dbo.restaurants
    WHERE city = 'Indore'
    GROUP BY city
)
SELECT TOP 20 r.name, r.locality, r.aggregate_rating, c.city_avg, r.votes
FROM dbo.restaurants AS r
JOIN city_rating AS c ON  r.city = c.city
WHERE r.aggregate_rating > city_avg
ORDER BY city_avg desc; 

--Q7. How do ratings and votes differ across price tiers?
select 
price_range,
count(res_id) total_restaurants,
round(avg(aggregate_rating),1) average_ratings,
avg(votes) average_votes
from dbo.restaurants
group by price_range

--Q8. Which highly rated restaurants have few votes? These are "hidden gems".
select top 15
name,
city,
votes,
aggregate_rating
from dbo.restaurants
where votes between 50 and 200 and city = 'Indore'
order by aggregate_rating desc


--Q9. Which establishment types have the best ratings?
select 
establishment,
count(res_id) total_restaurants,
round(avg(aggregate_rating),1) average_rating
from dbo.restaurants
where rating_status  = 'Rated'
group by establishment
HAVING COUNT(res_id) >= 500
order by  avg(aggregate_rating) desc

