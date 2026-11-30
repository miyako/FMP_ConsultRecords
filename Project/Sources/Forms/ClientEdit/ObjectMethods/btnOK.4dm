//%attributes = {"lang":"en"} comment added and reserved by 4D.
#DECLARE
var $event : Object
$event := FORM Event
If ($event.code = On Clicked)
	If (ClientSave)
		If (Form.callerWindow # Null)
			CALL FORM(Form.callerWindow; Formula(ClientListRefresh))
		End if
		CANCEL
	End if
End if
