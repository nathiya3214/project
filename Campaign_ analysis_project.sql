create database  Beauty_Campaign_Analysis;
use Beauty_Campaign_Analysis;

create table  Nykaa_Campaign (
Campaign_ID VARCHAR(30) PRIMARY KEY,
Campaign_Type VARCHAR(100),
Target_Audience VARCHAR(150),
Duration INT,
Channel_Used VARCHAR(255),
Impressions INT,
Clicks INT,
Leads INT,
Conversions INT,
Revenue BIGINT,
Acquisition_Cost DECIMAL(10,2),
ROI DECIMAL(10,2),
Language VARCHAR(50),
Engagement_Score DECIMAL(10,2),
Customer_Segment VARCHAR(150),
Date DATE);

select * from Nykaa_Campaign;
select count(*) from Nykaa_Campaign;
    
create table  Purplle_Campaign(
Campaign_ID VARCHAR(30) PRIMARY KEY,
Campaign_Type VARCHAR(100),
Target_Audience VARCHAR(150),
Duration INT,
Channel_Used VARCHAR(255),
Impressions INT,
Clicks INT,
Leads INT,
Conversions INT,
Revenue BIGINT,
Acquisition_Cost DECIMAL(10,2),
ROI DECIMAL(10,2),
Language VARCHAR(50),
Engagement_Score DECIMAL(10,2),
Customer_Segment VARCHAR(150),
Date DATE);

select*from Purplle_Campaign;
select count(*) from Purplle_Campaign;
    
create table  Tira_Campaign(
Campaign_ID VARCHAR(30) PRIMARY KEY,
Campaign_Type VARCHAR(100),
Target_Audience VARCHAR(150),
Duration INT,
Channel_Used VARCHAR(255),
Impressions INT,
Clicks INT,
Leads INT,
Conversions INT,
Revenue Bigint,
Acquisition_Cost DECIMAL(10,2),
ROI DECIMAL(10,2),
Language VARCHAR(50),
Engagement_Score DECIMAL(10,2),
Customer_Segment VARCHAR(150),
Date DATE);
   
select * from Tira_Campaign;
select count(*) from Tira_Campaign; 

/*Nykaa_Campaign*/

select  Campaign_ID, Campaign_Type, Conversions from Nykaa_Campaign order by  Conversions desc Limit 5;
select Target_Audience,count(*) as Total_Campaigns from Nykaa_Campaign GROUP BY Target_Audience;
select Channel_Used,sum(Conversions) as Total_Conversions from Nykaa_Campaign group by Channel_Used order by Total_Conversions desc Limit 10;
select avg(Duration) as Avg_Campaign_Duration from Nykaa_Campaign;
select  month(Date) as Campaign_Month, SUM(Revenue) as Monthly_Revenue from Nykaa_Campaign group by month(Date) order by Campaign_Month asc;
select max(Impressions) as Highest_Impressions from Nykaa_Campaign;

/*Purplle_Campaign*/
  
select month(Date) as Campaign_Month,min(Acquisition_Cost) as Lowest_Cost,max(Acquisition_Cost) as Highest_Cost from Purplle_Campaign group by month(Date) order by Campaign_Month asc;
select SUM(Revenue) as Total_Revenue from Purplle_Campaign;
select language,count(distinct Campaign_ID) as Total_Campaigns from Purplle_Campaign group by Language;
select Channel_Used,sum(Leads) as Total_Leads,Sum(Revenue) as Total_Revenue from Purplle_Campaign group by Channel_Used;
select Customer_Segment,sum(Clicks) as High_Eng_Clicks,sum(Conversions) as High_Eng_Conversions from Purplle_Campaign where Engagement_Score > 5 group by Customer_Segment;
select Target_Audience,count(distinct Duration) as Distinct_Durations from Purplle_Campaign group by Target_Audience;

/*Tira_Camppaign*/

select sum(Leads) as Total_Leads from Tira_Campaign;
select Channel_Used,avg(Engagement_Score) as Avg_Engagement_Score from Tira_Campaign group by Channel_Used order by Avg_Engagement_Score desc Limit 5;
select year(Date) as Campaign_Year,trim(Campaign_Type)as Campaign_Type, sum(Revenue) as Total_Revenue from Tira_Campaign group by year(Date), trim(Campaign_Type) order by Campaign_Year asc; 
select Campaign_Type, sum(Clicks) as Total_Clicks from Tira_Campaign group by  Campaign_Type;
select Channel_Used, max(Revenue) as Maximum_Revenue from Tira_Campaign group by Channel_Used Limit 10;
select min(ROI) as Minimum_ROI from Tira_Campaign;