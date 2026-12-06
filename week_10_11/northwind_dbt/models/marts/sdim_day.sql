SELECT iso_day AS day_id, iso_day, day_name
FROM (VALUES (1,'Pondelok'),(2,'Utorok'),(3,'Streda'),(4,'Štvrtok'),
             (5,'Piatok'),(6,'Sobota'),(7,'Nedeľa')) AS d(iso_day,day_name)
