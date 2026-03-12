
-- 1. Which station had the most trips starting from it in Feb 2019
SELECT b.start_station_name station_name, COUNT(*) station_count
FROM public.bikers b 
	WHERE start_date >= '2019-02-01'
	AND start_date < '2019-03-01'          -- filters with start date covering all trips that happened in February to the last milisecond of last day of February
GROUP BY 1
ORDER BY 2 DESC 
LIMIT 1 

-- 2. Which week was the busiest week for members and casual riders respectively?
SELECT * 
FROM (
SELECT 
	b.member_type member_type,                                                -- each member type & their count of trips 
	COUNT(*) members_count,
	DATE_TRUNC('week', start_date) week,                                      -- group date into weeks 
	RANK() OVER(PARTITION BY member_type ORDER BY COUNT(*) DESC) ranked       -- each member type (casual/members) grouped according to their trips numbers 
FROM public.bikers b
GROUP BY 1, 3 
)
WHERE ranked = 1 
ORDER BY members_count DESC   

SELECT * FROM public.weather
--3. How many days in Feb 2019 was the daily average temperature between 20 and 30 degrees?

-- (Filter to February 2019 ➡️ Group by day ➡️ Compute daily average temperature ➡️Filter days where the average is between 20 and 30 ➡️Count those days)
SELECT COUNT(days) number_of_days                              -- Count number of days from the filtered values
FROM (
SELECT 
	DATE_TRUNC('Day', time) days, 
	AVG(temperaturec) daily_avg_temp
FROM public.weather w 
	WHERE time >= '2019-02-01'                                 -- Filters the month of February days till last millisecond of the last day 
	AND time < '2019-03-01'   
GROUP BY 1
HAVING AVG(temperaturec) BETWEEN 20 AND 30                     -- Filter only days which we want 
)

-- 4. Generate a fact table with the following columns.
-- ○ Date,  ○ Hour of the day, ○ Whether the day is a weekend or not – Boolean field                                                           both tables 
-- ○ Average temperature for the hour, ○ Maximum millimeters of rain for the hour, ○ Max humidity for the day so far since midnight            weather table 
-- ○ The count of registered users (“Members”) using the service in that hour, ○ The total number of trips taken in the hour                   bikers table 

WITH number_one AS (                               -- Step1. Date, Hour of the day, Whether the day is a weekend or not (Boolean field) 
SELECT 
	DATE(w.time) date_day,                         -- gives Calendar date 
	DATE_TRUNC('Hour', w.time) hour_of_the_day,    -- gives the hour bucket (0-23hrs)
	CASE 
		WHEN EXTRACT(DOW FROM w.time) IN (0, 6) THEN TRUE
		ELSE FALSE
		END is_day_weekend,                       -- Step2. Average temperature for the hour, Max hour rain (mills), Max humidity for the day SINCE MIDNIGHT
	AVG(temperaturec) avg_hour_temparature,
	MAX(hourlyprecipmm) maximum_rain_millimeters,
	MAX(humidity) maximum_humidity               -- compute aggregate Humidity & compute Max SINCE MIDNIGHT with Window Function later
FROM public.weather w
GROUP BY 1, 2, 3
),
number_two AS (                                  -- Step3. “Members” count using the service in that hour, The total number of trips taken in the hour   
SELECT 
	DATE(start_date) date_day,
	DATE_TRUNC('Hour', start_date) Hour_of_the_day,
	COUNT(b.trip_id) total_trips,
	COUNT(b.trip_id) FILTER (WHERE member_type = 'Member') registered_users_in_the_hour
FROM public.bikers b
GROUP BY 1, 2
) 
SELECT 
	n1.date_day, 
	n1.Hour_of_the_day, 
	n1.is_day_weekend, 
	n1.avg_hour_temparature, 
	n1.maximum_rain_millimeters,                                     -- Use Window Function to compute Max Humidity SINCE MIDNIGHT
	MAX(n1.maximum_humidity) OVER(PARTITION BY n1.date_day ORDER BY n1.Hour_of_the_day) max_humidity_since_midnight, 
	COALESCE(n2.total_trips, 0) total_trips,                         -- Coalesce to replace hours with no activity with 0. 
	COALESCE(n2.registered_users_in_the_hour, 0) registered_users_in_the_hour
FROM number_one n1
LEFT JOIN number_two n2 ON n1.date_day = n2.date_day
	AND n1.Hour_of_the_day = n2.Hour_of_the_day                     -- Join on ordinary calendar down to hours to maintain same order & formality 
ORDER BY 1 DESC


Wandile Moyo
select
    bike_number as "Bike_type",
    max(bike_count) as "Maximum hire"
from (
    select
        bike_number,
        start_station_number as station,
        count(*) as bike_count
    from public.bikers
    group by bike_number, start_station_number

    union all

    select
        bike_number,
        end_station_number as station,
        count(*) as bike_count
    from public.bikers
    group by bike_number, end_station_number
) sq
group by bike_number
order by max(bike_count) desc
limit 20










































































