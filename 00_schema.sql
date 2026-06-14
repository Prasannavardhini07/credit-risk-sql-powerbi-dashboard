-- ============================================================
-- Credit Risk SQL Analytics  -  Database schema
-- Engine: SQLite (portable, zero-setup). Notes below show how the
-- same types map to PostgreSQL / Snowflake if you migrate later.
-- ============================================================

DROP TABLE IF EXISTS repayments;
DROP TABLE IF EXISTS loans;
DROP TABLE IF EXISTS credit_scores;
DROP TABLE IF EXISTS customers;

-- One row per borrower
CREATE TABLE customers (
    customer_id        TEXT PRIMARY KEY,          -- e.g. C00001
    age                INTEGER,
    employment_status  TEXT,                      -- Full-time, Part-time, ...
    annual_income_gbp  INTEGER,
    home_ownership     TEXT,                      -- Owner, Mortgage, Renting, ...
    region             TEXT,                      -- UK region
    customer_since     TEXT                       -- ISO date (TEXT in SQLite)
);

-- Current credit bureau snapshot, one row per customer
CREATE TABLE credit_scores (
    customer_id            TEXT PRIMARY KEY REFERENCES customers(customer_id),
    credit_score           INTEGER,               -- 300 - 850 (synthetic)
    score_band             TEXT,                  -- A (best) .. G (worst)
    num_prior_defaults     INTEGER,
    num_credit_inquiries_6m INTEGER,
    total_credit_limit_gbp INTEGER,
    snapshot_date          TEXT
);

-- One row per loan (a customer may have several)
CREATE TABLE loans (
    loan_id                 TEXT PRIMARY KEY,      -- e.g. L000001
    customer_id             TEXT REFERENCES customers(customer_id),
    issue_date              TEXT,
    loan_amount_gbp         INTEGER,
    term_months             INTEGER,               -- 36 or 60
    interest_rate_apr       REAL,                  -- annual %
    grade                   TEXT,                  -- A .. G (risk grade)
    purpose                 TEXT,
    monthly_instalment_gbp  REAL,
    loan_status             TEXT                   -- Current, Fully Paid, Charged Off, Late
);

-- One row per scheduled monthly payment
CREATE TABLE repayments (
    loan_id                  TEXT REFERENCES loans(loan_id),
    payment_number           INTEGER,
    due_date                 TEXT,
    scheduled_amount_gbp     REAL,
    paid_amount_gbp          REAL,
    principal_component_gbp  REAL,
    interest_component_gbp   REAL,
    remaining_balance_gbp    REAL,
    payment_status           TEXT,                 -- On time, Late, Partial, Missed
    PRIMARY KEY (loan_id, payment_number)
);

-- Helpful indexes for join-heavy analysis
CREATE INDEX idx_loans_customer  ON loans(customer_id);
CREATE INDEX idx_repay_loan      ON repayments(loan_id);
CREATE INDEX idx_loans_grade     ON loans(grade);
CREATE INDEX idx_loans_status    ON loans(loan_status);
