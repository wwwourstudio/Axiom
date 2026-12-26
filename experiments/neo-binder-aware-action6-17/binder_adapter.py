"""Exact bounded binder-normalization functions extracted from qualified runner."""
import re

ID=r'[A-Za-z_][A-Za-z_0-9]*'

FREE={'Rate','mass','flow'}

token=re.compile(r'\s+|[A-Za-z_][A-Za-z_0-9]*|[0-9]+|ℝ|≤|<|=|→|[()+*/:\-]')

def parse(s):
 # Rigorous limited subset: exactly one explicit grouped universal real binder.
 # No nested binder, autoImplicit, shadowing, unknown free name, or comments.
 m=re.fullmatch(r'\s*∀\s*(\([^(),]+\)|[^(),]+)\s*,\s*(.+)',s)
 if not m:raise ValueError('unsupported quantifier form')
 header=m.group(1).strip()
 if header.startswith('('):header=header[1:-1].strip()
 a=re.fullmatch(r'('+ID+r'(?:\s+'+ID+r')*)\s*:\s*ℝ',header)
 if not a:raise ValueError('unsupported binder type/group')
 names=a.group(1).split()
 if not 1<=len(names)<=16 or len(names)!=len(set(names)) or set(names)&FREE:raise ValueError('duplicate or reserved binder')
 body=m.group(2);tokens=[];i=0;balance=0
 while i<len(body):
  z=token.match(body,i)
  if not z:raise ValueError('unsupported body token')
  v=z.group();i=z.end()
  if v.isspace():continue
  if re.fullmatch(ID,v) and v not in set(names)|FREE:raise ValueError('undeclared free identifier')
  if v=='(':balance+=1
  if v==')':
   balance-=1
   if balance<0:raise ValueError('unbalanced body')
  tokens.append(v)
 if balance or '→' not in tokens or not all(n in tokens for n in names):raise ValueError('unbalanced/missing arrow or unused binder')
 return names,tokens

def normalize(s):
 names,tokens=parse(s);mapping={n:'binder_'+chr(97+i) for i,n in enumerate(names)}
 return '∀ ('+' '.join(mapping[n] for n in names)+' : ℝ), '+' '.join(mapping.get(t,t) for t in tokens)

def rename(s, prefix):
 ns,ts=parse(s);mp={n:prefix+'_'+chr(97+i) for i,n in enumerate(ns)}
 return '∀ ('+' '.join(mp[n] for n in ns)+' : ℝ), '+' '.join(mp.get(t,t) for t in ts)
