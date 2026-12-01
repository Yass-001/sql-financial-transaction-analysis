# \# sql-financial-transaction-analysis

SQL-based financial transaction analysis project using PostgreSQL. Includes data modeling, data quality checks, transaction analytics and anomaly detection.





\## Project Overview



This project explores financial transaction data using PostgreSQL.



The analysis focuses on identifying transaction patterns,

monitoring customer activity, examining geographic transaction

distribution, and detecting potentially unusual financial behavior.



The project uses a synthetic financial dataset containing

50,000 transactions and related customer, account, and

counterparty information.



The main objective is to demonstrate practical SQL skills

through database design, data quality checks, analytical queries,

and rule-based anomaly detection.





\## Business Problem



Financial institutions process large volumes of transactions

every day. Analyzing these transactions helps identify unusual

activity, monitor customer behavior, and understand financial

flows.



This project addresses the following analytical questions:



\- How does transaction volume change over time?

\- Which transactions exceed a defined amount threshold?

\- Which customers perform unusually frequent transactions?

\- Which customers show significant changes in activity

&#x20; compared with their historical behavior?

\- How are transactions distributed across countries?

\- Which accounts resume activity after a long period

&#x20; of inactivity?



These questions are explored using SQL queries in PostgreSQL.





\## Dataset Description



The project uses a synthetic financial dataset generated

for educational and analytical purposes.



The dataset contains the following tables:



&#x20;              | Table  | Records |  Description  |



| customers             | 1,000   | Customer information and risk categories |

| accounts              | 1,500   | Customer bank accounts |

| counterparties        | 2,000   | Transaction counterparties |

| transactions          | 50,000  | Financial transaction records |

| exchange\_rates        | 2,190   | Daily exchange rates against EUR |

| transaction\_anomalies | 1,250   | Predefined anomaly labels |





\### Data Characteristics



\- Transaction period: 2025

\- Currencies: CZK, EUR, USD, GBP, PLN, CHF

\- Transaction statuses: COMPLETED, PENDING, FAILED, REVERSED

\- Customer risk categories: LOW, MEDIUM, HIGH



All records are synthetic. Exchange rates are illustrative

and should not be treated as historical market data.



The anomaly labels represent predefined educational examples,

not confirmed cases of financial crime.





\## Technologies Used



| Technology | Purpose |



| PostgreSQL | Relational database management |

| SQL        | Data querying and analysis |

| DBeaver    | Database management and SQL development |

| Git        | Version control |

| GitHub     | Project hosting and documentation |





\## Project Structure



sql-financial-transaction-analysis/



data/

accounts.csv

counterparties.csv

customers.csv

transactions.csv

exchange\_rates.csv

transaction\_anomalies.csv



sql/

01\_schema.sql

02\_total_amount_of_data_checks.sql

03\_index creation.sql

04\_tables_quality_checks.sql

05\_data_quality_checks.sql

06\_core_analytics.sql

screenshots/

.gitignore

README.md


\## Requirements



Before running the project, make sure you have installed:



\- PostgreSQL

\- DBeaver Community Edition (or another SQL client)

\- Git



You also need access to the project CSV files.



SQL: CREATE DATABASE financial\_analysis;



\### Step 1. Create Database Schema



1\. Connect to the `financial\_analysis` database.

2\. Open `sql/01\_schema.sql`.

3\. Execute the script.



This creates the database tables, primary keys,

foreign keys, and indexes.



\### Step 2. Import Dataset



Import the CSV files from the `data/` directory

into the corresponding PostgreSQL tables.



Recommended import order:



1\. customers.csv

2\. counterparties.csv

3\. accounts.csv

4\. transactions.csv

5\. exchange\_rates.csv

6\. transaction\_anomalies.csv



In DBeaver:



1\. Open the `financial\_analysis` connection.

2\. Expand the `public` schema and locate the target table.

3\. Right-click the table.

4\. Select Import Data.

5\. Choose CSV as the source.

6\. Select the corresponding CSV file.

7\. Check column mapping and data types.

8\. Run the import.



Make sure that the target tables are empty before importing.



\### Step 3. Verify Data Import



Run the verification query to check the number of records

in each table.



Expected dataset size:



\- 1,000 customers

\- 1,500 accounts

\- 2,000 counterparties

\- 50,000 transactions

\- 2,190 exchange rate records

\- 1,250 anomaly labels



\### Step 4. Data Quality Checks

Performed SQL-based data quality checks in PostgreSQL to assess the reliability and consistency of the financial transaction dataset.

The checks covered:

Completeness: identification of missing values in important transaction fields.

Uniqueness: detection of duplicate transaction records.

Referential integrity: validation of relationships between transactions, accounts, and customers.

Validity: identification of invalid transaction amounts and statuses.

Temporal integrity: verification that transactions did not occur before account opening dates.

Exchange rate validation: verification of exchange rate values and transaction conversion coverage.

These checks help identify potential data issues before performing financial transaction analysis and anomaly detection.


\## SQL Analytics



The project includes six core analytical queries:



... in process ...



* Transaction Volume

Business question -
How does the volume of completed financial transactions change over time, and how much money is processed each month?

SQL techniques -
•	DATE_TRUNC('month', transaction_date) – groups transactions by month.
•	COUNT(*) – calculates the number of completed transactions per month.
•	SUM(amount) – calculates the total transaction amount per month.
•	WHERE status = 'COMPLETED' – excludes transactions that were not completed.
•	GROUP BY – aggregates data by month.
•	ORDER BY – sorts results chronologically.

Result -
The query returns one row per month with three columns: month, transaction_count, total_amount
The results show monthly transaction volume and total transaction value, making it possible to identify periods with higher or lower activity.

