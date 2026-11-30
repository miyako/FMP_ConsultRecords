//%attributes = {"lang":"en"} comment added and reserved by 4D.
#DECLARE
var $event : Object
$event := FORM Event
If ($event.code = On Clicked)
	var $params : Object
	$params := New object("mode"; "new")
	DIALOG("ConsultEdit"; $params)  // blocking: returns when the detail form closes
	ConsultListRefresh
End if
