--SQLQuery2 - sp_InsertSchedule.sql
SET DATEFIRST 1;
USE P418_Import;
GO

CREATE OR ALTER PROCEDURE sp_InsertSchedule
    @group_name      NVARCHAR(10),
    @discipline_name NVARCHAR(150),
    @teacher_name    NVARCHAR(50),
    @start_date      DATE
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @group INT = (
        SELECT TOP (1) group_id
        FROM Groups
        WHERE group_name = @group_name
    );

    DECLARE @discipline SMALLINT = (
        SELECT TOP (1) discipline_id
        FROM Disciplines
        WHERE discipline_name LIKE @discipline_name
    );

    DECLARE @number_of_lessons TINYINT = (
        SELECT number_of_lessons
        FROM Disciplines
        WHERE discipline_id = @discipline
    );

    DECLARE @teacher SMALLINT = (
        SELECT TOP (1) teacher_id
        FROM Teachers
        WHERE first_name = @teacher_name
           OR last_name = @teacher_name
    );

    DECLARE @start_time TIME = (
        SELECT start_time
        FROM Groups
        WHERE group_id = @group
    );

    -- Проверяем, что все нужные данные найдены и не равны NULL
    IF @group IS NULL
    BEGIN
        RAISERROR(N'Группа "%s" не найдена.', 16, 1, @group_name);
        RETURN;
    END;

    IF @discipline IS NULL OR @number_of_lessons IS NULL
    BEGIN
        RAISERROR(N'Дисциплина "%s" не найдена или не задано количество занятий.', 16, 1, @discipline_name);
        RETURN;
    END;

    IF @teacher IS NULL
    BEGIN
        RAISERROR(N'Преподаватель "%s" не найден.', 16, 1, @teacher_name);
        RETURN;
    END;

    IF @start_time IS NULL
    BEGIN
        RAISERROR(N'У группы "%s" не задано время начала занятий (start_time).', 16, 1, @group_name);
        RETURN;
    END;

    DECLARE @lesson_number TINYINT = (
        SELECT COUNT(lesson_id)
        FROM Schedule
        WHERE [group] = @group
          AND discipline = @discipline
    );

    DECLARE @date DATE = @start_date;
    DECLARE @time TIME = @start_time;

    WHILE @lesson_number < @number_of_lessons
    BEGIN
        EXEC sp_InsertLesson @group, @discipline, @teacher, @date, @time OUTPUT, @lesson_number OUTPUT;

        IF @lesson_number < @number_of_lessons
        BEGIN
            EXEC sp_InsertLesson @group, @discipline, @teacher, @date, @time OUTPUT, @lesson_number OUTPUT;
        END;

        SET @date = DATEADD(DAY, IIF(DATEPART(WEEKDAY, @date) = 5, 3, 2), @date);
        SET @time = @start_time;
    END;
END;
GO