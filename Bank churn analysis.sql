/*Churn rate followed Gender*/
Select
  Gender, 
  Count(*) as TotalCustomers,
  Sum(Case when Exited = 1 then 1 else 0 end) as ChurnedCustomers,
  Round(Sum(Case when Exited = 1 then 1 else 0 end) * 100.00 / Count(*),2) as ChurnedRate
From dbo.Churn_Modelling
Group by Gender

/*Churn rate followed num of products*/
Select NumOfProducts, 
  Count(*) as TotalCustomers,
  Sum(Case when Exited = 1 then 1 else 0 end) as ChurnedCustomers,
  Round(Sum(Case when Exited =1 then 1 else 0 end) * 100.00/Count(*),2) as ChurnedRate
From Churn_Modelling
Group by NumOfProducts
Order by NumOfProducts

/*Churn rate followed by age*/
 Select
    Case
      When Age < 30 then 'Under 30'
      When Age Between 30 And 50 then '30-50'
      Else 'Over 50'
    End as AgeGroup,
    Count(*) as TotalCustomers,
    Sum(Case when Exited =1 then 1 else 0 end) as ChurnedCustomers,
    Round(Sum(Case when Exited =1 then 1 else 0 end)* 100.00/Count(*),2) as ChurnedRate
From dbo.Churn_Modelling
Group by 
  Case
    When Age < 30 then 'Under 30'
      When Age Between 30 And 50 then '30-50'
      Else 'Over 50'
    End;

/*Churn rate followed by geography and gender*/
 Select
  Geography,
  Gender,
  Count(*) as TotalCustomers,
  Sum(Case when Exited = 1 then 1 else 0 end) as ChurnedCustomers,
  Round(Sum(Case when exited = 1 then 1 else 0 end)*100.00/Count(*),2) as ChurnedRate
From dbo.Churn_Modelling
Group by Geography, Gender
Order by Geography, Gender

/*Churn rate by active/inactive customers*/
Select
   IsActiveMember,
   Count(*) as TotalCustomers,
   Sum(Case when Exited = 1 then 1 else 0 end) as ChurnedCustomers,
   Round(Sum(Case when Exited =1 then 1 else 0 end) * 100.00 / Count(*),2) as ChurnedRate
From dbo.Churn_Modelling
Group by IsActiveMember

/*Churn rate by having credit card*/
Select
   HasCrCard,
   Count(*) as TotalCustomers,
   Sum(Case when Exited = 1 then 1 else 0 end) as ChurnedCustomers,
   Round(Sum(Case when Exited =1 then 1 else 0 end) * 100.00 / Count(*),2) as ChurnedRate
From dbo.Churn_Modelling
Group by HasCrCard

/*Churn rate by tenure*/
Select 
  Case
    When Tenure between 0 and 2 then '0-2 years'
    When Tenure between 3 and 5 then '3-5 years'
    When Tenure between 6 and 8 then '6-8 years'
    When Tenure between 9 and 10 then '9-10 years'
  End as Tenure_Group,
  Count(*) as TotalCustomers,
  Sum(Case when Exited = 1 then 1 else 0 end) as ChurnedCustomers,
  Round(Sum(Case when Exited =1 then 1 else 0 end) * 100.00 / Count(*),2) as ChurnedRate
From dbo.Churn_Modelling
Group by 
  Case 
    When Tenure between 0 and 2 then '0-2 years'
    When Tenure between 3 and 5 then '3-5 years'
    When Tenure between 6 and 8 then '6-8 years'
    When Tenure between 9 and 10 then '9-10 years'
  End
Order by Min(Tenure)

/*Churn rate by Balance*/
Select
   Case
     When Balance = 0 then 'Zero balance'
     Else 'Has balance'
   End as Balance_group,
   Count(*) as TotalCustomers,
  Sum(Case when Exited = 1 then 1 else 0 end) as ChurnedCustomers,
  Round(Sum(Case when Exited =1 then 1 else 0 end) * 100.00 / Count(*),2) as ChurnedRate
From dbo.Churn_Modelling
Group by Case
     When Balance = 0 then 'Zero balance'
     Else 'Has balance'
     End;

/*Churn rate by estimated salary*/
Select
  Case
    When EstimatedSalary < 25000 then 'Low'
    When EstimatedSalary < 50000 then 'Lower-Middle'
    When EstimatedSalary < 75000 then 'Upper-Middle'
    Else 'High'
  End as Salary_Group,
  Count(*) as TotalCustomers,
  Sum(Case when Exited = 1 then 1 else 0 end) as ChurnedCustomers,
  Round(Sum(Case when Exited =1 then 1 else 0 end) * 100.00 / Count(*),2) as ChurnedRate
From dbo.Churn_Modelling
Group by 
 Case
    When EstimatedSalary < 25000 then 'Low'
    When EstimatedSalary < 50000 then 'Lower-Middle'
    When EstimatedSalary < 75000 then 'Upper-Middle'
    Else 'High'
  End;
