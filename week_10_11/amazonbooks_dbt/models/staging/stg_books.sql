WITH clean AS (
    SELECT trim(isbn) AS isbn, trim(title) AS title,
           nullif(trim(author), '') AS author,
           CASE WHEN trim(release_year) ~ '^[0-9]{4}$' THEN trim(release_year)::int END AS release_year,
           nullif(trim(publisher), '') AS publisher
    FROM {{ source('bronze', 'books') }}
)
SELECT DISTINCT ON (isbn) isbn, title, author, release_year, publisher
FROM clean
ORDER BY isbn, (release_year IS NULL), (author IS NULL), (publisher IS NULL),
         title COLLATE "C", author COLLATE "C", release_year, publisher COLLATE "C"
