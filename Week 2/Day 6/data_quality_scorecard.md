
# Data Quality Scorecard

## 1. Completeness
- Check performed: No missing values in columns
- Actual result:No missing values found across 9,994 records.
- Status: Pass

## 2. Uniqueness
- Check performed: Duplicate records
- Actual result: No duplicates rows found.
- Status: pass

## 3. Accuracy
- Check performed: Sales, quantity and profit
- Actual result:    Negative sales: 0
                    Invalid Quantity: 0
                    Invalid Discount: 0
                    Negative Profit: 1871
- Status: pass

## 4. Consistency
- Check performed: Date formats and date relationships
- Actual result: 
                Invalid Order Dates: 0
                Invalid Ship Dates: 0
- Status: Pass

## 5. Timeliness
- Check performed: Date range
- Actual result: Earliest Order Date: 2014-01-03 00:00:00
                 Latest Order Date: 2017-12-30 00:00:00
                 Earliest Ship Date: 2014-01-07 00:00:00
                Latest Ship Date: 2018-01-05 00:00:00
- Status: Pass

## 6. Validity
- Check performed: Business rules and allowed values
- Actual result:Invalid quantity: 0
                Invalid Discount: 0
                Invalid Sales: 0
                Invalid Order Dates: 0
                Invalid Ship Dates: 0
- Status: pass



## Automated Validation Results

- Total expectations: 8
- Passed checks: 5
- Failed checks: 3
- Three intentional data quality errors were successfully detected.
- Great Expectations was used to automate data quality validation.

## Final Recommendations

1. Convert date columns into consistent datetime formats.
2. Monitor missing and duplicate records.
3. Apply business rules to sales, quantity and discount.
4. Protect customer identifiers through masking or tokenisation.
5. Run automated validation before loading data into BI dashboards.
