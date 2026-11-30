//%attributes = {"lang":"en"} comment added and reserved by 4D.
#DECLARE
var $event : Object
$event := FORM Event
If ($event.code = On Clicked)
	If (Form.currentConsult = Null)
		ALERT(Localized string("AlertSelectRecord"))
		return
	End if
	var $params : Object
	$params := New object("mode"; "edit"; "id"; Form.currentConsult.ID)
	DIALOG("ConsultEdit"; $params)
	ConsultListRefresh
End if
