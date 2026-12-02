create database weather_analysis;
use weather_analysis;

-- 1. Are there any countries with cities located at extreme latitudes, and how might this impact their climate?
Select c.country as Country,c.city as City,round(avg(w.temperature)) as Average_Temperature,
round(avg(w.humidity)) as Average_Humidity,round(avg(w.wind_speed)) as Average_Wind_Speed,c.latitude as Latitude
FROM city_attribute c join weather_data w on (c.city = w.city)
group by c.city,c.latitude,Country 
order by c.latitude desc;


-- 2. Can you identify any clusters of cities with similar latitude and longitude values? What factors might explain these clusters?
Select c.city as City,round(avg(w.temperature)) as Average_Temperature,
round(avg(w.humidity)) as Average_Humidity,round(avg(w.wind_speed)) as Average_Wind_Speed,c.latitude as Latitude,c.longitude as Longitude
FROM city_attribute c join weather_data w on (c.city = w.city)
group by c.city,c.latitude,c.longitude
order by c.latitude desc;


-- 3. Are there any correlations between a city's geographical location (latitude and longitude) and its weather attributes, such as temperature or humidity?
Select c.country as Country,c.city as City,round(avg(w.temperature)) as Average_Temperature,
round(avg(w.humidity)) as Average_Humidity,round(avg(w.wind_speed)) as Average_Wind_Speed,c.latitude as Latitude,c.longitude as Longitude
FROM city_attribute c join weather_data w on (c.city = w.city)
group by c.city,c.latitude,Country,c.longitude
order by c.latitude desc;



-- 4. Identify the top three cities with the most frequent occurrence of rainy weather based on weather descriptions. What are the seasonal patterns?
with cte1 as  (select city,date_format(w.datetime,"%M") as "Month",weather_description from weather_data w
where weather_description like "%ain%")
select city,Month,count(*) as  "rainy days"
from cte1
group by Month,city;



-- 5. Is there a correlation between humidity levels and air pressure? How might this relationship affect weather conditions?
							-- This was done using Pearson correlation coefficient 
-- 0.077
select round((count(*)*sum(humidity*pressure)-sum(humidity)*sum(pressure))/
	   (sqrt(count(*)*sum(humidity*humidity)-sum(humidity)*sum(humidity))*sqrt(count(*)*sum(pressure*pressure)-sum(pressure)*sum(pressure))),3) as correlation
from weather_data
where humidity is not null and pressure is not null;       



-- 6. Explore the impact of wind direction on temperature for coastal cities. Are there noticeable patterns?
Select city as City,Wind_direction,round(avg(temperature),2) as Temperature
from weather_data
where city in ("Vancouver","Seattle","San Francisco","Los Angeles","San Diego","Boston","New York","Jacksonville","Miami","Nahariyya","Haifa","Tel Aviv District","Eilat")
group by city,wind_direction
order by city,wind_direction;

	-- Here instead of Increasing the Row Limit of output(4660 rows), I stored the query result into a temp table and then used Table Export Wizard.
		create table eda6(city varchar(25),Wind_direction int,Temperature float);
		insert into eda6() 
		Select city as City,Wind_direction,round(avg(temperature),2) as Temperature
		from weather_data
		where city in ("Vancouver","Seattle","San Francisco","Los Angeles","San Diego","Boston","New York","Jacksonville","Miami","Nahariyya","Haifa","Tel Aviv District","Eilat")
		group by city,wind_direction
		order by city,wind_direction;
		select * from eda6;
	-- After Exporting the Result, I deleted the temp Table.
		drop table eda6;
    

-- 7. Are there specific months when cities experience significant temperature fluctuations? What might explain these variations?
select City,date_format(datetime,"%M-%Y") as Month_Year,max(Temperature) as MaxTemp,min(temperature) as MinTemp,round(max(Temperature)-min(temperature)) as Temp_diff
from weather_data
group by City,date_format(datetime,"%M-%Y");

	-- Here instead of Increasing the Row Limit of output(4660 rows), I stored the query result into a temp table and then used Table Export Wizard.
		create table eda7(city varchar(25),Month_Year varchar(15),MaxTemp float,MinTemp float,Temp_Diff int);
        insert into eda7()
        select City,date_format(datetime,"%M-%Y") as Month_Year,max(Temperature) as MaxTemp,min(temperature) as MinTemp,round(max(Temperature)-min(temperature)) as Temp_diff
		from weather_data
		group by City,date_format(datetime,"%M-%Y");
        select * from eda7;
	-- After Exporting the Result, I deleted the temp Table.        
		drop table eda7;



-- 8. Identify periods of extreme weather events, such as storms or heatwaves, by analyzing the time-based data. What patterns emerge?
select Year(datetime) as Year,date_format(datetime,"%M") as Month,sum(case when weather_description like "%torm%" then 1 else 0 end) as Storms_Count,sum(case when weather_description like "%squall%" then 1 else 0 end) as Squalls_Count,sum(case when weather_description like "%eavy%" then 1 else 0 end) as HeavyRain_Count     
from weather_data
group by Year,Month;


-- 9. Are there any notable differences in temperature trends between northern and southern hemisphere cities over the year? How do they relate to seasons?
select w.city as City,round(avg(w.temperature),2) as Temperature,round(c.latitude,2) as Latitude,
	   case when round(c.latitude,2) > 0 then "Northern Hemisphere" else "Southern Hemisphere" end as "Norther/Southern"
from weather_data w left join city_attribute c on w.city=c.city
group by w.city,c.latitude;


-- 10. What are the consequences of prolonged periods of extreme cold or heat in specific cities? How do residents adapt to such conditions?

-- 11. Investigate whether temperature anomalies (unusual deviations from the norm) coincide with certain events or environmental factors in specific cities.

-- 12. Analyze the impact of temperature on energy consumption patterns in cities. Are there noticeable trends or correlations?

-- 13. How do specific wind patterns impact air quality and pollution dispersion in urban areas? Analyze wind direction data for insights.

-- 14. Identify cities prone to strong winds and the potential consequences, such as increased risk of natural disasters or challenges for transportation.
select city,max(wind_speed)
from weather_data
group by city;



-- 15. Explore whether wind speed and direction influence the frequency and severity of weather-related events (e.g., hurricanes, storms) in coastal cities.
select city,max(wind_speed) as Max_Speed,round(avg(wind_speed)) as Avg_Wind_Speed,round(avg(wind_direction)) as Wnd_Direct,count(*) as No_of_storms
from weather_data 
where city in ("Vancouver","Seattle","San Francisco","Los Angeles","San Diego","Boston","New York","Jacksonville","Miami","Nahariyya","Haifa","Tel Aviv District","Eilat") and (weather_description like "%storm%" or weather_description like "%hurricane%" or weather_description like "%tornado%")
group by city
order by count(*) desc;

