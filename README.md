# R Programming Portfolio: Bike Sharing Data Analysis

## Overview

This project demonstrates practical skills in **R programming for data analysis and visualization** using the Bike Sharing Dataset from the UCI Machine Learning Repository.

The analysis covers the complete workflow from raw data exploration and data transformation to exploratory data analysis, visualization, correlation analysis, and linear regression.

## Objectives

The objectives of this project are to:

- Explore and understand the structure of a real-world dataset
- Perform data cleaning and transformation
- Conduct exploratory data analysis (EDA)
- Create informative data visualizations
- Analyze relationships between variables
- Apply correlation analysis and linear regression
- Interpret statistical results

## Tools and R Packages

- R
- VS Code
- tidyverse
- dplyr
- ggplot2

## Dataset

The project uses the **Bike Sharing Dataset** from the UCI Machine Learning Repository.

The daily dataset contains **731 observations and 16 original variables**, including:

- Date
- Season
- Weather condition
- Temperature
- Humidity
- Windspeed
- Working-day indicator
- Casual users
- Registered users
- Total bike rentals

## Project Workflow

### 1. Data Exploration

Initial data exploration was performed to examine:

- Dataset dimensions
- Variable types
- Descriptive statistics
- Missing values
- Data structure

Script:

`01_data_exploration.R`

### 2. Data Cleaning and Transformation

Several variables were transformed to improve readability and analytical usability.

Examples include:

- Converting dates from character to Date format
- Converting season codes into categorical labels
- Converting weather codes into descriptive categories
- Converting working-day indicators into factors

Script:

`02_data_cleaning.R`

### 3. Exploratory Data Analysis

The dataset was analyzed to investigate bike rental patterns based on:

- Season
- Weather conditions
- Working days
- Year

The overall average was approximately **4,504 bike rentals per day**.

Fall recorded the highest average daily rentals, while Spring recorded the lowest.

### 4. Data Visualization

Several visualizations were developed using `ggplot2`.

#### Daily Bike Rental Trend

![Daily Bike Rental Trend](output/01_daily_rental_trend.png)

#### Average Bike Rentals by Season

![Bike Rentals by Season](output/02_rentals_by_season.png)

#### Average Bike Rentals by Weather Condition

![Bike Rentals by Weather](output/03_rentals_by_weather.png)

#### Temperature and Bike Rentals

![Temperature vs Bike Rentals](output/04_temperature_vs_rentals.png)

### 5. Statistical Analysis

Pearson correlation analysis showed a positive relationship between temperature and daily bike rentals:

**r = 0.627**

The relationship was statistically significant:

**p < 0.001**

A simple linear regression model produced:

**R² = 0.394**

This indicates that temperature alone explained approximately **39.4% of the variation in daily bike rental demand**.

## Key Insights

The analysis identified several important patterns:

- Bike rental demand varied considerably across seasons.
- Fall had the highest average daily bike rental demand.
- Clear weather conditions were associated with higher rental activity.
- Rental activity was substantially lower during light rain or snow.
- Average daily rentals increased considerably from 2011 to 2012.
- Temperature had a statistically significant positive relationship with bike rental demand.

## Repository Structure

```text
R-Data-Analysis-Portfolio/
├── README.md
├── data/
│   └── day.csv
├── output/
│   ├── 01_daily_rental_trend.png
│   ├── 02_rentals_by_season.png
│   ├── 03_rentals_by_weather.png
│   └── 04_temperature_vs_rentals.png
└── scripts/
    ├── 01_data_exploration.R
    ├── 02_data_cleaning.R
    ├── 03_exploratory_data_analysis.R
    ├── 04_data_visualization.R
    └── 05_statistical_analysis.R