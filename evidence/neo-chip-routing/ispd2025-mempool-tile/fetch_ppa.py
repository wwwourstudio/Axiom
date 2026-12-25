# Author: Uncle Ted.
# Select only organizer Nangate45 LEF/LIB/RC data from the public archive.
import hashlib,json,pathlib,struct,subprocess,zlib
root=pathlib.Path('.')
url='https://www.ispd.cc/contests/25/ISPD2025_benchmarks.zip'
total=3269285853
tail=(root/'zip-tail.bin').read_bytes()
base=total-len(tail)
end=struct.unpack_from('<4s4H2LH',tail,tail.rfind(b'PK\x05\x06'))
pos=end[6]-base
resources=[]
for _ in range(end[4]):
 t=struct.unpack_from('<4s6H3L5H2L',tail,pos)
 assert t[0]==b'PK\x01\x02'
 n=tail[pos+46:pos+46+t[10]].decode()
 pos+=46+sum(t[10:13])
 if '/NanGate45/' in n and n.endswith(('.lef','.lib','/setRC.tcl')):
  resources.append((n,t))
assert len(resources)==30,len(resources)
a=min(t[16] for n,t in resources); b=max(t[16]+t[8]+512 for n,t in resources)
rawfile=root/'zip-ppa.bin';headers=root/'zip-ppa.headers'
subprocess.run(['curl','-fsSL','--retry','2','--max-time','90','--range',f'{a}-{b}','--max-filesize',str(b-a+1),'-D',str(headers),'-o',str(rawfile),url+f'?neo_range={a}'],check=True)
assert f'content-range: bytes {a}-{b}/{total}' in headers.read_text().lower()
raw=rawfile.read_bytes(); manifest={}
for n,t in resources:
 off=t[16]-a
 h=struct.unpack_from('<4s5H3L2H',raw,off)
 assert h[0]==b'PK\x03\x04' and t[4]==8
 assert raw[off+30:off+30+h[9]].decode()==n
 off+=30+h[9]+h[10]
 d=zlib.decompress(raw[off:off+t[8]],-15)
 assert len(d)==t[9] and zlib.crc32(d)==t[7]
 path=root/'ppa-inputs'/n.split('/',1)[1]
 path.parent.mkdir(parents=True,exist_ok=True)
 path.write_bytes(d)
 manifest[str(path.relative_to(root/'ppa-inputs'))]={'bytes':len(d),'sha256':hashlib.sha256(d).hexdigest()}
(root/'ppa-inputs'/'sha256.json').write_text(json.dumps(manifest,indent=2)+'\n')
print('verified',len(manifest),'files',sum(x['bytes'] for x in manifest.values()),'bytes')
