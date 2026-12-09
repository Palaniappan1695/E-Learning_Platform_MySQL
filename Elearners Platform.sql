Create database if not exists ELearning_Platform;
Use ELearning_Platform;

Create Table if not Exists Learners(
Learner_ID int Primary key,
Full_Name Varchar(100),
Country Varchar(100)
);

Create Table if not Exists Courses(
Course_ID int Primary key,
Course_Name Varchar(100),
Category Varchar(100),
Unit_Price decimal(7,2)
);

Create Table if not Exists Purchases(
Purchase_ID int Primary key,
Learner_ID Int,
Course_ID Int,
Quantity Int,
Purchase_Date date,
foreign key(Learner_ID) references Learners(Learner_ID),
foreign key(Course_ID) references Courses(Course_ID)
);

Insert into Learners(Learner_ID, Full_Name, Country)
Values (1, 'Arun', 'India'), (2, 'Priya', 'India'), (3, 'John', 'USA'), (4, 'David', 'UK'), (5, 'Sarah', 'Canada'),
(6, 'Karthik', 'India'), (7, 'Michael', 'USA'), (8, 'Emma', 'UK'), (9, 'Sophia', 'Canada'), (10, 'Rahul', 'India'),
(11, 'Daniel', 'Australia'), (12, 'Olivia', 'USA'), (13, 'Vikram', 'India'), (14, 'James', 'UK'), (15, 'Isabella', 'Australia'),
(16, 'Ananya', 'India'), (17, 'Robert', 'Canada'), (18, 'William', 'USA'), (19, 'Meera', 'India'), (20, 'Charlotte', 'UK'),
(21, 'Noah', 'Australia'), (22, 'Divya', 'India'), (23, 'Lucas', 'USA'), (24, 'Aisha', 'UAE'), (25, 'Ethan', 'Canada');

Select * from Learners;

Insert into Courses(Course_ID, Course_Name, Category, Unit_Price)
values (101, 'SQL Basics', 'Beginner', 1500.00), (102, 'Advanced SQL', 'Advanced', 4500.00), (103, 'Python Basics', 'Beginner', 2000.00),
(104, 'Python for Data Science', 'Data Science', 5500.00), (105, 'Excel Fundamentals', 'Beginner', 1200.00), (106, 'Advanced Excel', 'Advanced', 3000.00),
(107, 'Power BI Basics', 'Data Analytics', 3500.00), (108, 'Power BI Advanced', 'Data Analytics', 6000.00), (109, 'MySQL for Beginners', 'Beginner', 1800.00),
(110, 'Machine Learning', 'Data Science', 7500.00), (111, 'Financial Modelling', 'Finance', 5000.00), (112, 'Business Analytics', 'Data Analytics', 4000.00),
(113, 'Python Automation', 'Advanced', 3200.00), (114, 'Financial Accounting', 'Finance', 2500.00), (115, 'Statistics', 'Data Science', 2800.00);

Select * from Courses;

