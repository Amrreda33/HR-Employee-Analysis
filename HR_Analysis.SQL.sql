Select Attrition,
Count(*) AS Total, 
Round(Count(*) * 100 / (Select Count(*) From employees), 2) As Percentage 
From employees
Group By Attrition 
;
Select 
	Department, 
    Count(*) AS Total_employees,
    Sum(Case When Attrition = 'YES' THEN 1 ELSE 0 END) AS Left_Company, 
    Round(Sum(Case When Attrition = 'YES' THEN 1 ELSE 0 END) * 100.0 / Count(*), 2) AS Attrition_Rate
    From employees
    group by Department 
    Order by Attrition_Rate DESC
;
Select 
	Department,
    JobRole,
    Count(*) AS Total,
    Sum(Case When Attrition = 'YES' THEN 1 ELSE 0 END ) AS Left_Company ,
    Round(Avg(MonthlyIncome) , 0) As Avg_Salary,
    Round(Avg(YearsAtCompany) , 1) As Avg_Years
From employees
Group By Department , JobRole 
Order By Department, Left_Company DESC
;
select * 
From employees;

Select 
	Department, 
    JobRole,
    Count(*) AS Total_employees, 
    Sum(CASE WHEN Attrition = 'YES' THEN 1 ELSE 0 END) AS Left_Company,
    Round(Avg(MonthlyIncome), 0) AS Salary,
    Round(Avg(YearsATCompany), 1) AS Years,
    Round(Avg(JobSatisfaction), 1)  AS Avg_job_satisfaction,
    Round(Avg(WorkLifeBalance), 1) AS Avg_worklife_balance
 From employees
Group By Department, JobRole
Order By Left_Company Desc
;
Select 
	Case
    When MonthlyIncome < 3000 Then 'Low (Under 3K)'
    When MonthlyIncome < 6000 Then 'Mid (3K-6K)'
    When MonthlyIncome < 10000 Then 'High (6K-10K)'
    Else 'Very High(10K+)'
    End As Salary_Range,
    Count(*) AS Total_Employees,
    Sum(Case When Attrition = 'YES' THEN 1 ELSE 0 END) AS Left_Company,
    Round(Sum(Case When Attrition = 'YES' THEN 1 ELSE 0 END) * 100 / Count(*), 1) AS Attrition_Rate,
    Round(Avg(JobSatisfaction), 1) As Avg_Job_Satisfaction
From Employees 
Group By Salary_Range
Order By Salary_Range desc
;


Select 
	Department,
    JobRole,
    Count(*) AS Total_Employees,
    Sum(Case When Attrition = 'YES' THEN 1 ELSE 0 END) AS Left_Company,
    Round(Sum(Case When Attrition = 'YES' THEN 1 ELSE 0 END) * 100 / Count(*), 1) AS Attrition_Rate,
    Round(Avg(MonthlyIncome), 0) AS Avg_Salary,
    Round(Avg(YearsAtCompany), 1) AS Avg_Years 
    From Employees
    Group By Department,JobRole
    Having Attrition_Rate > 20
    Order By Attrition_Rate desc
;
Select 
	emp.Department,
    emp.JobRole,
    emp.Attrition,
    emp.Monthlyincome,
    emp.YearsAtCompany,
    emp.JobSatisfaction,
    emp.WorkLifeBalance,
    emp.Age,
    emp.Gender,
    Case
    When emp.MonthlyIncome < 3000 Then 'Low'
    When emp.MonthlyIncome < 6000 Then 'Mid'
    When emp.MonthlyIncome < 10000 Then 'High'
	Else 'Very High'
    End AS Salary_Range
From employees emp
;


