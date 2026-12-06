SELECT month_start, rating_count, average_rating
FROM amazonbooks_reporting.rpt_ratings_by_month ORDER BY month_start;

SELECT education_level, rating_count, average_rating
FROM amazonbooks_reporting.rpt_ratings_by_education
ORDER BY rating_count DESC, education_level;

SELECT publisher, rating_count, average_rating
FROM amazonbooks_reporting.rpt_ratings_by_publisher
ORDER BY rating_count DESC, publisher LIMIT 10;
