-- SQL Coding Practice
-- Topic: Date Functions

-- 1. Current Date
SELECT DATE('now') AS CurrentDate;

-- 2. Current Date and Time
SELECT DATETIME('now') AS CurrentDateTime;

-- 3. Extract Year
SELECT STRFTIME('%Y', 'now') AS CurrentYear;

-- 4. Extract Month
SELECT STRFTIME('%m', 'now') AS CurrentMonth;

-- 5. Extract Day
SELECT STRFTIME('%d', 'now') AS CurrentDay;

-- 6. Add 7 Days
SELECT DATE('now', '+7 days') AS AfterSevenDays;

-- 7. Subtract 7 Days
SELECT DATE('now', '-7 days') AS BeforeSevenDays;