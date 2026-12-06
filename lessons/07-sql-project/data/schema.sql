PRAGMA foreign_keys=ON;
CREATE TABLE organizations (lei TEXT NOT NULL, activity_year INTEGER NOT NULL,
 organization_name TEXT NOT NULL, PRIMARY KEY(lei,activity_year));
CREATE TABLE decisions (source_row INTEGER PRIMARY KEY, activity_year INTEGER NOT NULL,
 lei TEXT NOT NULL, county_code TEXT NOT NULL,
 action_taken INTEGER NOT NULL CHECK(action_taken IN(1,2,3)),
 loan_amount REAL NOT NULL, income REAL,
 FOREIGN KEY(lei,activity_year) REFERENCES organizations(lei,activity_year));
CREATE INDEX decisions_org_year ON decisions(lei,activity_year);

-- Условные таблицы из схем актуальной лекции:
CREATE TABLE "покупки" (товар TEXT NOT NULL, цена REAL NOT NULL);
CREATE TABLE "покупки_группировка" (товар TEXT NOT NULL, цена REAL NOT NULL);
CREATE TABLE "доходы_пример" (запись TEXT PRIMARY KEY, доход REAL);
CREATE TABLE "покупки_join" (покупка INTEGER PRIMARY KEY, код TEXT NOT NULL);
CREATE TABLE "магазины" (код TEXT PRIMARY KEY, название TEXT NOT NULL);
CREATE TABLE "покупки_повторы" (покупка INTEGER PRIMARY KEY, код TEXT NOT NULL);
CREATE TABLE "магазины_повторы" (код TEXT NOT NULL, название TEXT NOT NULL);
