#!/usr/bin/env python3
import time,hmac,hashlib,base64,json,argparse
p=argparse.ArgumentParser()
p.add_argument('--user',required=True)
p.add_argument('--secret',required=True)
p.add_argument('--ttl',type=int,default=3600)
args=p.parse_args()
exp=int(time.time())+args.ttl
uname=f"{exp}:{args.user}"
mac=hmac.new(args.secret.encode(),uname.encode(),hashlib.sha1).digest()
pwd=base64.b64encode(mac).decode()
print(json.dumps({'username':uname,'password':pwd,'expiry':exp}))
