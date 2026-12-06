SELECT id AS part_id, label AS part_of_day
FROM (VALUES (1,'Noc'),(2,'Ráno'),(3,'Popoludnie'),(4,'Večer')) AS p(id,label)
