"""Experimental offline Axiom tactic-ranking kit. Suggests only; never runs tactics."""
from pathlib import Path
import argparse,hashlib,json,math,re
MAX_MODEL_BYTES=131072
TACTICS=("intros; rfl","intros; simp","intros; omega","intros; simp_all","intros; exact?","intros; first | assumption | contradiction | decide")
def digest(raw):return hashlib.sha256(raw).hexdigest()
def model_load(path,expected_sha):
    if path.stat().st_size>MAX_MODEL_BYTES:raise ValueError("model exceeds bound")
    raw=path.read_bytes()
    if digest(raw)!=expected_sha:raise ValueError("model hash mismatch")
    m=json.loads(raw)
    if m.get("version")!="tactic-agent-0001" or tuple(m.get("tactics",[]))!=TACTICS or m.get("eligibleForRelease") is not False:raise ValueError("unexpected experimental model metadata")
    def vector(x,n):return type(x) is list and len(x)==n and all(type(v) in (int,float) and math.isfinite(v) and abs(v)<=100 for v in x)
    def matrix(x,n,k):return type(x) is list and len(x)==n and all(vector(v,k) for v in x)
    w,b,q,c=m["weights"]
    if not(matrix(w,64,16) and vector(b,16) and matrix(q,16,6) and vector(c,6)):raise ValueError("invalid model shape or values")
    return m
def feature(text):
    if type(text) is not str or not text.strip() or len(text.encode())>16384:raise ValueError("provide a bounded Lean statement")
    text=" "+re.sub(r"\s+"," ",text)+" ";x=[0.0]*64
    for i in range(len(text)-2):
        h=hashlib.sha256(text[i:i+3].encode()).digest();x[h[0]%64]+=1 if h[1]&1 else -1
    z=max(1,math.sqrt(sum(v*v for v in x)));return [v/z for v in x]
def rank(statement,model):
    x=feature(statement); w,b,q,c=model["weights"]
    h=[math.tanh(sum(x[i]*w[i][j] for i in range(64))+b[j]) for j in range(16)]
    scores=[1/(1+math.exp(-max(-30,min(30,sum(h[i]*q[i][j] for i in range(16))+c[j])))) for j in range(6)]
    return {"status":"proposals_only","proofVerified":False,"modelVersion":model["version"],"candidates":[{"tactic":TACTICS[j],"rankingScore":scores[j]} for j in sorted(range(6),key=lambda j:(-scores[j],j))]}
def main():
    p=argparse.ArgumentParser();p.add_argument("--model",type=Path,required=True);p.add_argument("--sha256",required=True);p.add_argument("--statement",required=True);a=p.parse_args()
    print(json.dumps(rank(a.statement,model_load(a.model,a.sha256)),ensure_ascii=False,indent=2))
if __name__=="__main__":main()
