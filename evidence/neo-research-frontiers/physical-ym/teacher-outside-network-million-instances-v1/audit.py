#!/usr/bin/env python3
import collections,gzip,hashlib,json,pathlib
import numpy as np
import run
P=pathlib.Path(__file__).resolve().parent
result=json.loads((P/'result.json').read_text())
def file_sha(path):
 h=hashlib.sha256()
 with path.open('rb') as f:
  while b:=f.read(1024*1024):h.update(b)
 return h.hexdigest()
def audit(name,heldout):
 path=P/name;expected=result['heldout' if heldout else 'million'];h=hashlib.sha256();counts=collections.Counter();examples={};sample_count=0
 with gzip.open(path,'rb') as f:
  for index,line in enumerate(f):
   h.update(line);r=json.loads(line);c=r['case'];fidx=index//(10 if heldout else 100000)
   if heldout:
    k=index%10;i=1000+k;j=k*9+3;mode=2;feature_index=1000001+fidx*10+k;ident=f'outside-cov-v1/heldout/{fidx}/{k}'
   else:
    i,j=divmod(index%100000,100);mode=(i+j)%2;feature_index=index+1;ident=f'outside-cov-v1/{fidx}/{i}/{j}'
   assert r['id']==ident and c==run.params(fidx,i,j,mode) and r['feature_index']==feature_index
   assert r['shared_notes_sha256']==result['notes_sha256'] and r['prereg_sha256']==result['prereg_sha256'] and r['model']==result['model_sha256'] and not r['physical_wilson_proof']
   scores=r['compatible_scores'];a=r['selected_action'];assert a==(12 if scores[0]>=scores[1] else 17)
   ch=r['checker'];n,d,t,u=map(int,[ch['numeric_numerator'],ch['numeric_denominator'],ch['bound_numerator'],ch['bound_denominator']]);assert d>0 and u>0 and n>=0
   outcome='bound_holds' if n*u<=t*d else 'counterexample';assert outcome==ch['outcome'] and ch['independent_exact_agreement'] and ch['route']==('finite_sum' if a==12 else 'covariance_energy')
   counts[(c['family'],outcome)]+=1;counts[(c['family'],'action_'+str(a))]+=1
   key=c['family']+'|'+outcome
   if key not in examples:examples[key]={'id':ident,'input':r['input'],'checker':ch}
   if heldout or index%997==0:
    desc,n2,d2,t2,u2=run.case(fidx,i,j,mode,a);assert desc==r['input'] and n*d2==n2*d and t*u2==t2*u
    z=run.feature(desc,feature_index)@run.W
    assert np.max(np.abs(z[[12,17]]-scores))<1e-11 and int(np.argmax(z))==r['global_argmax'];sample_count+=1
 count=index+1
 assert count==expected['count'] and h.hexdigest()==expected['raw_sha256'] and file_sha(path)==expected['gzip_sha256']
 for family in run.spec['families']:
  fid=family['id']
  for k in ('bound_holds','counterexample','action_12','action_17'):
   assert counts[(fid,k)]==expected['stats'][fid].get(k,0)
 return {'ordered_unique_ids':count,'integer_comparisons_checked':count,'inference_and_case_samples_replayed':sample_count,'raw_sha256':h.hexdigest(),'gzip_sha256':file_sha(path),'first_examples':examples}
main=audit('million.jsonl.gz',False);held=audit('heldout.jsonl.gz',True)
# Numeric ordinal feature is genuinely distinct across all million evaluations.
indices=np.arange(1,1000001,dtype=np.float64)
assert np.all(np.diff(np.log1p(indices)/np.log1p(2000000))>0)
report={'million':main,'heldout':held,'all_numeric_ordinal_features_strictly_distinct':True,'verdict':'exact archive audit passed'}
(P/'archive-audit.json').write_text(json.dumps(report,indent=2,sort_keys=True))
print('ARCHIVE_AUDIT_PASS',main['ordered_unique_ids'],held['ordered_unique_ids'],main['inference_and_case_samples_replayed'],held['inference_and_case_samples_replayed'])
