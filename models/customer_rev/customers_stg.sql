{{ config(materialized='table') }}

Select
    CustomerID,
    FirstName,
    LastName,
    Email,
    Phone,
    Address,
    City,
    State,
    ZipCode,
    Updated_at,
    CONCAT(FirstName, ' ', LastName) As CustomerName
FROM
    {{ source('landing', 'customers') }}