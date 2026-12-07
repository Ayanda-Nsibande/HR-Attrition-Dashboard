# HR Analytics Dashboard - High Risk Analysis

## Project Overview

This project is an interactive HR Analytics Dashboard built to analyze employee attrition and identify key drivers of turnover. It combines descriptive statistics with predictive analytics to flag current employees who are at a high risk of leaving the company.

The dashboard analyzes a dataset of 1,470 employees, utilizing a predictive Logistic Regression model to evaluate risk probabilities. This allows HR to move from reactive to proactive retention.

## Objectives

1. Reduce turnover costs by predicting at-risk employees
2. Identify if Overtime, Low Job Satisfaction and Low Monthly Income are significant predictors of attrition
3. Provide a real-time risk score for each active employee

## Methodology

- **Data Cleaning:** SQL to check nulls, duplicates, data integrity
- **Exploratory Data Analysis:** R to check distribution of Attrition by Overtime, Job Satisfaction. Found Overtime=Yes ~30% attrition vs 15% No
- **Statistical Modelling:** SAS and R - Logistic Regression
- **Prediction & Risk Scoring:** Power BI to import predicted probabilities and apply threshold

## Tech Stack & Tools Used

- **Data Extraction:** SQL - queries for filtering, JOINs, GROUP BY to aggregate employee records and calculate attrition rates by department
- **Business Intelligence:** Power BI - Dashboard design & DAX measures, KPI cards (High Risk Count, Total Tested, Avg Satisfaction)
- **Data Modeling:** R (Logistic Regression for predictive modeling, threshold >0.5) & SAS (PROC LOGISTIC with ROC, lack-of-fit test)
- **Data Preparation:** Power Query (null handling, data types) and SQL (train-test split 80/20 - 1,176 train, 294 test)

## Key Insights & Business Value

1. **Predictive Risk Identification**
