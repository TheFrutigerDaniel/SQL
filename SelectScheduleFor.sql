-- sp.SelectScheduleFor.sql

USE P418_Import;
GO

CREATE OR ALTER PROCEDURE dbo.sp_SelectScheduleFor
    @GroupId INT
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
        [lesson_id],
        [group],
        [discipline],
        [teacher],
        [date],
        [time],
        [spent]
    FROM [dbo].[Schedule]
    WHERE [group] = @GroupId
    ORDER BY [date], [time], [lesson_id];
END;
GO