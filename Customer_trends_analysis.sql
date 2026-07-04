-- what i sthe revenue genrated male vs female 
select gender, sum(purchase_amount) as revenue
from customer
group by gender;

-- which customer used discount but still spent more then the average purchase amount
select customer_id, purchase_amount
from customer
where discount_applied ="yes" and purchase_amount>=(select avg(purchase_amount) from customer);


-- which are the top 5 products with highest review rating 

Select item_purchased, round(avg(review_rating),2) as "average product rating" 
from customer
group by item_purchased
order by avg(review_rating) desc
limit 5;

-- compare average purchase price between standard and express shipping
select shipping_type, round(avg(purchase_amount),3) as "average purchase price" 
from customer
where shipping_type in ("Express","Standard")
group by shipping_type;

-- Do subscribed customers spend more? Compare average spend and total revenue 
-- between subscribers and non-subscribers.
select subscription_status, 
count(customer_id) as "total customers",
round(avg(purchase_amount),3) as average_amount_spend,
round(sum(purchase_amount),3) as total_amount_spend 
from customer
group by subscription_status
order by total_amount_spend;

-- Q6. Which 5 products have the highest percentage of purchases with discounts applied?

select item_purchased,
round(sum(case when discount_applied="yes" then 1 else 0 end)/count(*) *100,3 ) as discount_rate
from customer
group by item_purchased
order by discount_rate desc
limit 5;


-- Segment customers into New, Returning, and Loyal based on their total 
-- number of previous purchases, and show the count of each segment. 
with customer_type as(
select customer_id , previous_purchases,
case 
	when previous_purchases = 1 then "new"
	when previous_purchases between 2 and 10 then "returning" 
	else "loyal"
	end as customer_segment
from customer
)
select customer_segment , count(*) as "number_of_customers"
from customer_type
group by customer_segment;

-- What are the top 3 most purchased products within each category? -- 

with item_counts as (
select count(customer_id) as total_orders,
item_purchased,
category,
row_number() over(partition by category order by count(customer_id) desc) as item_rank
from customer
group by item_purchased,category
)
select category , item_rank , item_purchased,total_orders
from item_counts
where item_rank<=3;

-- Are customers who are repeat buyers (more than 5 previous purchases) also likely to subscribe?
select subscription_status, 
count(previous_purchases) as repeat_buyers
from customer
where previous_purchases>5
group by subscription_status;

-- Q10. What is the revenue contribution of each age group? 
select age_group, 
sum(purchase_amount) as total_revenue
from customer
group by age_group
order by total_revenue desc;


select * from customer;