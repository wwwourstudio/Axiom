import json,time
import queue_service as q
c=q.init()
q.register(c,'mac-approved');token=(q.STATE/'mac-approved.token').read_text()
for w,t in [('unapproved','bad'),('mac-approved','bad')]:
 try:q.claim(c,w,t);raise AssertionError('unauthorized claim admitted')
 except PermissionError:pass
old=q.claim(c,'mac-approved',token,.05);assert old['name']=='Independent';assert q.claim(c,'mac-approved',token) is None
c.close();time.sleep(.06);c=q.init()
new=q.claim(c,'mac-approved',token);assert new['id']==old['id'] and new['lease']!=old['lease'] and new['attempt']==2
first=q.native(c,'mac-approved',token,new);assert first['accepted']
try:q.admit(c,'mac-approved',token,old,{**first,'lease':old['lease']});raise AssertionError('stale receipt admitted')
except ValueError:pass
a=q.serve(c,'mac-approved',token,1);assert len(a)==1 and not a[0]['accepted'] and 'sorryAx' in a[0]['log']
assert q.status(c)['jobs'][3]['state']=='queued'
print('Initial failure rejected, dependent gated; service restart',flush=True);c.close();c=q.init()
b=q.serve(c,'mac-approved',token,2);assert len(b)==2 and all(r['accepted'] for r in b)
assert b[1]['imports']=={'Prerequisite':b[0]['artifact'],'Independent':first['artifact']}
assert q.fh(q.STATE/'objects'/first['artifact'])==first['artifact']
assert q.serve(c,'mac-approved',token)==[] and q.status(c)['receipts']==4
print(json.dumps(dict(authNegative=2,staleLeaseRejected=True,leaseRecovered=True,duplicateAdmissionChecked=4,nativeAccepted=3,nativeRejected=1,dependentGated=True,acceptedObjectUnchanged=True,repeatAccepted=0,status=q.status(c)),indent=2))
