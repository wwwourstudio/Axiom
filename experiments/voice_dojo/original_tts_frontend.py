#!/usr/bin/env python3
"""Original bounded US-English TTS front end. No acoustic model or audio."""
import argparse, calendar, json, re, sys
from datetime import date
from dataclasses import dataclass, asdict

# Manually written ARPABET-like phones, not imported from a lexicon or model.
raw_lexicon = """
zero Z IH1 R OW0
one W AH1 N
two T UW1
three TH R IY1
four F AO1 R
five F AY1 V
six S IH1 K S
seven S EH1 V AH0 N
eight EY1 T
nine N AY1 N
ten T EH1 N
eleven IH0 L EH1 V AH0 N
twelve T W EH1 L V
thirteen TH ER0 T IY1 N
fourteen F AO0 R T IY1 N
fifteen F IH0 F T IY1 N
sixteen S IH0 K S T IY1 N
seventeen S EH0 V AH0 N T IY1 N
eighteen EY0 T IY1 N
nineteen N AY0 N T IY1 N
twenty T W EH1 N T IY0
thirty TH ER1 T IY0
forty F AO1 R T IY0
fifty F IH1 F T IY0
sixty S IH1 K S T IY0
seventy S EH1 V AH0 N T IY0
eighty EY1 T IY0
ninety N AY1 N T IY0
hundred HH AH1 N D R AH0 D
thousand TH AW1 Z AH0 N D
million M IH1 L Y AH0 N
minus M AY1 N AH0 S
plus P L AH1 S
point P OY1 N T
percent P ER0 S EH1 N T
dollar D AA1 L ER0
dollars D AA1 L ER0 Z
cent S EH1 N T
cents S EH1 N T S
and AE1 N D
oh OW1
zeroth Z IH1 R OW0 TH
first F ER1 S T
second S EH1 K AH0 N D
third TH ER1 D
fourth F AO1 R TH
fifth F IH1 F TH
sixth S IH1 K S TH
seventh S EH1 V AH0 N TH
eighth EY1 T TH
ninth N AY1 N TH
tenth T EH1 N TH
eleventh IH0 L EH1 V AH0 N TH
twelfth T W EH1 L F TH
thirteenth TH ER0 T IY1 N TH
fourteenth F AO0 R T IY1 N TH
fifteenth F IH0 F T IY1 N TH
sixteenth S IH0 K S T IY1 N TH
seventeenth S EH0 V AH0 N T IY1 N TH
eighteenth EY0 T IY1 N TH
nineteenth N AY0 N T IY1 N TH
twentieth T W EH1 N T IY0 AH0 TH
thirtieth TH ER1 T IY0 AH0 TH
fortieth F AO1 R T IY0 AH0 TH
fiftieth F IH1 F T IY0 AH0 TH
sixtieth S IH1 K S T IY0 AH0 TH
seventieth S EH1 V AH0 N T IY0 AH0 TH
eightieth EY1 T IY0 AH0 TH
ninetieth N AY1 N T IY0 AH0 TH
hundredth HH AH1 N D R AH0 D TH
thousandth TH AW1 Z AH0 N D TH
millionth M IH1 L Y AH0 N TH
january JH AE1 N Y UW0 EH2 R IY0
february F EH1 B R UW0 EH2 R IY0
march M AA1 R CH
april EY1 P R AH0 L
may M EY1
june JH UW1 N
july JH UW0 L AY1
august AO1 G AH0 S T
september S EH0 P T EH1 M B ER0
october AA0 K T OW1 B ER0
november N OW0 V EH1 M B ER0
december D IH0 S EH1 M B ER0
for F AO1 R
example IH0 G Z AE1 M P AH0 L
that DH AE1 T
is IH1 Z
et EH1 T
cetera S EH1 T ER0 AH0
versus V ER1 S AH0 S
approximately AH0 P R AA1 K S AH0 M AH0 T L IY0
mister M IH1 S T ER0
miz M IH1 Z
missus M IH1 S AH0 Z
nasa N AE1 S AH0
hello HH EH0 L OW1
world W ER1 L D
please P L IY1 Z
say S EY1
the DH AH0
a AH0
an AE1 N
to T UW1
at AE1 T
on AA1 N
in IH1 N
of AH1 V
we W IY1
have HH AE1 V
you Y UW1
are AA1 R
ready R EH1 D IY0
thank TH AE1 NG K
today T AH0 D EY1
tomorrow T AH0 M AA1 R OW0
invoice IH1 N V OY2 S
total T OW1 T AH0 L
event IH0 V EH1 N T
date D EY1 T
time T AY1 M
call K AO1 L
meet M IY1 T
chairs CH EH1 R Z
tables T EY1 B AH0 L Z
units Y UW1 N IH0 T S
price P R AY1 S
cost K AO1 S T
can K AE1 N
not N AA1 T
no N OW1
yes Y EH1 S
don't D OW1 N T
can't K AE1 N T
it's IH1 T S
i AY1
test T EH1 S T
pay P EY1
due D UW1
"""
LEXICON={row.split()[0]:tuple(row.split()[1:]) for row in raw_lexicon.strip().splitlines()}
LETTERS=dict(zip("ABCDEFGHIJKLMNOPQRSTUVWXYZ",(
 "EY1|B IY1|S IY1|D IY1|IY1|EH1 F|JH IY1|EY1 CH|AY1|JH EY1|K EY1|EH1 L|EH1 M|EH1 N|OW1|P IY1|K Y UW1|AA1 R|EH1 S|T IY1|Y UW1|V IY1|D AH1 B AH0 L Y UW0|EH1 K S|W AY1|Z IY1").split("|")))
