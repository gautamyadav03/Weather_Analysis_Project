#  Weather Analytics Dashboard
This project is an **end-to-end Weather Analytics Dashboard** built using **Python, Excel, SQL, and Power BI**.  
It analyzes **city, humidity, temperature, air pressure, wind speed, wind direction, and weather description** to deliver actionable insights for decision-making.

---

##  Problem Statement
Analyze weather trends, seasonal variations, and correlations between weather attributes.
Use Excel and SQL to gain insights and their impact.
Develop a Power BI dashboard for weather monitoring and historical weather analysis like:
- Perform location-based analysis or visualization on a map  
- To analyze humidity trends, understanding seasonal variations, or correlating humidity with other factors.  
- To study pressure patterns, predict weather changes, or understand the relationship between pressure and other weather attributes. 
- To predict potential wind-related hazards, or studying the impact of wind speed on various activities.

---

##  Tools & Technologies
- **Python** → Data cleaning, transformation, and joining multiple tables
- **SQL** →  Exploratory Data Analysis 
- **Excel** → Initial data exploration & preprocessing  
- **Power BI** → Dashboard design, DAX measures, KPIs, and visualizations  

---

##  Project Workflow
1. **Data Cleaning & Preparation**
   - Unpivoted tables using Pandas
   - Removed duplicates and null values using Pandas  
   - Standardized columns for consistency  
   - Merged 7+ related tables (City_Attributes, Temperature, Humidity, Air Pressure, Wind Speed, Wind Direction, Weather Description)

2. **Data Modeling**
   - Built relationships between fact and dimension tables  
   - Applied proper joins  

3. **Dashboard Development**
   - Created Cards:
     - Total Number of Cities → **36**
     - Hottest City → **Miami**
     - Coldest City → **Montreal**
     - City with Highest Wind Speed → **Montreal**
     - City with Lowest Wind Speed → **Los Angeles**
   - Designed slicers for dynamic filtering (City, Country)  
   - Added trend analysis (Temperature changes over time)

4. **DAX & Calculations**
   - Lowest Wind Speed  
   - Highest Wind Speed  
   - Coldest Temperature  
   - Hottest Temperature  

---

##  Dashboard Preview
### Overview Page
![Weather Analytics Dashboard](dashboard%20overview%20excel.png)

**Highlights:**
- Hottest City → **Miami**
- Coldest City → **Montreal**
- City with Highest Wind Speed → **Montreal**
- City with Lowest Wind Speed → **Los Angeles** 

---

##  Key Insights
-  The temperature has increased significantly over the course of year 
-  The wind speed is low during the day and then increases high during the night, with lowest at 7 AM and highest at 9PM. 
-  The wind speed is usually constant for every city, which is (2.7).
-  The Air pressure increases as we move towards the western cities. 

---

##  Conclusion
The dashboard provides a **360° view of Weather Attributes and Climate changes**, helping management:
- Identify extreme weather influenced cities, regions, to follow respective measures.   
- Optimize energy consumption.  
- Track weather trends and climate behavior  
- Support **data-driven Weather Forcasting** for strategy making, disaster management. 

---

##  Future Enhancements
- Add predictive analytics (Weather forecasting)  
- Automate SQL → Power BI data pipeline   

---

### Author  
**Gautam Yadav** | Data Analyst | Passionate about turning raw data into actionable insights 
