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





