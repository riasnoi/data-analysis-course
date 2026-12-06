"""Slide 22: compare the full-precision counts and sums of SQL and pandas."""
from pathlib import Path
import sqlite3
import pandas as pd
ROOT=Path(__file__).resolve().parent
raw=pd.read_csv(ROOT.parent/'data/decisions.csv',dtype={'lei':'string','county_code':'string'})
database=ROOT.parent/'data/lecture_07.sqlite'
with sqlite3.connect(f'file:{database}?mode=ro',uri=True)as con:
 sql=pd.read_sql_query('''SELECT action_taken, COUNT(*) AS n,
 SUM(loan_amount) AS amount_usd FROM decisions
 GROUP BY action_taken ORDER BY action_taken''',con)
 independent=(raw.groupby('action_taken').agg(n=('source_row','size'),amount_usd=('loan_amount','sum')).reset_index().sort_values('action_taken').reset_index(drop=True))
 pd.testing.assert_frame_equal(sql,independent,check_exact=True)
 display=sql.assign(amount_million_usd=sql['amount_usd']/1000000.0)
print(display.to_string(index=False))
print('SQL и pandas: все группы, количества и суммы совпали без округления.')
