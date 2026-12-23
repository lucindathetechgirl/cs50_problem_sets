--Part 1:
-- 13. Names of all people who starred in a movie in which Kevin Bacon also starred

--Part 2
SELECT COUNT(name)
FROM people
WHERE id IN (

--Part 3
    SELECT person_id
    FROM stars
    WHERE movie_id IN (

--Part 4
        SELECT movie_id
        FROM stars
        WHERE person_id = (

--Part 5
            SELECT id
            FROM people
            WHERE name = 'Kevin Bacon'
            AND birth = 1958
        )
    )
)
--Part 6
AND id != (
    SELECT id
    FROM people
    WHERE name = 'Kevin Bacon'
    AND birth = 1958
);
