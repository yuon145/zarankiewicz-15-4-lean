"""Use a volatile disk-backed heap, keep the checker and exported proof unchanged."""
from pathlib import Path
import sys, os, subprocess,time,hashlib,json,resource,tempfile,shutil
def sha256(p):
 with p.open('rb') as f:return hashlib.file_digest(f,'sha256').hexdigest()
tool=Path(shutil.which('nanoda_bin')).resolve()
lib=Path(sys.argv[1]).resolve()
folder=Path(sys.argv[2]).resolve()
proof=Path(sys.argv[3]).resolve()
size=int(sys.argv[4]);threads=int(sys.argv[5])
if not __debug__:raise RuntimeError('Enable assertions')
assert sha256(tool)=='8241c5e6baa29490aa118d382f97961b208ae730fdb96545c2abed74c9ece5a8'
assert sha256(lib)=='6440e31c8f028a99e63c4ae8e11c943d3d3d9fc77440d2de29fff896aa1edba5'
assert sha256(proof)=='8f2b866a4d1f35558a639375b58354c8fc5bd774324d1efd44649b4fe5545e27'
assert shutil.disk_usage(folder).free>size+1073741824
print('Nanoda full replay, unmodified checker and export, temporary file-backed memory',flush=True)
print('checker SHA256',sha256(tool),'allocator SHA256',sha256(lib),'proof SHA256',sha256(proof),flush=True)
cfg={'export_file_path':str(proof),'num_threads':threads,'permitted_axioms':['Classical.choice','Quot.sound','propext'],'unpermitted_axiom_hard_error':True,'pp_to_stdout':True,'print_success_message':True,'nat_extension':True,'string_extension':True}
print('pool capacity in bytes',size,'workers',threads,'allowed',cfg['permitted_axioms'],flush=True)
with tempfile.TemporaryDirectory(dir=folder) as d:
  v=Path(d)/'cfg.json';v.write_text(json.dumps(cfg))
  env=dict(os.environ,LD_PRELOAD=str(lib),VMMALLOC_POOL_SIZE=str(size),VMMALLOC_POOL_DIR=d)
  t=time.monotonic()
  p=subprocess.Popen([str(tool),str(v)],env=env,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,text=True)
  root=Path('/proc')/str(p.pid)
  try:
    while True:
      try:out=p.communicate(timeout=10)[0];break
      except subprocess.TimeoutExpired:
        try:
          rss={x.split(':')[0]:x.split(':')[1].split()[0] for x in (root/'status').read_text().splitlines() if x.startswith(('VmRSS:','VmHWM:','RssFile:','RssAnon:'))}
          cpu=sum(map(int,(root/'stat').read_text().split()[13:15]))/os.sysconf('SC_CLK_TCK')
          print(round(time.monotonic()-t,1),'s RSS',rss.get('VmRSS'),'kB file',rss.get('RssFile'),'anon',rss.get('RssAnon'),'cpu(s)',cpu,flush=True)
        except (OSError,IndexError,ValueError): pass
  finally:
    if p.poll() is None:p.terminate()
  print(out,flush=True)
  r=resource.getrusage(resource.RUSAGE_CHILDREN)
  print('seconds',round(time.monotonic()-t,2),'CPU seconds',round(r.ru_utime+r.ru_stime,3),'peak KiB',r.ru_maxrss)
  print('exit',p.returncode)
  if p.returncode==0 and 'declarations with no errors' in out:print('PASS Exact15 nanoda_bin')
  else:sys.exit(1)
