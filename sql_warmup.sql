-- W01 D5：SQL 热身练习
-- 教程：https://liaoxuefeng.com/books/sql/
-- 在线练习：https://liaoxuefeng.com/books/sql/sql-online/index.html
-- 数据表：students(id, name, gender, score, class_id)
-- 使用方法：在教程在线 SQL 页面逐条复制运行；刷新页面会重置数据。

-- 1. 基本查询：查看学生的姓名、性别、分数和班级编号
SELECT id, name, gender, score, class_id
FROM students;

-- 2. 投影查询：只查看姓名和分数
SELECT name, score
FROM students;

-- 3. 条件查询：查看分数大于或等于 80 分的学生
SELECT id, name, score
FROM students
WHERE score >= 80;

-- 4. 条件查询：查看分数等于 80 分的学生
SELECT id, name, score
FROM students
WHERE score = 80;

-- 5. 组合条件：查看 1 班且分数大于或等于 80 分的学生
SELECT id, name, gender, score, class_id
FROM students
WHERE class_id = 1 AND score >= 80;

-- 6. OR 条件：查看分数大于或等于 90 分，或者 2 班的学生
SELECT id, name, score, class_id
FROM students
WHERE score >= 90 OR class_id = 2;

-- 7. 范围查询：查看分数在 60 到 80 分之间（含端点）的学生
SELECT id, name, score
FROM students
WHERE score BETWEEN 60 AND 80;

-- 8. 模糊查询：查看姓名以“孙”开头的学生
SELECT id, name, score
FROM students
WHERE name LIKE '孙%';

-- 9. 排序与限制：查看分数最高的前 3 名学生
SELECT id, name, score
FROM students
ORDER BY score DESC
LIMIT 3;

-- 10. 聚合查询：统计及格（分数大于或等于 60）的学生人数
SELECT COUNT(*) AS passed_count
FROM students
WHERE score >= 60;
