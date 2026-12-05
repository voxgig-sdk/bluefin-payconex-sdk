-- BluefinPayconex Haskell SDK: the client option spec. Generated; do not edit.
--
-- From the model's `main.kit.optspec`; makeOptions validates the options
-- against it.

module SdkSchema (optSpec) where

import VoxgigStruct (Value)
import SdkHelpers (CV (..), buildCV)

optSpec :: IO Value
optSpec = buildCV (CVMap [("allow", (CVMap [("method", (CVStr "GET,PUT,POST,PATCH,DELETE,OPTIONS")), ("op", (CVStr "create,update,patch,load,list,remove,command,direct,graphql"))])), ("apikey", (CVStr "")), ("auth", (CVMap [("basic", (CVBool False)), ("in", (CVStr "")), ("name", (CVStr "")), ("prefix", (CVStr "")), ("scheme", (CVStr ""))])), ("base", (CVStr "http://localhost:8000")), ("clean", (CVMap [("active", (CVBool True)), ("hint", (CVStr "0")), ("keys", (CVStr "key,secret,token,refresh,password,passwd,authorization,cookie,credential,signature")), ("mask", (CVStr "[redacted]")), ("min", (CVStr "4")), ("values", (CVStr ""))])), ("entity", (CVMap [("`$CHILD`", (CVMap [("`$OPEN`", (CVBool True)), ("active", (CVBool False)), ("alias", (CVMap []))]))])), ("extend", (CVStr "`$ANY`")), ("headers", (CVMap [("`$CHILD`", (CVStr "`$STRING`"))])), ("maxBuffer", (CVList [(CVStr "`$NOF`"), (CVMap [("min", (CVNum (1)))]), (CVStr "`$NUMBER`"), (CVStr "`$NIL`")])), ("params", (CVMap [("`$CHILD`", (CVList [(CVStr "`$NOF`"), (CVMap [("min", (CVNum (1)))]), (CVStr "`$STRING`"), (CVStr "`$NUMBER`")]))])), ("prefix", (CVStr "")), ("secret", (CVStr "")), ("server", (CVList [(CVStr "`$NOF`"), (CVMap [("min", (CVNum (1)))]), (CVStr "`$STRING`"), (CVMap [("`$CHILD`", (CVStr ""))]), (CVStr "`$NIL`")])), ("suffix", (CVStr "")), ("system", (CVMap [("fetch", (CVStr "`$ANY`")), ("nonce", (CVList [(CVStr "`$NOF`"), (CVMap [("min", (CVNum (1)))]), (CVStr "`$STRING`"), (CVStr "`$NIL`")])), ("now", (CVList [(CVStr "`$NOF`"), (CVMap [("min", (CVNum (1)))]), (CVStr "`$NUMBER`"), (CVStr "`$NIL`")]))])), ("test", (CVMap [("active", (CVBool False)), ("entity", (CVMap [("`$OPEN`", (CVBool True))]))])), ("tls", (CVMap [("ca", (CVStr "")), ("fingerprint", (CVStr ""))])), ("utility", (CVMap [])), ("feature", (CVMap [("`$CHILD`", (CVMap [("`$OPEN`", (CVBool True)), ("active", (CVBool False))]))]))])
