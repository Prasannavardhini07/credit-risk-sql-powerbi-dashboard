# Credit Risk SQL Analytics

A hands-on SQL analytics project on a synthetic UK consumer-lending portfolio.
It works through real credit-risk questions — default rates by risk grade, arrears
behaviour, cohort/vintage analysis and a portfolio risk scorecard — using SQL from
foundational queries up to window functions and layered CTEs.

> **Data is fully synthetic.** No real customers. Relationships (e.g. lower credit
> score → higher APR and higher default rate) are deliberately modelled so the
> analysis surfaces genuine, defensible patterns.

## What's in here

| Path | What it is |
|---|---|
| `data/` | Four CSV tables: customers, credit_scores, loans, repayments |
| `sql/00_schema.sql` | Table definitions (SQLite; notes for Postgres/Snowflake) |
| `scripts/build_database.py` | Loads the CSVs into `credit_risk.db` |
| `scripts/generate_data.py` | Re-creates the synthetic data (seeded, reproducible) |
| `docs/DATA_DICTIONARY.md` | Every table and column explained |
| `docs/SQL_LEARNING_ROADMAP.md` | 8 modules of business questions, basic → complex |
| `solutions/` | My SQL answers (Module 1 fully worked as the template) |
| `powerbi/` | Power BI dashboard: dimensional-model data, all DAX, theme, build guide |

## Data model

```
customers (1) ──< (many) loans (1) ──< (many) repayments
     │
     └──(1:1)── credit_scores
```

## Quick start

You only need Python 3 (no database server required — this uses SQLite).

```bash
# 1. build the database from the CSVs
cd scripts
python3 build_database.py        # creates ../credit_risk.db

# 2. run SQL against it — either:
#    (a) the free GUI "DB Browser for SQLite" (sqlitebrowser.org), open credit_risk.db
#    (b) the command line:
sqlite3 ../credit_risk.db < ../solutions/01_basics.sql
```

## Headline findings (preview)

Default rate climbs cleanly with risk grade, exactly as a sound scorecard should:

| Grade | Loans | Avg APR | Default rate |
|---|---|---|---|
| A | 183 | 6.5% | 2.7% |
| C | 1,097 | 12.5% | 7.0% |
| E | 447 | 20.5% | 20.6% |
| F | 136 | 25.1% | 27.2% |

Full analysis and a portfolio risk scorecard are built up across the modules in
`solutions/`.

## Skills demonstrated

SQL (filtering, aggregation, joins, subqueries, CTEs, window functions,
cohort/vintage analysis), data modelling, credit-risk metrics (default rate,
arrears, exposure, expected-loss proxy), reproducible data pipelines in Python.

---
*Built by Prasannavardhini Premkumar — Senior Data Analyst (Credit Risk, BI & Product Analytics).*
