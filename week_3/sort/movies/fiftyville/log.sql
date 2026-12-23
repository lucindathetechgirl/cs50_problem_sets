-- Keep a log of any SQL queries you execute as you solve the mystery.

-- INVESTIGATION 1
-- Find the crime scene report from July 28, 2025.
-- The theft happened on Humphrey Street.

SELECT *
FROM crime_scene_reports
WHERE year = 2025
AND month = 7
AND day = 28
AND street = 'Humphrey Street';

-- INVESTIGATION 2
-- Find interviews conducted on the day of the theft.
-- Three witnesses were interviewed.

SELECT *
FROM interviews
WHERE year = 2025
AND month = 7
AND day = 28;

-- INVESTIGATION 3
-- Find witnesses who mentioned the bakery.
-- These interviews may contain clues about the thief.

SELECT name, transcript FROM interviews WHERE year = 2025 AND month = 7 AND day = 28 AND transcript LIKE '%bakery%';
