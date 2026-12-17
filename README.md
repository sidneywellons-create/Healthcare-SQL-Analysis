# Healthcare Operations SQL Analysis

### SQL Portfolio Project | Oracle SQL & Oracle APEX

**Analyst:** Sidney Wellons

## Project Overview

This project explores healthcare operational data using Oracle SQL
and Oracle APEX.

The analysis examines 500 appointment records to identify scheduling
patterns, appointment cancellations, physician appointment distribution,
and treatment documentation.

The project demonstrates SQL querying, relational database analysis,
data validation, and the development of business insights.

## Tools & Technologies

- Oracle SQL
- Oracle APEX
- GitHub
- SQL Data Aggregation
- Relational Database Joins
- Data Visualization
- Business Analytics

## Project Objectives

1. Analyze hospital appointment status distribution.
2. Identify monthly appointment trends.
3. Examine appointment distribution across doctors.
4. Explore available organizational departments.
5. Investigate relationships between appointments and treatments.
6. Identify potential data quality and documentation limitations.

## Key Findings

### Appointment Status Analysis

A total of 500 appointments were analyzed.

| Appointment Status | Total | Percentage |
|---|---:|---:|
| Cancelled | 226 | 45.2% |
| Scheduled | 180 | 36.0% |
| Completed | 94 | 18.8% |

**Finding:** Cancelled appointments represented the largest
appointment category.

### Monthly Appointment Trends

- April 2026 recorded 68 appointments, the highest monthly volume.
- April also recorded 51 cancellations.
- June and July each recorded 23 completed appointments.
- September, October, and December contained 180 scheduled
  appointments combined.

### Physician Appointment Distribution

SQL aggregation was used to compare appointment volumes and
status distributions across doctors.

Results revealed differences in completed, cancelled, and
scheduled appointment counts.

### Treatment Documentation

The analysis identified:

- 94 completed appointments.
- 8 matching treatment records.
- 1 completed appointment with associated treatment records.
- 93 completed appointments without matching treatment records.

All eight matching treatment records belonged to one appointment.

These results identify documentation patterns requiring additional
investigation rather than establishing incomplete clinical care.

## Data Visualizations

### Appointment Status Distribution

![Appointment Status Distribution](charts/01_appointment_status_chart.png)

### Monthly Appointment Trends

![Monthly Appointment Trends](charts/02_monthly_appointment_trends_chart.png)

### Treatment Documentation Coverage

![Treatment Documentation Coverage](charts/03_treatment_coverage_chart.png)
## SQL Skills Demonstrated

- SELECT statements
- COUNT and COUNT DISTINCT
- GROUP BY
- ORDER BY
- CASE WHEN
- Conditional aggregation
- LEFT JOIN
- INNER JOIN
- Date-based grouping
- Percentage calculations
- Database schema exploration
- Data quality investigation

## Repository Contents

**analysis_queries.sql**

Contains eight documented SQL analyses covering appointment
activity, physician scheduling, database relationships, and
treatment documentation.

**findings.md**

Provides detailed analytical findings, business insights,
recommendations, and data limitations.

**charts/**

Contains three visualizations developed from aggregated SQL results.

## Business Recommendations

### Appointment Management

Investigate factors contributing to cancellations and evaluate
opportunities to improve scheduling efficiency.

### Physician Scheduling

Review appointment distributions alongside additional workload
indicators before making staffing decisions.

### Data Quality

Evaluate treatment-record coverage and verify relationships
between healthcare database tables.

### Future Analysis

Expand the available data to include verified clinical department
relationships and appropriate financial information.

## Project Limitations

- The available departments represent administrative functions.
- No verified connection was established between clinical appointments
  and organizational departments.
- Treatment costs and hospital revenue could not be calculated.
- Appointment counts alone do not measure physician performance.
- The absence of treatment records does not establish incomplete care.

## Data Privacy

This repository presents SQL analysis and aggregated findings.

Patient-level records and clinical notes are intentionally excluded
from the publicly presented project materials.

Data-source authorization and privacy requirements should be
confirmed before additional underlying data is published.

## Conclusion

This project demonstrates practical experience using Oracle SQL
to explore healthcare data, evaluate operational patterns,
investigate database relationships, and communicate analytical
findings.

It highlights the importance of combining technical SQL skills
with responsible data interpretation and business-focused reporting.
