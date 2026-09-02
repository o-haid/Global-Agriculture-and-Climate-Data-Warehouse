# Global Agriculture and Climate Data Warehouse

## Project Overview

This project focuses on designing and implementing a comprehensive Data Warehouse (DWH) and Business Intelligence (BI) solution to analyze the impact of climate change, precipitation, soil characteristics, and irrigation levels on the crop yields of various agricultural commodities across different countries.

## Data Sources

The data warehouse integrates 5 open data sources:

* **FAOSTAT:** Information on irrigation and agricultural areas by country and year.
* **FAOSTAT:** Data on crop production and harvested areas.
* **FAO AQUASTAT:** Crop calendars for different countries.
* **ISRIC:** Soil types and their descriptions by country.
* **World Bank Climate Knowledge Portal:** Monthly minimum, maximum, average temperatures, and precipitation data by country.

## Technologies Used

* **Python:** For ETL processing, data manipulation, and cleansing (`pandas`, `numpy`, `geopy`, `difflib`).
* **SQL Server (T-SQL):** For database creation, schema definition, and `BULK INSERT` operations.
* **Microsoft Power BI:** For data modeling and building interactive analytical dashboards.

## Data Warehouse Architecture

The data warehouse is built using a **Snowflake schema** to optimize the representation of complex hierarchical data.

* **Fact Tables:**
* `Fact_Crop_Yield`: Contains metrics such as Harvested Area, Production (tonnes), Yield (tonnes/ha), and seasonal climate data (Precipitation, Temp AVG/MAX/MIN).
* `Fact_Irrigation`: Contains metrics like Total Agricultural Area, Irrigated Area, and Actual Irrigation Percentage.


* **Dimension Tables:**
* `dim_time`, `dim_geography` (with related `dim_region`, `dim_continent`).
* `dim_crop` (with related `dim_category`).
* `dim_soil_type` (with related `dim_wrb_soil_type`, `dim_fao_soil_type`, `dim_usda_soil_type`).
* `dim_irrigation_level`.



## ETL Methodology

1. **Data Extraction & Cleaning:** Raw CSV and Excel files (e.g., crop calendars) are parsed, merged, and cleaned. Missing climate data is intelligently imputed using geographical medians (country -> region -> continent).
2. **Dimension Processing:**
* Implemented **SCD Type 1** for standard dimension updates.
* Implemented **SCD Type 2** for trackable history (e.g., `dim_geography` tracking border/area changes using `valid_from`, `valid_to`, and `is_current` flags).


3. **Fact Processing:** Fact tables are populated using an **UPSERT** strategy to seamlessly insert new records and update existing ones.
4. **Database Loading:** Processed data is exported to staging CSVs and loaded into the SQL Server DWH using `BULK INSERT` scripts.

## Business Intelligence & Visualization

A cohesive BI solution was developed in Power BI, featuring two main levels of analysis:

* **Global Dashboard:** Features a world map for spatial analysis, a Tree Map showing production volume by crop category, and a Clustered Bar Chart ranking the Top 5 countries by selected metrics.
* **Country-Level Dashboard:** Provides deep-dive analytics for a selected country, including an isolated map, Card visuals for dominant soil type and irrigation levels, and Line/Column Charts comparing temperature and precipitation trends with crop yields over time.
* **Interactivity:** Includes hierarchical slicers (Continent -> Country), button slicers for years, and field parameters to dynamically switch between Area, Production, and Yield metrics across all visuals.
