USE P418_Import;
GO

-- 1. Смотрим, что сейчас лежит в столбце
SELECT * FROM Groups;

-- 2. Очищаем старые значения (если в столбце сейчас мусор/даты, а не время)
-- или сначала меняем тип через промежуточный VARCHAR
ALTER TABLE Groups
ALTER COLUMN start_time NVARCHAR(20) NULL;
GO

-- Если нужно, прописываем правильное время, например:
-- UPDATE Groups SET start_time = '09:00:00';

-- 3. Меняем тип обратно на TIME
ALTER TABLE Groups
ALTER COLUMN start_time TIME NULL; -- или TIME NOT NULL, если там нет NULL