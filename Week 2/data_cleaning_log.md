# Data Cleaning Log

**Project:** Healthcare Appointments Analysis  
**Dataset:** da_healthcare_appointments.csv

## 1. Missing Values
- Checked missing values using `isnull().sum()`.
- No missing values were found.
- No imputation was required.

## 2. Duplicate Records
- Checked duplicate rows using `duplicated().sum()`.
- No duplicate records were found.
- No rows were removed.

## 3. Outlier Detection
- Used the IQR method to identify potential outliers.
- Checked waiting time and consultation duration.
- Outliers were identified for further investigation.
- No outliers were automatically deleted.

## 4. Text Standardisation
- Removed leading and trailing spaces using `str.strip()`.
- Standardised text casing using `str.title()`.

## 5. Final Output
- Saved the processed dataset as `cleaned_dataset.csv`.
- Verified the saved dataset by checking its shape, missing values and duplicates.

## Conclusion
The dataset was checked and cleaned for common data quality issues. Cleaning decisions were made carefully to avoid removing useful information.
