USE [P418_Import];
GO

CREATE OR ALTER PROCEDURE [dbo].[sp_InsertSchedule]
    @LessonID     BIGINT,
    @GroupId      INT,
    @DisciplineId SMALLINT,
    @TeacherId    SMALLINT,
    @Date         DATE = NULL,
    @Time         TIME(0) = NULL,
    @Spent        BIT = 0
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO [dbo].[Schedule]
    (
        [lesson_id],
        [group],
        [discipline],
        [teacher],
        [date],
        [time],
        [spent]
    )
    VALUES
    (
        @LessonID,
        @GroupId,
        @DisciplineId,
        @TeacherId,
        @Date,
        @Time,
        @Spent
    );

    SELECT CAST(SCOPE_IDENTITY() AS BIGINT) AS [lesson_id];
END;
GO