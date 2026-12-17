CREATE DATABASE hr_employees;
use hr_employees;
DROP VIEW IF EXISTS HR_Attrition;
DROP TABLE IF EXISTS HR_Attrition;
CREATE TABLE HR_Attrition(Age int ,
                          Attrition varchar(30)  ,
                          BusinessTravel varchar(30),
                          DailyRate int	,
                          Department varchar(30),	
                          DistanceFromHome int ,
                          Education	varchar(30),
                          EducationField varchar(30),
                          EmployeeCount	int ,
                          EmployeeNumber int ,
                          EnvironmentSatisfaction int,
                          Gender varchar(20),
                          HourlyRate	int ,
                          JobInvolvement int ,	
                          JobLevel	int ,
                          JobRole varchar(40),
                          JobSatisfaction int,	
                          MaritalStatus	varchar(30),
                          MonthlyIncome int ,	
                          MonthlyRate int, 
                          NumCompaniesWorked int,	
                          Over18 varchar(20),
                          OverTime varchar(20),
                          PercentSalaryHike int ,	
                          PerformanceRating	int, 
                          RelationshipSatisfaction int 	,
                          StandardHours	int ,
                          StockOptionLevel	int ,
                          TotalWorkingYears	int ,
                          TrainingTimesLastYear	int ,
                          WorkLifeBalance	int ,
                          YearsAtCompany	int ,
                          YearsInCurrentRole	int , 
                          YearsSinceLastPromotion	int, 
                          YearsWithCurrManager int 

);

select * 
FROM HR_Attrition;

CREATE VIEW HR_Attrition_Filtered AS 
SELECT 
      Age,
      Attrition	,
      BusinessTravel,	
      DailyRate,	
      Department, 
      Gender,
      OverTime, 
      EmployeeNumber,
      EmployeeCount,
      JobSatisfaction ,	
      MaritalStatus,	
      MonthlyIncome
FROM HR_Attrition;

--Duplicate EmployeeNumber
SELECT EmployeeNumber, COUNT(*) AS cnt
FROM HR_Attrition
GROUP BY EmployeeNumber
HAVING COUNT(*) > 1;

--Duplicate full rows
SELECT Attrition, Age, Department, JobRole, MonthlyIncome, COUNT(*)
FROM HR_Attrition
GROUP BY Attrition, Age, Department, JobRole, MonthlyIncome
HAVING COUNT(*) > 1;
--Null Columns
SELECT
  SUM(CASE WHEN Age IS NULL THEN 1 ELSE 0 END) AS Null_Age,--if count is 1 there a null else 0 no null found 
  SUM(CASE WHEN Attrition IS NULL THEN 1 ELSE 0 END) AS Null_Attrition,
  SUM(CASE WHEN Department IS NULL THEN 1 ELSE 0 END) AS Null_Department,
  SUM(CASE WHEN JobRole IS NULL THEN 1 ELSE 0 END) AS Null_JobRole,
  SUM(CASE WHEN MonthlyIncome IS NULL THEN 1 ELSE 0 END) AS Null_MonthlyIncome,
  SUM(CASE WHEN OverTime IS NULL THEN 1 ELSE 0 END) AS Null_OverTime,
  SUM(CASE WHEN JobSatisfaction IS NULL THEN 1 ELSE 0 END) AS Null_JobSatisfaction,
  SUM(CASE WHEN EmployeeNumber IS NULL THEN 1 ELSE 0 END) AS Null_EmployeeNumber
FROM HR_Attrition;

--employees who left 
SELECT *
FROM HR_Attrition_Filtered 
WHERE Attrition = "Yes";

--howm many employees in each department 
SELECT Department, COUNT(*) AS departments
FROM HR_Attrition_filtered
GROUP BY Department  
ORDER BY Department ASC ;

--employees who work overtime in each deparment that left 
SELECT OverTime , Department , COUNT(*) AS  Total_Ovetime
FROM HR_Attrition_Filtered 
WHERE Attrition ="Yes"
GROUP BY Department ;

--how many employees are satisfied about the job 
--set condition for if employee is satisfied JObSatisfaction =3,4 
SELECT JobSatisfaction, EmployeeNumber,
CASE
    WHEN JobSatisfaction IN(1,2) THEN "Not Satisfied"--when job satisfaction is 1 and 2 they are not satisfied 
    WHEN JobSatisfaction IN (3,4)THEN " Satisfied" --when job satisfaction is 3 and 4 they are satisfied 
    ELSE "UNKNOWN"
    END AS SatisfactionStatus
FROM HR_Attrition;

--calculate attrition rates of employees who left
SELECT
      COUNT(*) AS TotalEMployees,
      SUM(CASE WHEN Attrition="Yes"THEN 1 ELSE 0 END) AS EmployeesWhoLeft, --counts 1 for every employee who left and 0 for everyone who stayed 
      ROUND(
            SUM(CASE WHEN Attrition="Yes"THEN 1 ELSE 0 END)*100.0/COUNT(*),2
            )AS AttritionPercent ##multiply by 100.0 /count(*) and round of to 2 decimal place 
FROM HR_Attrition_Filtered;

--Attrition ny OverTime
SELECT OverTime , COUNT(*),
     ROUND( 
            SUM(CASE WHEN Attrition ="Yes" THEN 1 ELSE 0 END) * 100.1/COUNT(*),2
     ) AS TotalRate
FROM HR_Attrition_Filtered
GROUP BY OverTime;

--MonthlyIncome average by departments  
SELECT 
      Department ,
      Attrition,
      ROUND(AVG(MonthlyIncome),2) AS MonthlyAverage
FROM HR_Attrition_Filtered
GROUP BY Department ,Attrition
ORDER BY Department , Attrition;
