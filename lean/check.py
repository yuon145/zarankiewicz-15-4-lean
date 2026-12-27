"""Source-only reconstruction for the exact 15 by 15 result. Python 3.11+, Linux."""
import argparse,subprocess,sys,tempfile,os,hashlib,csv,re,json
from pathlib import Path
from tools.compile_graph import build as graph
if not __debug__:raise RuntimeError('Do not disable assertions')
here=Path(__file__).resolve().parent
os.chdir(here)
names=['Zarankiewicz15.'+n for n in ['exact145','rectangle','z15_4_4','by_injections']]
allowed={'propext','Quot.sound','Classical.choice'}
original='8f2b866a4d1f35558a639375b58354c8fc5bd774324d1efd44649b4fe5545e27'
def run(*args,**kwargs):
    print('+',' '.join(map(str,args)),flush=True)
    try:
        return subprocess.run(list(args),check=True,**kwargs)
    except subprocess.CalledProcessError as exc:
        if exc.stdout: print(exc.stdout, file=sys.stderr)
        if exc.stderr: print(exc.stderr, file=sys.stderr)
        raise
def sha(f):
    with open(f,'rb') as s:return hashlib.file_digest(s,'sha256').hexdigest()
def inventory():
    if Path('SHA256SUMS').exists():
        for row in Path('SHA256SUMS').read_text().splitlines():
            digest,p=row.split('  ',1)
            assert sha(p)==digest, p
        print('PASS full manifest')
    with open('inputs.tsv') as f:
        wanted={r['module']:r['sha256'] for r in csv.DictReader(f,delimiter='\t')}
    src=Path('src')
    found={'.'.join(f.relative_to(src).with_suffix('').parts):sha(f) for f in src.rglob('*.lean')}
    assert len(found)==3538 and wanted==found
    assert sha('src/Witness.lean')==sha('ten/Witness.lean')
    print('PASS 3538 Lean input files and witness')
def fast():
    inventory()
    run(sys.executable,'-B','tools/check_lower.py')
    with tempfile.TemporaryDirectory() as d:
        checker=Path(d)/'coverage'
        run('c++','-std=c++20','-O3','tools/coverage.cpp','-o',checker)
        run(checker,'ten/paths.cert','ten/all.txt')
        run(sys.executable,'-B','tools/controls.py',checker,'ten')
    run(sys.executable,'-B','tools/support_check.py','ten/all.txt')
def audit(dst):
    f=dst/'TypeAudit.lean'
    f.write_text('import Exact15\nset_option pp.notation false\n'+''.join('#check @'+n+'\n#print axioms '+n+'\n' for n in names))
    p=run('lean','-j1','-s262144',f,stdout=subprocess.PIPE,text=True)
    print(p.stdout,flush=True)
    for n in names:
        a=re.search(re.escape("'"+n+"' depends on axioms:")+r"\s*\[([^\]]*)\]",p.stdout)
        assert a and set(a.group(1).replace(' ','').split(','))==allowed,n
    run('lean','-j1','-s262144','tools/ReadStatement.lean')
    run('lean','-j1','-s262144','-DwarningAsError=true','tools/Negative10.lean')
def source(a):
    inventory()
    assert a.jobs>=1
    v=subprocess.check_output(['lean','--version'],text=True)
    if 'version 4.36.0,' not in v:raise RuntimeError(v)
    dst=a.work.resolve()
    o=dst/'olean'
    os.environ.update(LEAN_PATH=str(o),LEAN_NUM_THREADS='1')
    if a.action=='build':
        if dst.exists():raise RuntimeError('Choose a new work directory for a clean build.')
        o.mkdir(parents=True)
        for root,j in [('Linked10',a.jobs),('Complete15',a.jobs),('Public14',1),('Exact15',1)]:
            graph(here/'src',o,root,j,False)
    assert (o/'Exact15.olean').is_file()
    audit(dst)
    if a.emit:
        f=dst/'Exact15.ndjson'
        if f.exists():raise FileExistsError(f)
        with tempfile.TemporaryDirectory(dir=dst) as d:
            tmp=Path(d)/f.name
            with tmp.open('xb') as s:run('leanexport','Exact15','--',*names,stdout=s)
            tmp.replace(f)
        print('New export SHA256',sha(f))
        print('Original Phase 10 export SHA256',original)
        print('Run the independent checkers on this new file.')
def replay(a):
    f=a.work.resolve()/'Exact15.ndjson'
    digest=sha(f)
    print('Export',f.stat().st_size,digest,flush=True)
    if digest!=original:
        print('Different export bytes. Inspect the new compilation and its statements separately.', flush=True)
        run(sys.executable,'-B','tools/paths.py','Exact15',f.parent)
    else:
        print('PASS exact match to recorded export',flush=True)
    if a.action=='leanchecker':
        import resource
        stack=resource.getrlimit(resource.RLIMIT_STACK)
        if stack[1]==resource.RLIM_INFINITY or stack[1]>=2**28:
            resource.setrlimit(resource.RLIMIT_STACK,(2**28,stack[1]))
        p=run('leanchecker','--from-export',f,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,text=True)
        print(p.stdout)
        assert 'Lean default kernel accepts the solution' in p.stdout
    if a.action=='nanoda':
        cfg=json.loads(Path('tools/Exact15.json').read_text())
        assert set(cfg['permitted_axioms'])==allowed and cfg['unpermitted_axiom_hard_error'] and not cfg.get('unsafe_permit_all_axioms')
        cfg.update(export_file_path=str(f),num_threads=a.jobs)
        with tempfile.TemporaryDirectory() as d:
            j=Path(d)/'cfg.json';j.write_text(json.dumps(cfg))
            p=run('nanoda_bin',j,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,text=True)
            print(p.stdout)
            assert 'declarations with no errors' in p.stdout
if __name__=='__main__':
    parser=argparse.ArgumentParser()
    parser.add_argument('action',choices=['inventory','fast','build','audit','leanchecker','nanoda'])
    parser.add_argument('--work',type=Path,default=Path('work'))
    parser.add_argument('-j','--jobs',type=int,default=1)
    parser.add_argument('--emit',action='store_true')
    args=parser.parse_args()
    if args.action=='inventory':inventory()
    elif args.action=='fast':fast()
    elif args.action in ('audit','build'):source(args)
    else:replay(args)