SPELL=set("AI API CPU GPU QPU TPU USB FBI PDF HTML HTTP HTTPS URL USA UK CEO CFO FAQ GPS DNA RNA TTS ASR".split())
DOTTED_SPELL=SPELL|{"US","AM","PM"}
MONTHS="january february march april may june july august september october november december".split()
ABBR={"e.g.":"for example","i.e.":"that is","etc.":"et cetera","vs.":"versus","approx.":"approximately","mr.":"mister","mrs.":"missus","ms.":"miz"}
AMBIG_ABBR=set("st. dr. no. pt. inc. est. ft. min. sec. a.d. b.c.".split())
HETERONYMS=set("read lead bass wind live close record object address tear bow minute present produce refuse invalid polish does wound dove row sow desert project conduct use sewer august".split())
LOW="zero one two three four five six seven eight nine ten eleven twelve thirteen fourteen fifteen sixteen seventeen eighteen nineteen".split()
TENS=["","","twenty","thirty","forty","fifty","sixty","seventy","eighty","ninety"]
ORD=dict(zip(LOW,"zeroth first second third fourth fifth sixth seventh eighth ninth tenth eleventh twelfth thirteenth fourteenth fifteenth sixteenth seventeenth eighteenth nineteenth".split()))
ORD.update(dict(zip(TENS[2:],"twentieth thirtieth fortieth fiftieth sixtieth seventieth eightieth ninetieth".split())))
ORD.update(hundred="hundredth",thousand="thousandth",million="millionth")
MAX_INT=999999999
N=r"\d+(?:,\d+)*(?:\.\d+)?"
RX=re.compile(
 rf"(?P<space>\s+)|(?P<iso>\d{{4}}-\d{{1,2}}-\d{{1,2}}(?!\d))|"
 rf"(?P<slash>\d+(?:/\d+){{1,2}})|(?P<range>\d+\s*[-–]\s*\d+(?!\d))|"
 rf"(?P<time>\d{{1,3}}:\d{{1,3}}(?::\d{{1,3}})?)|(?P<currency>[+-]?[$]{N})|"
 rf"(?P<ordinal>\d+(?:st|nd|rd|th)(?![A-Za-z]))|(?P<compound>\d+(?:[A-Za-z]+\d*)+)|"
 rf"(?P<percent>[+-]?{N}%)|(?P<number>[+-]?{N})|"
 rf"(?P<dotted>(?:[A-Za-z]\.){{2,}})|(?P<abbr>(?i:etc|vs|approx|mr|mrs|ms|st|dr|no|pt|inc|est|ft|min|sec)\.)|"
 rf"(?P<word>[A-Za-z]+(?:['’][A-Za-z]+)*)|(?P<punct>\.{{3}}|[.,?!;:()\[\]“”\"'—–-…])|(?P<unknown>.)",re.ASCII)
