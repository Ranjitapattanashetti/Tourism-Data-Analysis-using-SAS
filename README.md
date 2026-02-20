🔹 Project Overview

This project involves cleaning, transforming, and analyzing tourism data using SAS Studio. The dataset contains tourism-related statistics across multiple countries for the years 1995–2014.

🔹 Key Tasks Performed
1️⃣ Data Cleaning

Removed unnecessary year columns (_1995–_2013)

Standardized text variables using UPCASE and LOWCASE

Converted missing indicators (“..”) to SAS missing values

Retained country names across grouped rows

2️⃣ Data Transformation

Extracted conversion type (Mn / Thousands)

Converted character year values to numeric using INPUT()

Created Y2014 variable with correct scaling

Created Category variable dynamically using SCAN and CAT functions

3️⃣ Data Integration

Sorted datasets using PROC SORT

Merged tourism and country_info datasets

Used IN= flags to create:

final_tourism dataset

NoCountryFound dataset

4️⃣ Reporting & Analysis

Generated frequency reports using PROC FREQ

Calculated summary statistics using PROC MEANS

Computed overall mean tourism expenditure for 2014

🔹 SAS Concepts Used

DATA step processing

Conditional logic (IF-THEN-ELSE)

RETAIN statement

INPUT & SCAN functions

PROC FORMAT

PROC SORT

MERGE with IN= dataset options

WHERE filtering
