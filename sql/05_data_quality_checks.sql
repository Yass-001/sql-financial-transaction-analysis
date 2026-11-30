-- Data Quality Checks

-- Check 1. Missing values (NULL)

select
    COUNT(*) filter (where transaction_id is null) as missing_transaction_id,
    COUNT(*) filter (where account_id is null) as missing_account_id,
    COUNT(*) filter (where transaction_date is null) as missing_date,
    COUNT(*) filter (where amount is null) as missing_amount,
    COUNT(*) filter (where currency is null) as missing_currency,
    COUNT(*) filter (where status is null) as missing_status
from transactions;

-- Check 2. Duplicate records

select
    transaction_id,
    COUNT(*) as duplicate_count
from transactions
group by transaction_id
having COUNT(*) > 1;

-- Check 3. Referential integrity

select
    t.transaction_id,
    t.account_id
from transactions t
left join accounts a
    on t.account_id = a.account_id
where a.account_id is null;

select
    a.account_id,
    a.customer_id
from accounts a
left join customers c
    on a.customer_id = c.customer_id
where c.customer_id is null;

-- Check 4. Invalid transaction amounts

select
    transaction_id,
    amount,
    currency
from transactions
where amount <= 0
   or amount is null;

-- Check 5. Invalid transaction statuses

select
    status,
    COUNT(*) as transaction_count
from transactions
where status not in (
    'COMPLETED',
    'PENDING',
    'FAILED',
    'REVERSED'
)
or status is null 
group by status;

-- Check 6. Temporal integrity

select
    t.transaction_id,
    t.account_id,
    t.transaction_date,
    a.opened_date
from transactions t
join accounts a
    on t.account_id = a.account_id
where t.transaction_date::date < a.opened_date;

--Check 7. Exchange rate validity

select
    currency,
    rate_date,
    rate_to_eur
from exchange_rates
where rate_to_eur <= 0
   or rate_to_eur is null;

select
    t.transaction_id,
    t.currency,
    t.transaction_date
from transactions t
left join exchange_rates er
    on t.currency = er.currency
    and t.transaction_date::date = er.rate_date
where t.status = 'COMPLETED'
  and er.currency is null;



