SELECT
    employeeid::int AS employee_id,
    trim(firstname) AS first_name,
    trim(lastname) AS last_name
FROM {{ source('bronze', 'employees') }}
