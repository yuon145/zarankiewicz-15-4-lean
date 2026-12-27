import sys,re,os,subprocess,concurrent.futures as cf,time
from pathlib import Path
def build(base,out,target,workers,warnings):
 base,out=Path(base),Path(out);out.mkdir(exist_ok=True)
 jobs={};deps={}
 def collect(m):
  f=base/(m.replace('.','/')+'.lean')
  if m in jobs or not f.is_file():return
  jobs[m]=f
  deps[m]=set(re.findall(r'^import ([\w.]+)',f.read_text(),re.M))
  for d in deps[m]:collect(d)
 collect(target)
 if target not in jobs:raise ValueError(target)
 print('size',len(jobs),flush=True)
 def one(m):
  src=jobs[m];obj=out/src.relative_to(base).with_suffix('.olean')
  if obj.exists():return
  obj.parent.mkdir(parents=True,exist_ok=True)
  args=['lean','-j1','-s262144','-R',base]
  if warnings:args+=['-DwarningAsError=true']
  start=time.monotonic()
  p=subprocess.run(args+['-o',obj,src],capture_output=True,text=True)
  print(m, p.returncode, round(time.monotonic()-start,2), (p.stdout+p.stderr)[:2000] if p.returncode else '',flush=True)
  p.check_returncode()
 with cf.ThreadPoolExecutor(workers) as pool:
  left=set(jobs);running={}
  while left:
   for m in sorted(left-set(running.values())):
    if len(running)>=workers:break
    if not deps[m]&left:running[pool.submit(one,m)]=m
   assert running
   for f in cf.wait(running,return_when=cf.FIRST_COMPLETED)[0]:
    f.result();left.remove(running.pop(f))
 print('PASS',target,len(jobs),flush=True)
if __name__=='__main__':build(*sys.argv[1:4],int(sys.argv[4]),sys.argv[5:]!=['warnings'])
