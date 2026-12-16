USE P418_ALL_IN_ONE;

INSERT Groups
		(group_name, group_id, [start_date], start_time, learning_days, direction)
VALUES
		(N'SPU_411',	N'2024-10-18', N'09:00',	32, 1),
		(N'PV_521',		N'2025-01-20', N'18:30',	21, 1),
		(N'P_418',		N'2025-03-03', N'10:00',	21, 1),
		(N'P_421',		N'2025-11-04', N'14:00',	42, 1),
		(N'PV_522',		N'2025-12-09', N'18:30',	42, 1),
		(N'S_418',		N'2025-03-03', N'10:00',	21, 2),
		(N'D_418',		N'2025-03-03', N'10:00',	21, 3)
;

SELECT * FROM Groups;