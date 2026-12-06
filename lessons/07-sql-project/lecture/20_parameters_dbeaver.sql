-- СЛАЙД 20. Тот же запрос с именованным параметром DBeaver.
-- Оранжевая кнопка Execute SQL query. В диалоге min_loan_amount = 1000000.
-- На слайде Python/SQLite использует один позиционный знак ?.
SELECT COUNT(*) AS n
FROM decisions
WHERE loan_amount > :min_loan_amount;
