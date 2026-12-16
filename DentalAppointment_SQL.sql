--Selecting all 
SELECT *
FROM DentalAppointment

--validating data , dataset has 300 rows
SELECT COUNT(*) AS total_rows
FROM DentalAppointment;  

--checking for any duplicate IDs , no duplicates
SELECT Appointment_ID, COUNT(*) AS duplicate_Id
FROM DentalAppointment
GROUP by Appointment_ID
HAVING COUNT(*) > 1;

--checking no show values/ there are 260 attended and 60 no shows
SELECT No_Show, COUNT(*) AS NoShow_count
FROM DentalAppointment
GROUP BY No_Show;

--checking total no shows / 18.8% no show rate
SELECT
	COUNT(*) AS Total_Appointments,
	SUM(No_Show) AS Total_No_Shows,
	ROUND(100 * SUM(No_Show) / COUNT(*), 1) AS No_Show_Rate
FROM DentalAppointment;

--checking no show by provider, Dr. Nguyen has the highest rate
SELECT Provider,
COUNT(*) AS Appointments,
SUM(No_Show) AS No_Shows,
ROUND (100 * SUM(No_Show) / COUNT(*), 1) AS No_Show_Rate
FROM DentalAppointment
GROUP BY Provider
ORDER BY No_SHow_Rate DESC;

--checking no show by month
SELECT
DATEPART(MONTH, Appointment_Date) AS Month_Num,
DATENAME(MONTH, Appointment_Date) AS Month_Name,
COUNT(*) AS Total_Appointment,
SUM(No_Show) AS No_Shows,
ROUND(100 * SUM(No_Show) / COUNT(*), 1) AS No_Show_Rate
FROM DentalAppointment
GROUP BY DATEPART(MONTH, Appointment_Date), DATENAME(MONTH, Appointment_Date)
ORDER BY Month_Num;

--checking no show by week
SELECT
DATEPART(YEAR, Appointment_Date) AS Yr, 
DATEPART(WEEK, Appointment_Date) AS Week_Num, 
MIN(Appointment_Date) AS First_Appointments_In_Week,
COUNT(*) AS Appointments,
SUM(No_Show) As No_Shows,
ROUND(100 * SUM(No_Show) / COUNT(*), 1) AS No_Show_Rate
FROM DentalAppointment
GROUP BY DATEPART(YEAR, Appointment_Date), DATEPART(WEEK, Appointment_Date)
ORDER BY Yr, Week_Num;