"""Extract unique recorded SQL into report files without executing statements."""
import json
from pathlib import Path

root = Path(__file__).resolve().parents[1]
out = root / 'sql'
out.mkdir(exist_ok=True)
db = json.loads((root / 'results/metadata.json').read_text())['database']
groups = {name: [] for name in ['01_dataset', '02_build_indexes', '03_queries', '04_storage', '05_explain']}
seen = set()
for statement in (root / 'results/queries.sql').read_text().split(';'):
    statement = statement.strip()
    if not statement or statement in seen:
        continue
    seen.add(statement)
    statement = statement.replace(db, 'bitmapbench_report_local')
    if statement.startswith('CREATE DATABASE') or (statement.startswith('CREATE TABLE') and '.raw_' in statement.split(' AS ')[0]):
        key = '01_dataset'
    elif statement.startswith('CREATE TABLE'):
        key = '02_build_indexes'
    elif statement.startswith('EXPLAIN'):
        key = '05_explain'
    elif 'system.parts' in statement or 'length(hex(' in statement:
        key = '04_storage'
    else:
        key = '03_queries'
    groups[key].append(statement+';')
for name, statements in groups.items():
    (out / f'{name}.sql').write_text('-- Extracted from results/queries.sql; database identifier replaced for reproduction.\n-- Fresh schema required for CREATE statements. No SQL was executed during extraction.\n\n'+'\n\n'.join(statements)+'\n')
(out / '00_settings.sql').write_text('-- Original benchmark passed these as HTTP query parameters.\nSET max_threads = 1;\nSET use_query_cache = 0;\nSET use_query_condition_cache = 0;\nSET log_queries = 1;\n')
print(f'Extracted {len(seen)} unique statements into {out}')
