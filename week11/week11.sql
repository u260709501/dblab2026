use movie_db;

select * from denormalized;

load data
infile "C:/Users/emre-/MySQL/denormalized.csv"
into table denormalized
columns terminated by ";"
lines terminated by "\r\n";

show variables like "secure_file_priv";

select * from denormalized;
select distinct movie_id, title, ranking, rating, year, votes, duration, oscars, budget
from denormalized;

insert into movies (movie_id, title, ranking, rating, year, votes, duration, oscars, budget)
select distinct movie_id, title, ranking, rating, year, votes, duration, oscars, budget
from denormalized;

select * from movies;
