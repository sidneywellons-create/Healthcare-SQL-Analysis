# Healthcare Operations Data Analysis

## Project Findings and Business Insights

**Analyst:** Sidney Wellons  
**Tools:** Oracle SQL, Oracle APEX  
**Project:** Healthcare SQL Analysis

## 1. Project Overview

This project examines healthcare appointment activity, physician appointment distribution, organizational departments, and treatment documentation using SQL.

The objective is to identify operational patterns, investigate data relationships, and demonstrate how database analysis can support informed healthcare management decisions.

The analysis includes 500 appointment records from an Oracle database.

## 2. Appointment Status Analysis

A total of 500 hospital appointments were analyzed.

**Results:**

- Cancelled: 226 appointments (45.2%)
- Scheduled: 180 appointments (36.0%)
- Completed: 94 appointments (18.8%)

**Key Finding:**

Cancelled appointments represented the largest category, accounting for 45.2% of all recorded appointments.

**Business Insight:**

The high proportion of cancelled appointments suggests an opportunity to investigate scheduling practices, cancellation patterns, and potential improvements to appointment management.

Additional data would be needed to determine why appointments were cancelled.

## 3. Monthly Appointment Trends

Appointment activity was examined across nine reporting months.

**Key Findings:**

- April 2026 recorded the highest appointment volume, with 68 appointments.
- April also recorded the highest number of cancellations, with 51.
- June and July 2026 each recorded 23 completed appointments.
- September, October, and December 2026 collectively contained 180 scheduled appointments.

**Business Insight:**

Monthly appointment reporting can help identify periods of higher scheduling activity and cancellation volume.

Comparing historical and upcoming appointments may also support future staffing and resource planning.

## 4. Doctor Appointment Distribution

SQL aggregation was used to compare appointment counts and statuses across individual doctors.

**Key Findings:**

- Several doctors in the displayed results had six assigned appointments.
- Appointment statuses varied across doctors.
- Some doctors had only scheduled appointments, while others had combinations of completed and cancelled appointments.

**Business Insight:**

Appointment distribution analysis provides a foundation for understanding physician scheduling patterns.

However, appointment counts alone cannot determine actual physician workload, productivity, or performance.

## 5. Department Overview

Four organizational departments were identified:

- Accounting
- Finance
- Management
- Marketing

**Key Finding:**

Available department records represented administrative business functions rather than identifiable clinical departments.

Additionally, one department had no recorded location.

**Business Insight:**

Database structure analysis revealed limitations in connecting healthcare appointment activity to organizational departments.

A verified relationship between clinical appointments and departments would be necessary before conducting department-level patient activity analysis.

## 6. Appointment and Treatment Analysis

SQL LEFT JOIN operations were used to connect appointment records with treatment records.

**Results:**

- Completed appointments: 94
- Cancelled appointments: 226
- Scheduled appointments: 180
- Treatment records matching completed appointments: 8
- Treatment records matching cancelled appointments: 0
- Treatment records matching scheduled appointments: 0

**Key Finding:**

All eight matching treatment records were associated with completed appointments.

Further analysis identified that these records were linked to a single appointment.

## 7. Treatment Documentation Analysis

Additional SQL queries examined completed appointments with and without matching treatment records.

**Results:**

- Completed appointments: 94
- Completed appointments with treatment records: 1
- Completed appointments without matching treatment records: 93

**Key Finding:**

Only one completed appointment had associated treatment records in the available analysis.

All eight matching treatment records belonged to that appointment.

**Business Insight:**

This finding highlights the importance of examining documentation patterns and validating relationships between healthcare database tables.

However, the absence of a matching treatment record does not establish that clinical care was incomplete or improperly documented.

## 8. Data Limitations

Several limitations were identified during the analysis:

1. Clinical appointments could not be reliably connected to administrative departments.
2. Treatment records did not include cost information.
3. Hospital revenue could not be calculated from the available treatment data.
4. Physician workload could not be fully evaluated using appointment counts alone.
5. Missing treatment records did not necessarily indicate incomplete healthcare documentation.

These limitations were considered when interpreting results and developing recommendations.

## 9. Recommendations

Based on the analysis, the following areas warrant further investigation:

**Appointment Management**
- Examine factors contributing to appointment cancellations.
- Investigate monthly cancellation patterns.
- Evaluate opportunities to improve scheduling efficiency.

**Physician Scheduling**
- Review appointment distribution across doctors.
- Consider additional workload indicators before evaluating staffing needs.

**Data Quality**
- Verify relationships between appointments and treatments.
- Investigate treatment documentation coverage.
- Improve documentation of relationships between relevant healthcare tables.

**Future Analysis**
- Incorporate verified clinical department information.
- Add appropriate financial data for revenue analysis.
- Develop dashboards to monitor appointment trends and operational indicators.

## 10. Conclusion

This project demonstrates the application of SQL to healthcare operations analysis.

Using Oracle SQL and Oracle APEX, the analysis examined 500 appointments, identified cancellation patterns, compared appointment activity across doctors, and investigated relationships between appointments and treatment records.

The project also demonstrated the importance of database exploration, data validation, and responsible interpretation of analytical findings.

**Technical Skills Demonstrated:**

- SQL querying
- Data aggregation
- GROUP BY and ORDER BY
- Conditional aggregation
- LEFT JOIN and INNER JOIN
- COUNT DISTINCT
- Date-based analysis
- Database relationship investigation
- Data quality assessment
- Business insight development
