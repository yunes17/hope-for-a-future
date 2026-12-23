"""Publish this prepared clone to its owner's empty private GitHub repository."""
import argparse
import json
import os
from pathlib import Path
import shutil
import subprocess
import sys

root=Path(__file__).resolve().parents[1]
os.chdir(root)
os.environ['GH_HOST']='github.com'
def run(*args):
    return subprocess.check_output(args,text=True,encoding='utf-8').strip()

def git(*args):
    return run('git',*args)

def gh(*args):
    return run('gh',*args)

def require(ok,message):
    if not ok: raise SystemExit(message)

def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--publish',action='store_true',help='Create or populate only the intended private repository')
    parser.add_argument('--issues',action='store_true',help='Open missing starter issues, including those not already closed')
    args=parser.parse_args()
    owner='yunes17'
    repo=owner+'/hope-for-a-future'
    url='https://github.com/'+repo+'.git'
    issues=json.loads((root/'docs/development/ISSUES.json').read_text(encoding='utf-8'))
    require(git('rev-parse','--show-toplevel').replace('\\','/')==root.as_posix(),'Run from the extracted Git checkout, including .git.')
    require(not git('status','--porcelain'),'Commit or set aside local edits before publishing.')
    require(git('rev-parse','v0.3.6^{commit}').startswith('f763b26'),'Unexpected baseline.')
    refs=['refs/heads/main','refs/heads/develop']+['refs/tags/'+t for t in git('tag','--merged','v0.3.6').splitlines()]
    for ref in refs[:2]:
        git('merge-base','--is-ancestor','v0.3.6',ref)
    print('Private target',repo,'·',len(refs)-2,'release tags ·',len(issues),'starter issues')
    if not args.publish and not args.issues:
        print('Dry run. No network access or remote changes.')
        return
    require(shutil.which('gh'),'Install GitHub CLI and run gh auth login.')
    require(gh('api','user','--jq','.login').lower()==owner,'Wrong GitHub account.')
    if 'origin' in git('remote').splitlines():
        require(git('remote','get-url','origin')==url and git('remote','get-url','--push','origin')==url,'Unexpected origin.')
    try:
        metadata=json.loads(gh('api','repos/'+repo))
    except subprocess.CalledProcessError as exc:
        if not args.publish or '404' not in exc.output: raise
        gh('repo','create',repo,'--private','--description','Hope for a Future · Offline Godot and Ink political strategy game')
        metadata=json.loads(gh('api','repos/'+repo))
    require(metadata['private'] and metadata['full_name'].lower()==repo and not metadata['archived'],'Expected a writable private repository.')
    # Use the CLI credential helper for this invocation only. Never embed credentials in URLs.
    def remote(*args):
        return git('-c','credential.helper=','-c','credential.https://github.com.helper=!gh auth git-credential',*args)
    def existing():
        return {ref:sha for sha,ref in [line.split() for line in remote('ls-remote','--refs',url).splitlines()]}
    current=existing()
    if args.publish:
        require(not current or all(current.get(ref)==git('rev-parse',ref) for ref in refs[:2]),'Remote is populated with other work. Stopping without overwriting it.')
        remote('push','--atomic',url,*[ref+':'+ref for ref in refs])
        current=existing()
        require(all(current.get(ref)==git('rev-parse',ref) for ref in refs),'Remote verification failed.')
        if 'origin' not in git('remote').splitlines(): git('remote','add','origin',url)
        remote('fetch','origin')
        for branch in ['main','develop']: git('branch','--set-upstream-to=origin/'+branch,branch)
        print('Verified branches and tags',metadata['html_url'])
    if args.issues:
        require(current.get('refs/tags/v0.3.6')==git('rev-parse','v0.3.6'),'Publish the baseline first.')
        titles=gh('issue','list','-R',repo,'--limit','1000','--state','all','--json','title','--jq','.[].title').splitlines()
        for task in issues:
            marker='['+task['id']+'] '
            if any(t.startswith(marker) for t in titles): continue
            body='## '+task['area']+'\n\n'+task['scope']+'\n\n## Acceptance\n\n'+task['done']+'\n\nRead AGENTS.md and CONTRIBUTING.md. Record ownership and shared files before editing. Target develop.'
            print(gh('issue','create','-R',repo,'--title',marker+task['title'],'--body',body))

if __name__=='__main__':
    try: main()
    except subprocess.CalledProcessError as exc:
        sys.exit('A Git or GitHub command failed. Check repository access and workflow permissions. No force push is used. '+str(exc.output)[:250])
