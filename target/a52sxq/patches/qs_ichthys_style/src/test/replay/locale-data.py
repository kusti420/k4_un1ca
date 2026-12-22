from icu_patterns import *
from pathlib import Path
from datetime import datetime,timezone
import base64
import re
I=ctypes.c_int32; V=ctypes.c_void_p
open_date=getattr(icu,'udat_open_'+version)
open_date.argtypes=[I,I,ctypes.c_char_p,V,I,V,I,ctypes.POINTER(I)]
open_date.restype=V
fmt=getattr(icu,'udat_format_'+version)
class Pos(ctypes.Structure):_fields_=[('field',I),('begin',I),('end',I)]
fmt.argtypes=[V,ctypes.c_double,V,I,ctypes.POINTER(Pos),ctypes.POINTER(I)]
close=getattr(icu,'udat_close_'+version);close.argtypes=[V]
def suffixes(loc,p):
 error=I(0);ref=p.encode('utf-16-le'); f=open_date(-2,-2,loc.encode(),b'U\0T\0C\0',3,ref,len(ref)//2,ctypes.byref(error))
 assert error.value<=0
 out=[]
 for s in range(60):
  buf=ctypes.create_string_buffer(256);pos=Pos(6,0,0)
  n=fmt(f,s*1000,buf,128,ctypes.byref(pos),ctypes.byref(error))
  assert n<128 and error.value<=0 and pos.end>0
  out.append(buf.raw[pos.end*2:n*2].decode('utf-16-le'))
 close(f);return out
# Use Android-compatible BCP47 locale tags, including explicit number systems.
sample=['en-GB','en-US','et-EE','fi-FI','da-DK','ar-EG','fa-IR','fr-CA','ko-KR','ja-JP','zh-TW','he-IL','bn-BD','my-MM','hi-IN','pl-PL','uk-UA','lv-LV','tr-TR','bg-BG','de-DE','is-IS','nn-NO','th-TH','en-US-u-nu-arab','fa-IR-u-nu-latn','en-US-u-nu-deva','ar-EG-u-nu-latn']
def enc(s):return base64.b64encode(s.encode()).decode()
with open('patterns.tsv','w') as f:
 for tag in dict.fromkeys(sample+[l.replace('_','-') for l in locales]):
  p=pattern(tag,'ms')
  cols=[tag,str(int(tag in sample))]+[enc(pattern(tag,k)) for k in ['Hm','hm','Hms','hms','ms']]+[enc(x) for x in suffixes(tag,p)]
  def strip_ampm(pattern):
   parts=re.split("('(?:''|[^'])*')",pattern)
   for i in range(0,len(parts),2):parts[i]=re.sub(r'\s*a\s*','',parts[i])
   return ''.join(parts).strip()
  for k in ['Hms','hms']: cols.extend(enc(x) for x in suffixes(tag,strip_ampm(pattern(tag,k))))
  print(*cols,sep='\t',file=f)
