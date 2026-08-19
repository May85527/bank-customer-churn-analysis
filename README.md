# bank-customer-churn-analysis
Power BI + SQL analysis of bank customers churn factors

# Business Question:
What factors influence customer churn at a retail bank, and which customer segments are at the most risk of leaving?

# Dataset:
[Banking Customer Churn Prediction Dataset] (https://www.kaggle.com/datasets/saurabhbadole/bank-customer-churn-prediction-dataset)

# Tools used:
Power BI, SQL Server (SSMS), DAX

# Process
1. Cleaned and queried the dataset using SQL Server to calculate churn rate (%) across 9 customer categories: gender, age group, geography, number of products, active membership, account balance, tenure, salary group, and credit card ownership.

2. Built an interactive 2-page Power BI dashboard:
   - Page 1 (Overview): Total Customers and Overall Churn Rate cards. Bar charts of churn rate by Gender, Age Group, Number                       of Products, and Geography.
   - Page 2 (Additional Factors): Bar charts of churn rate by Active Membership, Tenure, Salary Group, Account Balance,                                 Credit Card Ownership, and a combined Geography + Gender breakdown.

3. Used DAX to calculate the overall churn rate measure directly from the raw dataset.

# Key Insights

**Number of products is the strongest predictor of churn**
- Customers with 3 and 4 products would churn at 82.71% and 100% respectively, compared to 27.71% and 7.58% for those with only 1 and 2 products respectively. It is widely believed that customers using more products tend to be more loyal to the institution, yet the data shows the opposite. This suggests these customers might experience service issues rather than genuine engagement.
> *Recommendation: investigate the customer journey for those holding 3+ products - this may point to bundling issues, unmet expectations, or service friction rather than genuine disengagement.*

**Customers with a non-zero balance churn more than customers with a 
zero balance (24% vs 14%)** 
- Since we usually expect customers who keep money in their account to be more engaged and loyal, but the data has shown quite the opposite. This raises the question: could this be linked to the earlier finding on number of products, where customers with more products (who might also carry higher balances) showed higher churn? If so, balance may not be an independent driver of churn, but rather the same group of customers we already saw in the Number of Products insight (i.e. customers with more products naturally tend to hold higher balances too).
> *Recommendation: cross-analyze balance alongside number of products and active membership to test whether these factors overlap — this would help determine whether balance is a genuine independent predictor or simply correlated with other, stronger drivers already identified.*

**Germany has the highest churn rate overall (32.68%)**
- From the analysis, it shows that Germany has nearly double the churn rate when compared to Spain and France, especially the female customers, with a churn rate of 37.55% the highest rate across any segment in the dataset. This might be due to several reasons, which might come from the external factors (e.g. stronger local competitors, different customer expectations, regulatory differences), or services gap that might fail to meet their needs, causing them to leave.
> *Recommendation: conduct a market-specific review of the German customer base, starting with exit surveys or feedback from recently churned customers to identify whether the reason is from competitive pressure, pricing, or service quality. Given the particularly high churn among German female customers, the review should also examine whether this segment's needs are being met as effectively as other segments.*

**Inactive members churn at nearly double the rate of active members (26.85% vs 14.27%)**
- This might be one of the more intuitive findings in the whole dataset, since it shows the customers who actively stop using their account (e.g. logging in, transacting) would naturally be uninterested in continue using the banking services, resulting in a higher likelihood of them leaving. However, this raises an important question: does inactivity *cause* churn, or is it just an early warning sign of a customer who has already mentally "checked out" before formally closing their account, due to several reasons (e.g. using another bank, finding better services)? Without behavioral or transaction timeline data, this analysis cannot determine causation - but the strong correlation alone makes activity level a useful early indicator worth monitoring. 
> *Recommendation: introduce re-engagement campaigns (e.g. reminders, personalized offers) and targeting members who show declining activity before they become fully inactive. The bank can set a time reminder system for each customer to record the last time their customers have used their service and if the customers are inactive for more than 4-6 months, they can send the reminders or directly contact them.*

**Older customers (50+) churn at 44.65%**
- More than double the 30-50 group and nearly 6 times the under-30 group when compared together. This pattern is consistent with observations I made during my banking internship. As I noticed that elderly customers often needed further guidance with the banking processes and services compared to younger customers, who are more familiar with digital and self-service options. Moreover, this pattern also raises a question: Is this because elderly customers are dissatisfied with banking experience itself (e.g. lack of accessible support, difficulty in using digital services,...) or due to external life factors (e.g. retirement, reduced financial activity), which would require further investigation through survey or exit-interview data. 
> *Recommendation: review whether branch-level support, products and communication style are well-suited to older customers. Then tailoring the services by offering more in-person guidance, or having a separate system specifically designed for those customers who are that uncomfortable with digital banking.*

**Salary and credit card ownership show minimal impact on churn** 
- With the churn rate of roughly 20% across all groups, suggesting there is no meaningful gap between segments (21% without the credit card and 20% with one). This means that these two variables are not useful predictors of churn on their own. However, this is still a useful finding, as it helps  narrow down which factors deserve further investment in analysis (e.g. product count, activity level, geography, etc.)
> *Recommendation: deprioritize these variables in future churn models and focus more on the stronger predictors in this analysis.*

**Dashboard Preview**

- Page 1: Overview
<img width="1319" height="737" alt="Screenshot 2026-08-18 154718" src="https://github.com/user-attachments/assets/6f6e322a-5fe9-44ca-bd3c-051bf1c10977" />

- Page 2: Additional Factors
<img width="1318" height="740" alt="Screenshot 2026-08-18 154743" src="https://github.com/user-attachments/assets/cd1c5268-9e71-4ec3-af55-d763efd23f26" />


