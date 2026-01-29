#Joins

use moviesdb;

#Inner Join it is used by default .It returns the rows that are common in both table
select movies.movie_id,title,budget,revenue,currency
from movies  #left table
join financials #right table
on movies.movie_id=financials.movie_id;

#It returns everything from left table + common from left and right table
select movies.movie_id,title,budget,revenue,currency
from movies  #left table
left join financials #right table
on movies.movie_id=financials.movie_id;

#It returns everything from right table +common from right table and left table
select movies.movie_id,title,budget,revenue,currency
from movies  #left table
right join financials #right table
on movies.movie_id=financials.movie_id;

#for full join
select movies.movie_id,title,budget,revenue,currency
from movies  #left table
left join financials #right table
on movies.movie_id=financials.movie_id
Union
select movies.movie_id,title,budget,revenue,currency
from movies  #left table
right join financials #right table
on movies.movie_id=financials.movie_id;
