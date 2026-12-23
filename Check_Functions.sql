SET DATEFIRST 1;
USE P418_Import;

PRINT dbo.GetNewYearHolidaysStartDate(2022);
PRINT dbo.GetSummerHolidaysStartDate(2023);
PRINT dbo.GetEasterDate(2021);