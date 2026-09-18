-- Q1.テーブル追加

CREATE TABLE departments (
  department_id INT unsigned NOT NULL auto_increment PRIMARY KEY,
  name varchar(20) NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);


-- Q2.カラム追加

ALTER TABLE people
ADD COLUMN department_id INT unsigned AFTER email;


-- Q3-1.レコード追加

INSERT INTO departments (name)
VALUES 
('営業'),
('開発'),
('経理'),
('人事'),
('情報システム');


-- Q3-2.レコード追加

INSERT INTO people (name, email, age, gender, department_id)
VALUES
('山田太郎', 'yamada@gizumo.jp', 28, 1, 1),
('佐藤花子', 'sato@gizumo.jp', 31, 2, 1),
('鈴木一郎', 'suzuki2@gizumo.jp', 35, 1, 1),

('高橋美咲', 'takahashi@gizumo.jp', 26, 2, 2),
('伊藤健太', 'ito@gizumo.jp', 29, 1, 2),
('渡辺彩', 'watanabe@gizumo.jp', 32, 2, 2),
('中村翔太', 'nakamura@gizumo.jp', 27, 1, 2),

('小林直子', 'kobayashi@gizumo.jp', 38, 2, 3),
('加藤大輔', 'kato@gizumo.jp', 34, 1, 4),
('吉田麻衣', 'yoshida@gizumo.jp', 30, 2, 5);


-- Q3-3.レコード追加

INSERT INTO reports (person_id, content)
VALUES
(7, 'HTMLの基本構造について復習しました。'),
(8, 'CSSのFlexboxについて学習しました。'),
(9, 'JavaScriptの変数と型を確認しました。'),
(10, 'MySQLのSELECT文を練習しました。'),
(11, 'Gitのブランチ操作について復習しました。'),
(12, 'SQLのJOINを使った結合を学習しました。'),
(13, 'GROUP BYを使った集計を練習しました。'),
(14, '外部キーと主キーの違いを確認しました。'),
(15, 'UPDATE文を使ったデータ更新を学びました。'),
(16, 'INSERT文で複数レコードを追加しました。');


-- Q4.レコード更新

UPDATE people
SET department_id = 1
WHERE person_id = 1 AND department_id IS NULL;

UPDATE people
SET department_id = 2
WHERE person_id = 2 AND department_id IS NULL;

UPDATE people
SET department_id = 3
WHERE person_id = 3 AND department_id IS NULL;

UPDATE people
SET department_id = 4
WHERE person_id = 4 AND department_id IS NULL;

UPDATE people
SET department_id = 5
WHERE person_id = 6 AND department_id IS NULL;


-- Q5.年齢の降順で男性の名前と年齢を取得してください。

SELECT name, age
FROM people
WHERE gender = 1
ORDER BY age DESC;


-- Q6.テーブル・レコード・カラムという3つの単語を適切に使用して、
   -- 下記のSQL文を日本語で説明してください。

-- SELECT
--   `name`, `email`, `age`
-- FROM
--   `people`
-- WHERE
--   `department_id` = 1
-- ORDER BY
--   `created_at`;

-- people(テーブル)から、department_id(カラム)の値が1のレコードを抽出する。
-- 抽出したレコードから、name、email、age(カラム)のデータを抽出し
-- created_at(カラム)の昇順で取得する。


-- Q7.20代の女性と40代の男性の名前一覧を取得してください。

SELECT name
FROM people
WHERE 
  (age BETWEEN 20 AND 29 AND gender = 2)
  OR
  (age BETWEEN 40 AND 49 AND gender = 1);


-- Q8.営業部に所属する人だけを年齢の昇順で取得してください。
      -- 営業部 = department_id 1

SELECT *
FROM people
WHERE
  `department_id` = 1
ORDER BY
  `age` ASC;


-- Q9.開発部に所属している女性の平均年齢を取得してください。
   -- 開発部 = department_id 2
   -- カラム名はaverage_ageとなるようにしましょう

SELECT AVG(age) AS average_age
FROM people
WHERE
  `gender` = 2
AND
  `department_id` = 2;


-- Q10. 名前と部署名とその人が提出した日報の内容を同時に取得してください。
    -- （日報を提出していない人は含めない）

SELECT
  p.name,
  d.name AS department_name,
  r.content
FROM
  people AS p
INNER JOIN
  departments AS d
ON
  p.department_id = d.department_id
INNER JOIN
  reports AS r
ON
  p.person_id = r.person_id;


-- Q11. 日報を一つも提出していない人の名前一覧を取得してください。

SELECT 
  p.name
FROM
  people AS p
LEFT JOIN
  reports AS r
ON
  p.person_id = r.person_id
WHERE
  r.report_id IS NULL;












