"""Fast local checks for the collaboration kit. Standard library only."""
import json
import re
from pathlib import Path

repo = Path(__file__).resolve().parents[1]
queue = repo/'docs/development/ISSUES.json'
tickets=json.loads(queue.read_text(encoding='utf8'))
backlog=(queue.parent/'BACKLOG.md').read_text(encoding='utf8')
seen=set()
for ticket in tickets:
    key=ticket['id']
    if key in seen or not re.fullmatch('B[0-9]+',key) or f'| {key} |' not in backlog:
        raise SystemExit('Invalid or unlisted issue '+key)
    seen.add(key)
    if not all(ticket[field].strip() for field in ('title','area','scope','done')):
        raise SystemExit('Incomplete issue '+key)
for doc in [repo/'AGENTS.md',repo/'CONTRIBUTING.md',repo/'README.md',*repo.glob('docs/narrative/*.md'),*repo.glob('docs/simulation/*.md')]:
    for link in re.findall(r'\]\(([^)]+)\)',doc.read_text(encoding='utf8')):
        if '://' in link or link.startswith('#'): continue
        if not (doc.parent/link.split('#')[0]).exists(): raise SystemExit(f'{doc} missing {link}')
print('Checked agent links and',len(seen),'task specifications')