insert into purchases(Purchase_ID, Learner_ID, Course_ID, Quantity, Purchase_Date)
values (1001, 1, 101, 2, '2026-01-05'), (1002, 2, 103, 1, '2026-01-08'), (1003, 3, 104, 1, '2026-01-12'), (1004, 4, 102, 2, '2026-01-15'),
(1005, 5, 105, 3, '2026-01-18'), (1006, 6, 107, 1, '2026-01-20'), (1007, 7, 110, 1, '2026-01-22'), (1008, 8, 106, 2, '2026-01-25'),
(1009, 9, 109, 2, '2026-02-02'), (1010, 10, 111, 1, '2026-02-05'), (1011, 11, 104, 2, '2026-02-08'), (1012, 12, 108, 1, '2026-02-10'),
(1013, 13, 101, 3, '2026-02-12'), (1014, 14, 112, 1, '2026-02-15'), (1015, 15, 115, 2, '2026-02-18'), (1016, 16, 107, 2, '2026-02-20'),
(1017, 17, 114, 1, '2026-02-22'), (1018, 18, 110, 1, '2026-02-25'), (1019, 19, 103, 2, '2026-03-02'), (1020, 20, 106, 1, '2026-03-05'),
(1021, 1, 102, 1, '2026-03-08'), (1022, 2, 107, 2, '2026-03-10'), (1023, 3, 110, 1, '2026-03-12'), (1024, 4, 111, 2, '2026-03-15'),
(1025, 5, 109, 1, '2026-03-18'), (1026, 6, 113, 2, '2026-03-20'), (1027, 7, 104, 1, '2026-03-22'), (1028, 8, 101, 2, '2026-03-25'),
(1029, 9, 108, 1, '2026-04-02'), (1030, 10, 112, 2, '2026-04-05'), (1031, 11, 115, 1, '2026-04-08'), (1032, 12, 102, 1, '2026-04-10'),
(1033, 13, 114, 2, '2026-04-12'), (1034, 14, 103, 3, '2026-04-15'), (1035, 15, 110, 1, '2026-04-18'), (1036, 16, 105, 2, '2026-04-20'),
(1037, 17, 108, 1, '2026-04-22'), (1038, 18, 111, 1, '2026-04-25'), (1039, 19, 107, 2, '2026-04-28'), (1040, 20, 113, 1, '2026-04-30');

Select * from Purchases;

Select Learners.Full_Name as Learners_Name, Courses.Course_Name, Courses.Category, Purchases.Quantity, Courses.Unit_Price,
(Purchases.Quantity * Courses.Unit_Price) as Total_Amount From Learners
Inner Join purchases on Learners.Learner_ID = Purchases.Learner_ID
Inner Join Courses on Purchases.Course_ID = Courses.Course_ID
order by Total_Amount Desc;

Select Learners.Full_Name as Learners_Name, Courses.Course_Name, Courses.Category, Purchases.Quantity, Courses.Unit_Price,
(Purchases.Quantity * Courses.Unit_Price) as Total_Amount From Learners
Left Join purchases on Learners.Learner_ID = Purchases.Learner_ID
Left Join Courses on Purchases.Course_ID = Courses.Course_ID
order by Total_Amount Desc;

Select Learners.Full_Name as Learners_Name, Courses.Course_Name, Courses.Category, Purchases.Quantity, Courses.Unit_Price,
(Purchases.Quantity * Courses.Unit_Price) as Total_Amount From Learners
Right Join purchases on Learners.Learner_ID = Purchases.Learner_ID
Right Join Courses on Purchases.Course_ID = Courses.Course_ID
order by Total_Amount Desc;

Select Learners.Learner_ID, Learners.Full_Name As Learners_Name, Learners.Country, 
Sum(Purchases.Quantity * Courses.Unit_Price) as Total_Spending
From Learners
Inner Join Purchases on Learners.Learner_ID = Purchases.Learner_ID
Inner Join Courses on Purchases.Course_ID = Courses.Course_ID
Group By Learner_ID;

Select C.Course_ID, C.Course_Name, Sum(P.Quantity) As Total_Qty from Courses C
Inner Join Purchases P on C.Course_ID = P.Course_ID
group by C.Course_Id, C.Course_Name
order by Total_Qty Desc limit 3;

Select C.Category, Sum(C.Unit_Price * P.Quantity) As Total_Revenue, 
Count(distinct(L.Learner_ID)) as Unique_Learners from Courses C
Inner Join Purchases P on C.Course_ID = P.Course_ID
Inner Join learners L on P.Learner_ID = L.Learner_ID
group by C.Category;

Select L.Learner_ID, L.Full_Name, Count( Distinct C.Category) as Total_Categories from Learners L
Inner Join Purchases P on L.Learner_ID = P.Learner_ID
Inner Join Courses C on P.Course_ID = C.Course_ID
group by L.Learner_ID, L.Full_Name
Having Total_Categories > 1;

