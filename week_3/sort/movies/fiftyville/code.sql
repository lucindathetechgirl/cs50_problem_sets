SELECT flights.id, flights.hour, flights.minute, airports.city
FROM flights
JOIN airports ON flights.destination_airport_id = airports.id
WHERE flights.year = 2025 AND flights.month = 7 AND flights.day = 29
  AND flights.origin_airport_id =
  (
      SELECT id
      FROM airports
      WHERE city = 'Fiftyville'
  )
ORDER BY flights.hour, flights.minute
LIMIT 1;




SELECT people.name
FROM people
JOIN bank_accounts ON people.id = bank_accounts.person_id
WHERE bank_accounts.account_number IN
(
    SELECT account_number
    FROM atm_transactions
    WHERE year = 2025 AND month = 7 AND day = 28
      AND atm_location = 'Leggett Street'
      AND transaction_type = 'withdraw'
)
AND people.license_plate IN
(
    SELECT license_plate
    FROM bakery_security_logs
    WHERE year = 2025 AND month = 7 AND day = 28
      AND hour = 10 AND minute BETWEEN 15 AND 25
      AND activity = 'exit'
)
AND people.phone_number IN
(
    SELECT caller
    FROM phone_calls
    WHERE year = 2025 AND month = 7 AND day = 28
      AND duration < 60
)
AND people.passport_number IN
(
    SELECT passport_number
    FROM passengers
    WHERE flight_id = FLIGHT_ID
);




SELECT name
FROM people
WHERE phone_number =
(
    SELECT receiver
    FROM phone_calls
    WHERE year = 2025 AND month = 7 AND day = 28
      AND duration < 60
      AND caller =
      (
          SELECT phone_number
          FROM people
          WHERE name = 'Bruce'
      )
);




