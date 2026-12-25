import pathlib,json,hashlib,datetime,sys
base=pathlib.Path.home()/'NeoRuntime/neo-wilson-backward-20-million-v1';root=base/'doubled_instances';root.mkdir(exist_ok=True)
direct=json.loads((base/'red_doubled_directives.json').read_text())
def now():return datetime.datetime.now(datetime.timezone.utc).isoformat()
def event(p,status,**kw):
 with (p/'attempt.jsonl').open('a') as f:f.write(json.dumps({'utc':now(),'status':status,**kw},ensure_ascii=False)+'\n')
def load(p):return json.loads((p/'state.json').read_text())
def save(p,x):q=p/'state.tmp';q.write_text(json.dumps(x,ensure_ascii=False,indent=2)+'\n');q.replace(p/'state.json')
if sys.argv[1]=='init':
 for x in direct:
  p=root/x['id'];p.mkdir(exist_ok=False)
  (p/'directive.json').write_text(json.dumps(x,ensure_ascii=False,indent=2)+'\n')
  sha=hashlib.sha256((p/'directive.json').read_bytes()).hexdigest()
  save(p,{'instance_id':x['id'],'status':'queued','checkpoint_sha256':x['checkpoint_sha256'],'directive_sha256':sha,'parent_packet':x['packet_id'],'shared_immutable_weights':str(base/'checkpoint.npz'),'prior_note':x['prior_note'],'selected_action':x['selected_action'],'selected_rank':x['compatible_rank'],'worker':None,'results':[]})
  event(p,'queued',directive_sha256=sha,selected_action=x['selected_action'])
elif sys.argv[1]=='dispatch':
 _,_,id,worker=sys.argv;p=root/id;x=load(p);assert x['status']=='queued';x.update(status='dispatched',worker=worker);save(p,x);event(p,'dispatched',worker=worker,action=x['selected_action'])
elif sys.argv[1]=='result':
 _,_,id,commit,scope=sys.argv;p=root/id;x=load(p);assert x['status']=='dispatched';x.update(status='result_reported',results=[{'commit':commit,'scope':scope}]);save(p,x);event(p,'result_reported',commit=commit,scope=scope)
elif sys.argv[1]=='review':
 _,_,id,reviewer,scope=sys.argv;p=root/id;x=load(p);assert x['status']=='result_reported';x.update(status='accepted_scope',review={'reviewer':reviewer,'scope':scope});save(p,x);event(p,'accepted_scope',reviewer=reviewer,scope=scope)
else:raise RuntimeError('unknown command')