Business interpretation -
This analysis helps monitor financial transaction activity and identify monthly trends. An increase in transaction count or total value may indicate growing customer activity, seasonal patterns, or changes in business performance. A sudden decrease may indicate reduced activity or potential operational issues.
The analysis can support monthly performance monitoring and help identify unusual changes that may require further investigation.

Transaction Volume by Currency

Result -
The query returns monthly transaction counts and total amounts separately for each currency, allowing comparison of transaction activity over time.

Business interpretation -
This analysis helps identify trends in transaction activity across different currencies. It prevents different currencies from being combined into one misleading total and supports monitoring currency-specific customer activity and business performance.

* Large Transactions

Business question -
Which transactions exceed 10,000, and which customers and accounts are associated with them?

SQL techniques -
•	JOIN – connects transactions, accounts, and customers.
•	WHERE – filters transactions with amounts greater than 10,000.
•	ORDER BY DESC – sorts transactions from highest to lowest amount.
•	Table aliases (t, a, c) – simplify query readability.

Result -
The query returns transactions above 10,000, including transaction details, customer information, account IDs, amounts, currencies, and statuses.

Business interpretation -
This analysis helps identify high-value transactions that may require additional review. It supports financial monitoring and helps analysts investigate potentially unusual activity. The 10,000 threshold is an analytical example, not a universal regulatory limit.


* Transaction Frequency

Business question -
Which customers make five or more completed transactions within the same calendar hour?

SQL techniques -
•	JOIN – connects transactions, accounts, and customers.
•	DATE_TRUNC('hour') – groups transactions into hourly time periods.
•	COUNT(*) – counts transactions per customer per hour.
•	SUM() – calculates the total transaction value.
•	GROUP BY – aggregates data by customer and hour.
•	HAVING – filters groups with at least five transactions.
•	ORDER BY – ranks results by transaction frequency.

Result -
The query returns customers who made at least five completed transactions within the same calendar hour, together with transaction counts and total amounts.

Business interpretation -
This analysis helps identify periods of unusually high customer activity. Frequent transactions within a short period may indicate unusual behaviour and can be selected for further investigation.

* Unusual Activity

Business question -
Which customers show a significant increase in monthly transaction frequency compared to their historical activity?

SQL techniques -
•	CTE – separates the analysis into logical steps.
•	DATE_TRUNC() – groups transactions by month.
•	GENERATE_SERIES() – generates a continuous monthly calendar.
•	CROSS JOIN – creates a customer-month grid.
•	LEFT JOIN and COALESCE() – includes months with zero transactions.
•	AVG() OVER() – calculates each customer's historical average.
•	NULLIF() – prevents division by zero.
•	ROUND() – formats calculated values.

Result -
The query identifies customers whose transaction count in the latest dataset month is at least five and more than twice their historical monthly average. It also calculates an activity ratio.

Business interpretation -
This analysis helps detect sudden increases in customer transaction activity compared to their normal behavior. Such changes may indicate unusual financial patterns and can help analysts prioritize customers for further investigation.

* Country Analysis

Business question -
Which countries generate the highest number and value of completed transactions, and how does transaction activity differ across currencies?

SQL techniques -
•	COUNT(*) – counts completed transactions.
•	SUM() – calculates total transaction value.
•	AVG() – calculates average transaction value.
•	ROUND() – rounds calculated amounts.
•	GROUP BY – aggregates data by country and currency.
•	ORDER BY – ranks countries by transaction activity.
•	COUNT(DISTINCT) – counts unique affected accounts.
•	JOIN – connects transactions with exchange rates.
•	Currency conversion – converts transaction amounts into EUR using daily exchange rates.
•	WHERE IN – filters transactions from selected high-risk jurisdictions.

Result -
The three queries provide:
1.	Transaction counts, total amounts, and average amounts by country and currency.
2.	Country-level transaction statistics converted into EUR.
3.	Transaction counts, affected accounts, and total amounts for selected high-risk jurisdictions.

Business interpretation -
This analysis helps compare financial activity across countries, identify major transaction markets, and examine exposure to selected higher-risk jurisdictions. EUR conversion makes transaction values comparable across currencies.

Note: The countries IR, KP, and SY are illustrative selections for this portfolio project, not a verified or current official high-risk jurisdiction list. Exchange rates are also synthetic.

* Dormant Accounts

Business question -
Which accounts show renewed transaction activity after at least 90 days of inactivity?

SQL techniques -
•	CTE – organizes transaction history before analysis.
•	LAG() – retrieves the previous transaction date for each account.
•	PARTITION BY – separates transaction histories by account.
•	ORDER BY – arranges transactions chronologically.
•	JOIN – connects accounts with customer information.
•	INTERVAL – identifies inactivity periods of 90 days or more.
•	Date subtraction – calculates the number of inactive days.

Result -
The query identifies completed transactions occurring after at least 90 days of inactivity. It returns account and customer details, previous transaction date, reactivation date, inactive days, and transaction information.

Business interpretation -
This analysis helps identify accounts that resume activity after long periods of inactivity. Such behaviour may warrant further investigation, particularly when the reactivation involves unusually large transactions or unusual counterparties.



SQL scripts are available in the `sql/` directory.





\## Screenshots



Screenshots of database structure, SQL queries,

and analytical results are available in the `screenshots/`

directory.





\## Disclaimer



This project is intended for educational and portfolio purposes.



All customer, account, counterparty, and transaction records

are synthetic.



The anomaly detection rules and thresholds are illustrative

and do not represent official AML regulations, legal reporting

thresholds, or production financial monitoring systems.



Exchange rates are synthetic and are not intended for

financial or investment decisions.









