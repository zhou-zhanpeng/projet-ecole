import csv
import sqlite3
from pathlib import Path

root = Path(__file__).resolve().parent
db = sqlite3.connect(':memory:')
with (root/'data/rentals.csv').open() as f:
    rows = csv.reader(f)
    header = next(rows)
    db.execute('CREATE TABLE raw (' + ','.join(header) + ')')
    db.executemany('INSERT INTO raw VALUES (' + ','.join('?' for _ in header) + ')', rows)
for statement in (root/'audit.sql').read_text().split(';'):
    if statement.strip():
        result = db.execute(statement)
        if result.description:
            print(*(column[0] for column in result.description))
            for row in result:
                print(*row)
