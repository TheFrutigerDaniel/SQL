SET DATEFIRST 1;
USE P418_Import;

DELETE FROM Schedule;

EXEC sp_SelectSchedule

SELECT COUNT(*) FROM Schedule;