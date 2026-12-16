USE P418_DDL_HOME;

SELECT
			[Дисциплина]				=	discipline_name,
			[Количество преподавателей]	=	COUNT(teacher)
FROM		Disciplines,TeachersDisciplinesRelation
WHERE		discipline	=	discipline_id
GROUP BY	discipline_name