USE P418_DDL_HOME;
SELECT
			[Направление обучения]		=	direction_name,
			[Количество групп]			=	COUNT(group_id),
			[Количество студентов]		=	COUNT(student_id)
FROM		Students, Groups, Directions
WHERE		direction	=	direction_id
AND			[group]		=	group_id
GROUP BY	direction_name
ORDER BY	[Количество групп]
;

SELECT
			[Направление обучения]		=	direction_name,
			[Количество групп]			=
			(SELECT COUNT(group_id) FROM Groups WHERE direction=direction_id),
			[Количество студентов]		=
			(
				SELECT COUNT(student_id)
				FROM Students,Groups
				WHERE [group]=group_id AND direction=direction_id
			)
FROM		Directions
;