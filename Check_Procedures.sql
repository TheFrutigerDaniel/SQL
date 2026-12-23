--SQLQuery0 - Check procedures.sql
SET DATEFIRST 1;
USE P418_Import;

--DELETE FROM Schedule;

EXEC sp_InsertSchedule 418, 418, 8, 8,;
--EXEC sp_InsertSchedule N'P_418', N'Объектно%C++', N'Олег', N'2025-05-23'
--EXEC sp_InsertSchedule N'P_418', N'%UML%', N'Олег', N'2025-05-23'
EXEC dbo.sp_SelectScheduleFor 418;
--SELECT COUNT(*) FROM Schedule;