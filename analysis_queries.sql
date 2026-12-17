-- =====================================================
-- HEALTHCARE OPERATIONS DATA ANALYSIS
-- Author: Sidney Wellons
-- Tools: Oracle SQL, Oracle APEX
-- Project: Healthcare-SQL-Analysis
-- =====================================================
--
-- PROJECT OVERVIEW
-- This project analyzes healthcare appointment activity,
-- doctor appointment distribution, organizational
-- departments, and treatment documentation.
--
-- The analysis uses existing Oracle APEX database tables.
-- No patient names or clinical notes are exported.
--
-- =====================================================


-- =====================================================
-- QUERY 1: APPOINTMENT STATUS ANALYSIS
-- Purpose: Calculate appointment counts and percentages
-- for each appointment status.
-- =====================================================

SELECT
    STATUS,
    COUNT(*) AS TOTAL_APPOINTMENTS,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM APPOINTMENTS),
        2
    ) AS PERCENTAGE
FROM APPOINTMENTS
GROUP BY STATUS
ORDER BY TOTAL_APPOINTMENTS DESC;


-- =====================================================
-- QUERY 2: MONTHLY APPOINTMENT TRENDS
-- Purpose: Examine monthly appointment activity and
-- compare completed, cancelled, and scheduled visits.
-- =====================================================

SELECT
    TO_CHAR(APPOINTMENTDATE, 'YYYY-MM')
        AS APPOINTMENT_MONTH,
    COUNT(*) AS TOTAL_APPOINTMENTS,
    SUM(CASE
        WHEN STATUS = 'Completed' THEN 1
        ELSE 0
    END) AS COMPLETED,
    SUM(CASE
        WHEN STATUS = 'Cancelled' THEN 1
        ELSE 0
    END) AS CANCELLED,
    SUM(CASE
        WHEN STATUS = 'Scheduled' THEN 1
        ELSE 0
    END) AS SCHEDULED
FROM APPOINTMENTS
GROUP BY TO_CHAR(APPOINTMENTDATE, 'YYYY-MM')
ORDER BY APPOINTMENT_MONTH;


-- =====================================================
-- QUERY 3: DOCTOR WORKLOAD ANALYSIS
-- Purpose: Compare appointment volumes and status
-- distributions across doctors.
-- =====================================================

SELECT
    DOCTORID,
    COUNT(*) AS TOTAL_APPOINTMENTS,
    SUM(CASE
        WHEN STATUS = 'Completed' THEN 1
        ELSE 0
    END) AS COMPLETED,
    SUM(CASE
        WHEN STATUS = 'Cancelled' THEN 1
        ELSE 0
    END) AS CANCELLED,
    SUM(CASE
        WHEN STATUS = 'Scheduled' THEN 1
        ELSE 0
    END) AS SCHEDULED
FROM APPOINTMENTS
GROUP BY DOCTORID
ORDER BY TOTAL_APPOINTMENTS DESC;


-- =====================================================
-- QUERY 4: DEPARTMENT OVERVIEW
-- Purpose: Examine organizational departments
-- and their recorded locations.
-- =====================================================

SELECT
    DEPARTMENT_ID,
    DEPARTMENT_NAME,
    LOCATION
FROM DEPARTMENTS
ORDER BY DEPARTMENT_NAME;


-- =====================================================
-- QUERY 5: DATABASE RELATIONSHIP INVESTIGATION
-- Purpose: Identify columns that may connect
-- organizational and healthcare tables.
-- =====================================================

SELECT
    TABLE_NAME,
    COLUMN_NAME,
    DATA_TYPE
FROM USER_TAB_COLUMNS
WHERE TABLE_NAME IN (
    'ASSIGNMENTS',
    'EMPLOYEES',
    'JOBS',
    'PATIENTS',
    'TREATMENTS'
)
AND (
    UPPER(COLUMN_NAME) LIKE '%DEPART%'
    OR UPPER(COLUMN_NAME) LIKE '%DOCTOR%'
    OR UPPER(COLUMN_NAME) LIKE '%EMPLOYEE%'
    OR UPPER(COLUMN_NAME) LIKE '%TREAT%'
    OR UPPER(COLUMN_NAME) LIKE '%APPOINT%'
)
ORDER BY TABLE_NAME, COLUMN_NAME;


-- =====================================================
-- QUERY 6: APPOINTMENT AND TREATMENT ANALYSIS
-- Purpose: Compare treatment record counts across
-- appointment statuses using a LEFT JOIN.
-- =====================================================

SELECT
    A.STATUS,
    COUNT(DISTINCT A.APPOINTMENTID)
        AS TOTAL_APPOINTMENTS,
    COUNT(T.TREATMENTID)
        AS TOTAL_TREATMENTS
FROM APPOINTMENTS A
LEFT JOIN TREATMENTS T
    ON A.APPOINTMENTID = T.APPOINTMENTID
GROUP BY A.STATUS
ORDER BY TOTAL_APPOINTMENTS DESC;


-- =====================================================
-- QUERY 7: TREATMENT DOCUMENTATION ANALYSIS
-- Purpose: Identify completed appointments with
-- and without associated treatment records.
-- =====================================================

SELECT
    COUNT(DISTINCT A.APPOINTMENTID)
        AS COMPLETED_APPOINTMENTS,
    COUNT(DISTINCT CASE
        WHEN T.TREATMENTID IS NOT NULL
        THEN A.APPOINTMENTID
    END) AS APPOINTMENTS_WITH_TREATMENTS,
    COUNT(DISTINCT CASE
        WHEN T.TREATMENTID IS NULL
        THEN A.APPOINTMENTID
    END) AS APPOINTMENTS_WITHOUT_TREATMENTS
FROM APPOINTMENTS A
LEFT JOIN TREATMENTS T
    ON A.APPOINTMENTID = T.APPOINTMENTID
WHERE A.STATUS = 'Completed';


-- =====================================================
-- QUERY 8: TREATMENT RECORDS PER APPOINTMENT
-- Purpose: Count matching treatment records for
-- each appointment using an INNER JOIN.
-- =====================================================

SELECT
    A.APPOINTMENTID,
    A.STATUS,
    COUNT(T.TREATMENTID) AS TOTAL_TREATMENTS
FROM APPOINTMENTS A
INNER JOIN TREATMENTS T
    ON A.APPOINTMENTID = T.APPOINTMENTID
GROUP BY
    A.APPOINTMENTID,
    A.STATUS
ORDER BY TOTAL_TREATMENTS DESC;


-- =====================================================
-- ANALYTICAL LIMITATIONS
--
-- 1. The available department records represent
--    administrative organizational units.
--
-- 2. No verified relationship was established between
--    clinical appointments and departments.
--
-- 3. Treatment records do not include cost information.
--    Therefore, treatment revenue was not calculated.
--
-- 4. Missing treatment records do not automatically
--    indicate incomplete clinical care.
--
-- 5. Appointment counts alone do not measure actual
--    physician workload or performance.
--
-- =====================================================
-- END OF ANALYSIS
-- =====================================================
