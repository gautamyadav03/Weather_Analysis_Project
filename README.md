#  Weather Analytics Dashboard
This project is an **end-to-end Weather Analytics solution** built using **Python, SQL, Excel, and Power BI**.  
It analyzes **36 cities across the United States, Canada and Israel** using **temperature, humidity, air pressure, wind speed, wind direction, weather description, latitude and longitude** to deliver actionable insights for weather monitoring and decision-making.

---

##  Problem Statement
Analyze weather trends, seasonal variations, and correlations between weather attributes.
Use SQL and Excel to answer 11 exploratory questions and measure their impact.
Develop a multi-page Power BI dashboard for weather monitoring and historical weather analysis like:
- Perform location-based analysis or visualization on a map  
- Analyze humidity trends, understand seasonal variations, and correlate humidity with other factors  
- Study pressure patterns and understand the relationship between pressure and other weather attributes  
- Identify potential wind-related hazards and the impact of wind speed on coastal and inland cities  

---

##  Tools & Technologies
- **Python** → Data cleaning, transformation, and joining multiple tables  
- **SQL (MySQL)** → Exploratory Data Analysis using joins, CTEs, `CASE WHEN`, aggregations and Pearson correlation  
- **Excel** → Query result analysis, Pivot Tables, charts, `CORREL` function and an Excel dashboard  
- **Power BI** → Data modeling, DAX measures, KPI cards, slicers, and a 5-page interactive dashboard  

---

##  Project Workflow
1. **Data Cleaning & Preparation (Python)**
   - Unpivoted the hourly tables using Pandas
   - Removed duplicates and null values  
   - Standardized columns for consistency  
   - Merged related tables (City Attributes, Temperature, Humidity, Air Pressure, Wind Speed, Wind Direction, Weather Description) into `city_attribute` and `weather_data`

2. **Exploratory Data Analysis (SQL + Excel)**
   - Wrote 11 SQL queries on `city_attribute` and `weather_data`
   - Exported each result into its own Excel sheet (`eda1` – `eda11`) with the query, a Pivot Table, a chart and the key finding
   - Built a summary **Excel Dashboard** sheet with 8 charts (bar, scatter, radar and line)

3. **Data Modeling (Power BI)**
   - Loaded `city_attributes`, `temperature`, `humidity`, `pressure`, `wind_speed` tables
   - Related the city attribute (dimension) table to the weather measure tables through **City**
   - Used the auto date hierarchy (Year → Quarter → Month → Day) on `datetime` for time-based analysis

4. **Dashboard Development (Power BI)**
   - Built a 5-page report with navigation buttons, KPI cards, trend charts, a map and slicers (Country, City)

5. **DAX & Calculations**
   - Hottest City  
   - Coldest City  
   - Windy City (highest wind speed)  
   - Low Windy City (lowest wind speed)  
   - High Humidity City  
   - Low Humidity City  

---

##  SQL / Excel Analysis (EDA)
| # | Question | Key Finding |
|---|----------|-------------|
| 1 | Cities at extreme latitudes and the impact on climate | As latitude decreases, temperature and humidity increase |
| 2 | Clusters of cities by latitude and longitude | Moving west → east (low → high longitude), temperature increases |
| 3 | Correlation of location with temperature / humidity | Latitude vs Temperature: **-0.91 (strong negative)**; Longitude vs Temperature: **0.44 (weak positive)** |
| 4 | Top 3 cities with the most rainy weather and seasonal pattern | **Portland, Vancouver, Seattle**; Autumn has the most rainy days, followed by Winter, Spring and Summer (least) |
| 5 | Correlation between humidity and air pressure | Pearson correlation **0.077** → very weak correlation |
| 6 | Wind direction vs temperature for coastal cities | Wind direction of **90° – 224°** shows higher average temperature |
| 7 | Months with significant temperature fluctuations | **January, February and March** show the largest temperature swings (avg. ~27 between daily max and min) |
| 8 | Extreme weather events over time | Highest storm and squall counts in **2017**; highest heavy-rain count in **2015** |
| 9 | Northern vs Southern hemisphere trends | All cities are in the Northern Hemisphere, so they were split into Upper (lat 36–50) and Lower (lat 25–35); the Lower group is warmer on average |
| 10 | Cities prone to strong winds | **Phoenix, Dallas, Tel Aviv District, Jerusalem** |
| 11 | Wind speed / direction vs storms in coastal cities | Wind speed of **~11–14** with wind direction of **140°–160°** shows the highest number of storms, hurricanes and tornadoes |

> Note: Temperature values in the dataset are in **Kelvin**.

---

##  Dashboard Preview
### Overview Page
![Weather Analytics Dashboard](dashboard%20overview%20excel.png)

### Power BI Report Pages
| Page | What it shows |
|------|---------------|
| **Overview** | KPI cards (Hottest / Coldest City, Windy / Low Windy City, High / Low Humidity City), pressure trend by year and country, wind speed by city, page navigation |
| **Country / Location** | Map of all cities, latitude vs longitude scatter, number of cities by country, Country slicer |
| **Temperature** | Temperature trend by Year / Quarter / Month / Day, City and Country slicers |
| **Wind / Pressure** | Wind speed vs pressure scatter, average wind speed and pressure by year, wind speed by time of day and country, City and Country slicers |
| **Extreme (Conditional Analysis)** | Temperature by city and city-wise temperature trend over time, City and Country slicers |

**Highlights:**
- Total Number of Cities → **36** (27 US, 6 Israel, 3 Canada)
- Hottest City → **Miami**
- Coldest City → **Montreal**
- City with Lowest Wind Speed → **Los Angeles**
- Highest Humidity City → **Vancouver**
- Lowest Humidity City → **Las Vegas**

---

##  Key Insights
-  Temperature has a **strong negative correlation with latitude (-0.91)** – cities closer to the equator are warmer and more humid.  
-  Temperature rises slightly from west to east (longitude correlation of 0.44).  
-  Humidity and air pressure are almost unrelated (correlation 0.077).  
-  Pacific Northwest cities (**Portland, Vancouver, Seattle**) see the most rainy weather, peaking in **autumn**.  
-  Temperature fluctuations are largest in **January – March**.  
-  Storms and squalls peaked in **2017**, while heavy rain peaked in **2015**.  
-  Coastal cities are most storm-prone when wind speed is around 11–14 and direction is 140°–160°.  
-  Phoenix, Dallas, Tel Aviv District and Jerusalem record the strongest wind gusts.  

---

##  Conclusion
The project provides a **360° view of Weather Attributes and Climate behavior**, combining SQL-driven analysis, an Excel dashboard and an interactive Power BI report, helping management:
- Identify extreme-weather cities and regions to follow respective safety measures  
- Understand how geography (latitude and longitude) shapes temperature and humidity  
- Track seasonal rainfall, storm and temperature-swing patterns  
- Support **data-driven weather forecasting** for strategy making and disaster management  

---

##  Repository Files
- `weather_eda_excel.xlsx` → 11 SQL-based EDA sheets + Excel dashboard  
- `weather_report_main.pbix` → Power BI report (5 pages)  
- `README.md` → Project documentation  

---

##  Future Enhancements
- Add predictive analytics (Weather forecasting)  
- Automate SQL → Power BI data pipeline  
- Extend the data to Southern Hemisphere cities for a true hemisphere comparison  

---

### Author  
**Gautam Yadav** | Data Analyst | Passionate about turning raw data into actionable insights
