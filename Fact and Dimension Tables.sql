-- Product Dimension

create table Dim_Product (
	Product_ID Varchar(100) primary key ,
	Category varchar(100),
	Sub_Category varchar(100),
	Product_Name varchar(255)
) ;

insert into Dim_Product (Product_ID ,Category , Sub_Category , Product_Name)
select distinct
	[Product ID] , 
	max (Category) , 
	max ([Sub-Category]) , 
	max ([Product Name])
from Central_Superstore
where [Product ID] is not null 
group by [Product ID];

select  COUNT( distinct Product_ID) from Dim_Product ;
select  COUNT(distinct [Product ID]) from Central_Superstore ;

---------------------------------------------------------------
-- Customer Dimension

create table Dim_Customer(
	Customer_ID varchar(50) primary key ,
	Customer_Name varchar(255) , 
	segment varchar(255) 
) ; 

insert into Dim_Customer(Customer_ID , Customer_Name , segment)
select distinct 
	[Customer ID] ,
	[Customer Name] , 
	Segment
from Central_Superstore
where [Customer ID] is not null ;

select count(distinct [Customer ID]) from Central_Superstore ;
select count(distinct Customer_ID) from Dim_Customer ;

-----------------------------------------------------
-- Region Dimension

create table Dim_Region(
	Postal_Code varchar(50) primary key ,
	City varchar(100) ,
	State varchar(100) , 
	Region varchar(100) , 
	Country varchar(100)
)

insert into Dim_Region (Postal_Code , City , State , Region , Country)
select distinct 
	cast([Postal Code] as varchar(50)) ,
	City , 
	State , 
	Region , 
	Country
from Central_Superstore 
where [Postal Code] is not null ;

select COUNT(distinct [Postal Code]) from Central_Superstore ;
select COUNT(distinct Postal_Code) from Dim_Region ;
------------------------------------------------------
-- Date Dimension

create table Dim_Date(
	Date_Key date primary key ,
	Year int , 
	Quarter int ,
	Month int , 
	Day int , 
	Month_Name varchar(100) , 
	Day_Name varchar(100)
)


declare @CurrentDate Date = (select cast(min([Order Date]) as date) from Central_Superstore)
declare @EndDate Date = (select cast(max([Order Date]) as date) from Central_Superstore)

while @CurrentDate <= @EndDate
begin
	insert into Dim_Date
	values(
		@CurrentDate , 
		YEAR(@CurrentDate) ,
		DATEPART(QUARTER , @CurrentDate) , 
		MONTH(@CurrentDate) , 
		DAY(@CurrentDate) ,
		DATENAME(MONTH,@CurrentDate) , 
		DATENAME(WEEKDAY,@CurrentDate)
	) ;

	set @CurrentDate = DATEADD(DAY , 1 , @CurrentDate ) ;

end ; 
 
select * from Dim_Date ;
---------------------------------------------------
-- Fact Table 

create table Fact_Superstore(
	Row_ID int primary key , 
	Order_ID VARCHAR(200) , 
	Order_Date date ,
	Ship_Date date , 
	Ship_Mode varchar(200) ,
	Customer_ID varchar(50) , 
	Postal_Code varchar(50) , 
	Product_ID varchar(100) ,
	Sales float , 
	Quantity int ,
	Discount float , 
	Profit float ,

	constraint FK_Fact_Date foreign key (Order_Date) references Dim_Date(Date_Key) ,
	constraint FK_Fact_Product foreign key (Product_ID) references Dim_Product(Product_ID) , 
	constraint FK_Fact_Custoemr foreign key (Customer_ID) references Dim_Customer(Customer_ID) ,
	constraint FK_Fact_Region foreign key (Postal_Code) references Dim_Region(Postal_Code)
) ;

insert into Fact_Superstore(
	Row_ID,Order_ID,Order_Date,Ship_Date,Ship_Mode,
	Customer_ID,Postal_Code,Product_ID,
	Sales,Quantity,Discount,Profit)

select  
	[Row ID] , 
	[Order ID] , 
	cast([Order Date] as date) , 
	cast([Ship Date] as date) , 
	[Ship Mode] , 
	[Customer ID] , 
	cast([Postal Code] as varchar(50)) , 
	[Product ID] , 
	Sales , 
	Quantity , 
	Discount , 
	Profit
from Central_Superstore ;

Select * from Fact_Superstore ;