Hospital Appointment & Patient Flow Analytics


Project Overview

Hospitals generate operational data every day, but management needs meaningful information from that data. This project analyzes:

Doctor workload

Department demand

Patient waiting time

Appointment cancellations and no-shows

Hospital revenue

Pending payments

Repeat patients

Duplicate patient records

Doctor double-bookings

The goal is to demonstrate that SQL can be used not only to retrieve data, but also to solve real-world business problems.




Technologies

MySQL

MySQL Workbench

SQL

Excel

GitHub




Relationships


Departments
     |
     +-- Doctors
            |
            +-- Appointments ---- Patients
                    |
                    +-- Visits
                          |
                          +-- Prescriptions
                          |
                          +-- Payments




SQL Concepts Demonstrated

Basic SQL

SELECT

WHERE

LIKE

ORDER BY

Aggregation

COUNT()

SUM()

AVG()

ROUND()

Data Analysis

GROUP BY

HAVING

CASE

Joins

INNER JOIN

LEFT JOIN

Advanced Beginner SQL

Subqueries

Window functions

RANK()

Data Quality

Duplicate detection

Double-booking detection

NULL handling




Example Questions Answered


Which doctor has the highest appointment workload?

Which department receives the most appointments?

What is the average patient waiting time?

What percentage of appointments are no-shows?

What percentage are cancelled?

Which department generates the most revenue?

Which patients visit repeatedly?

Are there duplicate patient contact details?

Are any doctors double-booked?

Which payments are pending?



Learning Outcomes


This project demonstrates practical experience with:


Relational database design

Primary and foreign keys

Multi-table JOINs

Aggregate analysis

GROUP BY and HAVING

Subqueries

Window functions

Data-quality checks

Translating business problems into SQL



Project Summary

Hospital Appointment & Patient Flow Analytics converts hospital operational data into actionable information. Instead of focusing on a large number of unnecessary SQL queries, the project uses a focused set of practical queries addressing doctor workload, department demand, patient waiting time, appointment efficiency, revenue, payments and data quality.