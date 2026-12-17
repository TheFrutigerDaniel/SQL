USE P418_DDL_ALL_IN_ONE;

CREATE TABLE Directions (
    direction_id tinyint NOT NULL,
    direction_name nvarchar(150) NOT NULL,
    CONSTRAINT PK_Directions PRIMARY KEY (direction_id)
);

CREATE TABLE Disciplines (
    discipline_id smallint NOT NULL,
    discipline_name nvarchar(150) NOT NULL,
    number_of_lessons tinyint NOT NULL,
    CONSTRAINT PK_Disciplines PRIMARY KEY (discipline_id)
);

CREATE TABLE Teachers (
    teacher_id int NOT NULL,
    last_name nvarchar(50) NOT NULL,
    first_name nvarchar(50) NOT NULL,
    middle_name nvarchar(50) NULL,
    birth_date date NOT NULL,
    work_since date NOT NULL,
    rate int NOT NULL,
    CONSTRAINT PK_Teachers PRIMARY KEY (teacher_id)
);

-- 4. Группы
CREATE TABLE Groups (
    group_id int NOT NULL,
    group_name nvarchar(10) NOT NULL,
    start_date date NOT NULL,
    start_time time(0) NOT NULL,
    learning_days tinyint NOT NULL,
    direction tinyint NOT NULL,
    CONSTRAINT PK_Groups PRIMARY KEY (group_id),
    CONSTRAINT FK_Groups_Directions FOREIGN KEY (direction)
        REFERENCES Directions (direction_id)
);

CREATE TABLE Students (
    student_id int NOT NULL,
    last_name nvarchar(50) NOT NULL,
    first_name nvarchar(50) NOT NULL,
    middle_name nvarchar(50) NULL,
    birth_date date NOT NULL,
    [group] int NOT NULL,
    CONSTRAINT PK_Students PRIMARY KEY (student_id),
    CONSTRAINT FK_Students_Groups FOREIGN KEY ([group])
        REFERENCES Groups (group_id)
);

CREATE TABLE DisciplinesDirectionsRelation (
    discipline smallint NOT NULL,
    direction tinyint NOT NULL,
    CONSTRAINT PK_DisciplinesDirectionsRelation PRIMARY KEY (discipline, direction),
    CONSTRAINT FK_DDR_Disciplines FOREIGN KEY (discipline)
        REFERENCES Disciplines (discipline_id),
    CONSTRAINT FK_DDR_Directions FOREIGN KEY (direction)
        REFERENCES Directions (direction_id)
);

CREATE TABLE RequiredDisciplines (
    discipline smallint NOT NULL,
    required_discipline smallint NOT NULL,
    CONSTRAINT PK_RequiredDisciplines PRIMARY KEY (discipline, required_discipline),
    CONSTRAINT FK_ReqDisc_Discipline FOREIGN KEY (discipline)
        REFERENCES Disciplines (discipline_id),
    CONSTRAINT FK_ReqDisc_Required FOREIGN KEY (required_discipline)
        REFERENCES Disciplines (discipline_id)
);

CREATE TABLE DependentDisciplines (
    discipline smallint NOT NULL,
    dependent_discipline smallint NOT NULL,
    CONSTRAINT PK_DependentDisciplines PRIMARY KEY (discipline, dependent_discipline),
    CONSTRAINT FK_DepDisc_Discipline FOREIGN KEY (discipline)
        REFERENCES Disciplines (discipline_id),
    CONSTRAINT FK_DepDisc_Dependent FOREIGN KEY (dependent_discipline)
        REFERENCES Disciplines (discipline_id)
);

CREATE TABLE TeachersDisciplinesRelation (
    teacher int NOT NULL,
    discipline smallint NOT NULL,
    CONSTRAINT PK_TeachersDisciplinesRelation PRIMARY KEY (teacher, discipline),
    CONSTRAINT FK_TDR_Teachers FOREIGN KEY (teacher)
        REFERENCES Teachers (teacher_id),
    CONSTRAINT FK_TDR_Disciplines FOREIGN KEY (discipline)
        REFERENCES Disciplines (discipline_id)
);

CREATE TABLE Schedule (
    lesson_id int NOT NULL,
    [group] int NOT NULL,
    discipline smallint NOT NULL,
    teacher int NOT NULL,
    date date NOT NULL,
    time time(7) NOT NULL,
    spent bit NOT NULL,
    CONSTRAINT PK_Schedule PRIMARY KEY (lesson_id),
    CONSTRAINT FK_Schedule_Groups FOREIGN KEY ([group])
        REFERENCES Groups (group_id),
    CONSTRAINT FK_Schedule_Disciplines FOREIGN KEY (discipline)
        REFERENCES Disciplines (discipline_id),
    CONSTRAINT FK_Schedule_Teachers FOREIGN KEY (teacher)
        REFERENCES Teachers (teacher_id)
);

CREATE TABLE HomeWorks (
    lesson int NOT NULL,
    data varbinary(8000) NULL,
    URL nvarchar(512) NULL,
    days_to_complete tinyint NOT NULL,
    CONSTRAINT PK_HomeWorks PRIMARY KEY (lesson),
    CONSTRAINT FK_HomeWorks_Schedule FOREIGN KEY (lesson)
        REFERENCES Schedule (lesson_id)
);

CREATE TABLE HWresults (
    student int NOT NULL,
    home_work int NOT NULL,
    data varbinary(MAX) NULL,
    URL nvarchar(512) NULL,
    upload_time datetime2(0) NOT NULL,
    grade tinyint NULL,
    CONSTRAINT PK_HWresults PRIMARY KEY (student, home_work),
    CONSTRAINT FK_HWresults_Students FOREIGN KEY (student)
        REFERENCES Students (student_id),
    CONSTRAINT FK_HWresults_HomeWorks FOREIGN KEY (home_work)
        REFERENCES HomeWorks (lesson)
);

-- 13. Посещаемость и оценки за занятие
CREATE TABLE Attendance (
    student int NOT NULL,
    lesson int NOT NULL,
    grade_1 tinyint NULL,
    grade_2 tinyint NULL,
    CONSTRAINT PK_Attendance PRIMARY KEY (student, lesson),
    CONSTRAINT FK_Attendance_Students FOREIGN KEY (student)
        REFERENCES Students (student_id),
    CONSTRAINT FK_Attendance_Schedule FOREIGN KEY (lesson)
        REFERENCES Schedule (lesson_id)
);

CREATE TABLE Exams (
    student int NOT NULL,
    teacher int NOT NULL,
    discipline smallint NOT NULL,
    grade tinyint NOT NULL,
    date date NOT NULL,
    CONSTRAINT PK_Exams PRIMARY KEY (student, teacher, discipline),
    CONSTRAINT FK_Exams_Students FOREIGN KEY (student)
        REFERENCES Students (student_id),
    CONSTRAINT FK_Exams_Teachers FOREIGN KEY (teacher)
        REFERENCES Teachers (teacher_id),
    CONSTRAINT FK_Exams_Disciplines FOREIGN KEY (discipline)
        REFERENCES Disciplines (discipline_id)
);