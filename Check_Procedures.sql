--SQLQuery0 - Check procedures.sql
SET DATEFIRST 1;
USE P418_Import;

--DELETE FROM Schedule;

--EXEC sp_InsertSchedule N'P_418', N'Процедурное%C++', N'Олег', N'2025-03-03'
--EXEC sp_InsertSchedule N'P_418', N'Объектно%C++', N'Олег', N'2025-05-23'
--EXEC sp_InsertSchedule N'P_418', N'%UML%', N'Олег', N'2025-05-23'
EXEC dbo.sp_SelectScheduleFor 1;
--EXEC [dbo].[sp_InsertSchedule]
--    @LessonId = 1,
--    @GroupId = 1,
--    @DisciplineId = 12,
--    @TeacherId = 5,
--    @Date = '2026-12-23',
--    @Time = '09:00:00',
----    @Spent = 0;
--SELECT COUNT(*) FROM Schedule;