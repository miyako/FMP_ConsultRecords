//%attributes = {"lang":"en"} comment added and reserved by 4D.
//%dump_on_err -- error handler for headless probes (no parameters)
var $first : Object
ON ERR CALL(""; ek local)
$first := Last errors[0]
LOG EVENT(Into system standard outputs; "failed in " + Error method + ":" + String(Error line) + " (" + String($first.errCode) + "): " + $first.message + " formula=" + String(Error formula); Information message)
