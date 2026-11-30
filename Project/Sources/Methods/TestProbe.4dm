//%attributes = {"lang":"en"} comment added and reserved by 4D.
#DECLARE
ON ERR CALL("dump_on_err"; ek local)
var $v : Variant
$v := cs.UserSession
LOG EVENT(Into system standard outputs; "P1 type=" + String(Value type($v)); Information message)
$v := cs.UserSession.new().new()
LOG EVENT(Into system standard outputs; "P2 new type=" + String(Value type($v)); Information message)
var $ok : Boolean
$ok := $v.login("0001"; "0001")
LOG EVENT(Into system standard outputs; "P3 login=" + String($ok) + " user=" + $v.userName; Information message)
LOG EVENT(Into system standard outputs; "PROBE DONE"; Information message)
