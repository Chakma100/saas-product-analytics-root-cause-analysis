
# RAW Data Validation Report

## 1. Row Count Validation
Status: PASSED

All seven RAW tables contain the expected number of records.
Total records: 200,000.

## 2. Duplicate Primary Key Validation
Status: PASSED

No duplicate primary keys were found in any of the seven tables.

## 3. Missing Value Validation
Status: PASSED

No missing values were found in the checked primary key and date columns.

Note: NULL values in SUBSCRIPTIONS_RAW.END_DATE are retained as present in the source dataset.

## 4. Foreign Key Validation
Status: PASSED

No invalid USER_ID references were found in the six related tables.

## 5. Overall Result
Status: PASSED

All four RAW data validation checks passed.
The data is ready for the next transformation stage.
