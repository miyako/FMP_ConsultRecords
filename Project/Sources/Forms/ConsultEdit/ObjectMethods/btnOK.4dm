//%attributes = {"lang":"en"} comment added and reserved by 4D.
#DECLARE
var $event : Object
$event := FORM Event
If ($event.code = On Clicked)
	If (ConsultationSave)
		If (Form.callerWindow # Null)
			CALL FORM(Form.callerWindow; Formula(ConsultListRefresh))
		End if
		CANCEL DIALOG
	End if
End if
