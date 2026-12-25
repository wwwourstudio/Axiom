import pathlib as p,re,struct as s,subprocess as sp,zlib as z
root=p.Path('.')
url='https://www.ispd.cc/contests/25/ISPD2025_benchmarks.zip'
total=3269285853
tail_file=root/'zip-tail.bin'
if not tail_file.exists():
 a=total-131072; b=total-1; headers=root/'zip-range.headers'
 sp.run(['curl','-fsSL','--retry','2','--max-time','90','--range',f'{a}-{b}','--max-filesize','131072','-D',str(headers),'-o',str(tail_file),url],check=True)
 assert f'content-range: bytes {a}-{b}/{total}' in headers.read_text().lower()
tail=tail_file.read_bytes()
assert len(tail)==131072
base=total-len(tail)
e=s.unpack_from('<4s4H2LH',tail,tail.rfind(b'PK\x05\x06'))
pos=e[6]-base
resources=[]
for i in range(e[4]):
 t=s.unpack_from('<4s6H3L5H2L',tail,pos)
 assert t[0]==b'PK\x01\x02'
 n=tail[pos+46:pos+46+t[10]].decode()
 pos+=46+sum(t[10:13])
 if re.search(r'/visible/mempool_tile_wrap/mempool_tile_wrap\.(?:cap|net|def|sdc|v\.gz)$|/evaluation/(?:evaluation\.sh|evaluator\.cpp|makefile)$|/(?:run_evaluation\.sh|openroad_evaluation\.tcl)$',n):
  resources.append((n,t))
assert len(resources)==10,resources
out=root/'official'
out.mkdir(exist_ok=True)
for group in [resources[:5],resources[5:8],resources[8:]]:
 a=min(t[16] for _,t in group); b=max(t[16]+t[8]+512 for _,t in group)
 temp=root/f'zip-{a}.bin'; hdr=root/f'zip-{a}.headers'
 sp.run(['curl','-fsSL','--retry','2','--max-time','90','--range',f'{a}-{b}','--max-filesize',str(b-a+1),'-D',str(hdr),'-o',str(temp),url+f'?neo_range={a}'],check=True)
 assert f'content-range: bytes {a}-{b}/{total}' in hdr.read_text().lower()
 raw=temp.read_bytes()
 for n,t in group:
  i=t[16]-a
  h=s.unpack_from('<4s5H3L2H',raw,i)
  assert h[0]==b'PK\x03\x04' and t[4]==8
  assert raw[i+30:i+30+h[9]].decode()==n
  i+=30+h[9]+h[10]
  d=z.decompress(raw[i:i+t[8]],-15)
  assert len(d)==t[9] and z.crc32(d)==t[7]
  (out/p.Path(n).name).write_bytes(d)
  print(n,len(d),flush=True)
