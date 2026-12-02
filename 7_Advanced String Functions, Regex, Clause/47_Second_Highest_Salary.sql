SELECT (
    SELECT salary 
    FROM (
        SELECT 
            salary,
            DENSE_RANK() OVER (ORDER BY salary DESC) AS ranks
        FROM Employee
    ) AS Ranked
    WHERE ranks = 2
) AS SecondHighestSalary;