Select C.Course_Id, C.Course_name, P.Purchase_Id from Courses C
Left Join Purchases P on P.Course_Id = C.Course_ID
Where P.Purchase_ID is null;

Select Learner_ID, Full_Name, Total_Spending
From (Select L.Learner_Id, L.Full_Name, sum(P.Quantity*C.Unit_Price) as Total_Spending from Learners L
		Inner Join Purchases P on P.Learner_ID = L.Learner_ID
		Inner Join Courses C on P.Course_ID = C.Course_ID
		group by L.Learner_ID, L.Full_Name) as Learners_Spending
Where Total_Spending > ( select Avg(Total_Spending) 
	From ( select sum(P.Quantity*C.Unit_Price) as Total_Spending
			From Purchases P
            Inner Join Courses C on P.Course_ID = C.Course_ID
            group by P.Learner_ID ) As Avg_Spending
		 );

Select * from Courses
Where Unit_Price > Any ( Select Unit_Price from Courses where Category = "Beginner") and Category <> "Beginner";

Select L.Learner_Id, L.Full_Name, L.Country, sum(P.Quantity*C.Unit_Price) as Total_Spending from Learners L
Inner Join Purchases P on P.Learner_ID = L.Learner_ID
Inner Join Courses C on P.Course_ID = C.Course_ID
group by L.Learner_ID, L.Full_Name, L.Country
having Total_Spending > ( SELECT AVG(Learner_Spending.Total_Spending)
    FROM ( SELECT L2.Learner_ID, L2.Country, SUM(P2.Quantity * C2.Unit_Price) AS Total_Spending FROM Learners L2
    INNER JOIN Purchases P2 ON L2.Learner_ID = P2.Learner_ID
    INNER JOIN Courses C2 ON P2.Course_ID = C2.Course_ID
    GROUP BY L2.Learner_ID, L2.Country ) AS Learner_Spending
    WHERE Learner_Spending.Country = L.Country
);

With Learner_Spending as (
	select L.Learner_Id, L.Full_Name, L.Country, sum(P.Quantity*C.Unit_Price) as Total_Spending from Learners L
    Inner Join Purchases P on P.Learner_ID = L.Learner_ID
    Inner Join Courses C on P.Course_ID = C.Course_ID
    group by L.Learner_ID, L.Full_Name, L.Country)
    Select * from Learner_Spending
    where Total_Spending > 10000;
    
with Learner_Spending as ( 
	select L.learner_ID, L.Full_name, L.Country, Sum(P.Quantity*C.Unit_Price) as Total_Spending from Learners L
    Inner Join Purchases P on P.Learner_ID = L.Learner_ID
    Inner Join Courses C on P.Course_ID = C.Course_ID
    group by L.Learner_ID, L.Full_Name, L.Country)
    select Learner_Spending.Learner_ID, Learner_Spending.Full_Name, Learner_Spending.Country, Learner_Spending.Total_Spending,
    CASE
    WHEN Total_Spending > 15000 THEN 'High Value'
    WHEN Total_Spending between 8000 and 15000 THEN 'Medium Value'
    ELSE 'Low Value'
END AS Learner_Category from Learner_Spending;

select C.Course_ID, C.Course_Name, ifnull (Count(P.Purchase_ID), 0) as Purchase_Count from Courses C
Left Join Purchases P on P.Course_ID = C.Course_ID
group by C.Course_ID, C.Course_Name;

Create view Category_Performance_View_New as
select C.Category, Sum(P.Quantity*C.Unit_Price) as Total_Revenue,
Count(P.Purchase_ID) as Purchase_Count, Round(Sum(P.Quantity*C.Unit_Price)/Count(P.Purchase_ID),2) as Average_Revenue_Per_Purchase
From Courses C
inner join Purchases P on P.course_ID = C.Course_ID
group by C.Category;

Select * from Category_Performance_View_New;
