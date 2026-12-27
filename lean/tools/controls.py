"""Reject a missing row, altered row or bogus/omitted pruning witness."""
from pathlib import Path
import subprocess,tempfile,sys
def main():
    checker=Path(sys.argv[1]).resolve()
    inp=Path(sys.argv[2])
    tbl=(inp/'all.txt').read_text()
    trace=(inp/'paths.cert').read_text()
    with tempfile.TemporaryDirectory() as w:
        t=Path(w)/'trace'; b=Path(w)/'blocks'
        def run(name,lines,cert,success):
            t.write_text(cert); b.write_text(lines)
            r=subprocess.run([str(checker),str(t),str(b)],capture_output=True,text=True)
            if r.returncode!=(0 if success else 1):raise RuntimeError(str((name,r)))
            print(name,'ACCEPT' if success else r.stderr.strip())
        run("original",tbl,trace,True)
        run("missing first endpoint",tbl.split('\n',1)[1],trace,False)
        run("bad mask",'0 '+tbl.split(' ',1)[1],trace,False)
        run("extra endpoint",tbl+tbl.splitlines()[0]+'\n',trace,False)
        firstcut=next(s for s in trace.splitlines() if s!='.')
        run("repeated row in witness",tbl,trace.replace(firstcut+'\n','0 0\n',1),False)
        run("non-improvement",tbl,trace.replace(firstcut+'\n','0\n',1),False)
        run("lost last branch",tbl,trace.rsplit('\n',2)[0]+'\n',False)
    print("PASS six rejection controls and one positive control")
if __name__=='__main__':main()