PROSODY={".":(300,"declarative"),"?":(350,"question"),"!":(350,"emphasis"),",":(150,"continuation"),
 ";":(220,"continuation"),":":(200,"continuation"),"…":(400,"suspended"),"...":(400,"suspended"),
 "—":(180,"continuation"),"–":(180,"continuation"),"-":(60,"join"),"(":(40,"aside_open"),")":(40,"aside_close"),
 "[":(40,"aside_open"),"]":(40,"aside_close"),'"':(0,"quote"),"'":(0,"quote"),"“":(0,"quote"),"”":(0,"quote")}
@dataclass(frozen=True)
class Token:
    kind:str; source:str; spoken:str; phonemes:tuple; status:str
    reason:str=""; pause_ms:int=0; contour:str=""; start:int=0; end:int=0

def cardinal(n):
    if not 0<=n<=MAX_INT:raise ValueError("integer out of range")
    if n<20:return [LOW[n]]
    if n<100:return [TENS[n//10]]+(cardinal(n%10) if n%10 else [])
    for scale,name in ((1000000,"million"),(1000,"thousand"),(100,"hundred")):
        if n>=scale:return cardinal(n//scale)+[name]+(cardinal(n%scale) if n%scale else [])
    raise AssertionError("unreachable")

def ordinal(n):
    words=cardinal(n);words[-1]=ORD[words[-1]];return words

def num_parts(s):
    sign=[]
    if s.startswith(("-","+")):sign=["minus" if s[0]=="-" else "plus"];s=s[1:]
    if len(s)>22:raise ValueError("numeric token too long")
    whole,_,frac=s.partition(".")
    if "," in whole and not re.fullmatch(r"\d{1,3}(?:,\d{3})+",whole):raise ValueError("invalid thousands grouping")
    whole=whole.replace(",","")
    if len(whole)>1 and whole[0]=="0":raise ValueError("leading zeros may indicate identifier")
    if len(whole)>9 or len(frac)>6:raise ValueError("numeric magnitude or precision exceeds limit")
    return sign,int(whole),frac

def num_words(s):
    sign,n,frac=num_parts(s)
    return sign+cardinal(n)+(["point"]+[LOW[int(x)] for x in frac] if frac else [])

def expand(kind,s):
    if kind=="iso":
        if not re.fullmatch(r"\d{4}-\d{2}-\d{2}",s):raise ValueError("invalid ISO date")
        d=date.fromisoformat(s)
        if d.year<1000:raise ValueError("date year outside supported range")
        return [MONTHS[d.month-1]]+ordinal(d.day)+cardinal(d.year)
    if kind in {"slash","range","compound"}:raise ValueError("ambiguous slash/range/identifier")
    if kind=="time":
        if not re.fullmatch(r"\d{2}:\d{2}",s):raise ValueError("time must be explicit HH:MM")
        h,m=map(int,s.split(":"))
        if h>23 or m>59:raise ValueError("invalid time")
        result=cardinal(h%12 or 12)
        if m:result+=(["oh"] if m<10 else [])+cardinal(m)
        return result+["LETTER:A" if h<12 else "LETTER:P","LETTER:M"]
    if kind=="currency":
        sign,n,frac=num_parts(s.replace("$",""))
        if sign or len(frac)>2:raise ValueError("signed currency or excess USD precision")
        c=int(frac.ljust(2,"0")) if frac else 0
        return cardinal(n)+["dollar" if n==1 else "dollars"]+(["and"]+cardinal(c)+["cent" if c==1 else "cents"] if c else [])
    if kind=="ordinal":
        _,n,_=num_parts(s[:-2])
        suffix="th" if 11<=n%100<=13 else {1:"st",2:"nd",3:"rd"}.get(n%10,"th")
        if s[-2:]!=suffix:raise ValueError("incorrect ordinal suffix")
        return ordinal(n)
    if kind=="percent":return num_words(s[:-1])+["percent"]
    if kind=="number":return num_words(s)
    lower=s.lower().replace("’","'")
    if kind in {"abbr","dotted"}:
        if lower in AMBIG_ABBR:raise ValueError("ambiguous abbreviation")
        if lower in ABBR:return ABBR[lower].split()
        acronym=s.replace(".","").upper()
        if acronym in DOTTED_SPELL:return ["LETTER:"+x for x in acronym]
        raise ValueError("unknown abbreviation")
    if kind=="word":
        if s=="NASA":return ["nasa"]
        if s in SPELL:return ["LETTER:"+x for x in s]
        if s in {"US","AM","PM"}:raise ValueError("ambiguous uppercase abbreviation; use explicit dotted form")
        if len(s)>1 and s.isupper():raise ValueError("unknown acronym or uppercase emphasis")
        if lower in HETERONYMS:raise ValueError("context-dependent heteronym")
        return [lower]
    raise ValueError("unsupported symbol")

def pronunciation(word,source,start,end):
    if word.startswith("LETTER:"):
        c=word[7:];return Token("letter",source,c,tuple(LETTERS[c].split()),"ready",start=start,end=end)
    phones=LEXICON.get(word)
    return Token("word",source,word,phones or (),"ready" if phones else "unresolved",
        "" if phones else "word not in handcrafted lexicon",start=start,end=end)

def normalize(text):
    def fail(reason):return {"status":"unresolved","tokens":[],"issues":[reason]}
    if not isinstance(text,str):return fail("text must be string")
    if len(text)>4096:return fail("text exceeds 4096 characters")
    if not text.strip():return fail("empty text")
    if any((ord(c)<32 and c not in "\t\r\n") or ord(c)==127 for c in text):return fail("unsupported control character")
    if re.search(r"\d(?:\.\d+)?\.{1,}\d",text) and re.search(r"\d\.\d+\.\d|\d\.{2,}\d",text):return fail("ambiguous dotted number")
    if re.search(r"\b\d{2}:\d{2}\s*(?:[AP]M|[AP]\.M\.)",text,re.I):return fail("ambiguous repeated time notation")
    tokens=[];issues=[]; previous_kind=None;previous_end=-1
    numeric={"iso","time","currency","ordinal","percent","number"}
    for m in RX.finditer(text):
        kind,s=m.lastgroup,m.group();lo,hi=m.span()
        if previous_kind in numeric and lo==previous_end and kind in numeric|{"word","compound","abbr","dotted"}:return fail("adjacent numeric/word tokens require explicit separators")
        previous_kind,previous_end=kind,hi
        if kind=="space":
            if "\n" in s or "\r" in s:tokens.append(Token("boundary",s,"",(),"ready",pause_ms=220,contour="line_break",start=lo,end=hi))
            continue
        if kind=="punct":
            pause,contour=PROSODY[s];tokens.append(Token("boundary",s,"",(),"ready",pause_ms=pause,contour=contour,start=lo,end=hi));continue
        try:
            for word in expand(kind,s):
                tok=pronunciation(word,s,lo,hi);tokens.append(tok)
                if tok.status!="ready":issues.append({"source":s,"reason":tok.reason,"start":lo,"end":hi})
        except (ValueError,KeyError) as exc:
            tokens.append(Token("unresolved",s,"",(),"unresolved",str(exc),start=lo,end=hi))
            issues.append({"source":s,"reason":str(exc),"start":lo,"end":hi})
        if len(tokens)>2048:return fail("expanded output exceeds 2048 tokens")
    if not any(t.kind in {"word","letter"} for t in tokens):issues.append("no recognizable speech tokens")
    return {"status":"ready" if not issues else "unresolved","tokens":[asdict(t) for t in tokens],"issues":issues}

def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("text",nargs="?");parser.add_argument("--stdin",action="store_true")
    a=parser.parse_args()
    if bool(a.text is not None)==a.stdin:parser.error("supply positional text or --stdin")
    result=normalize(sys.stdin.read(4097) if a.stdin else a.text)
    print(json.dumps(result,ensure_ascii=False,indent=2))
    return 0 if result["status"]=="ready" else 2
if __name__=="__main__":raise SystemExit(main())

