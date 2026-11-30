//%attributes = {"lang":"en"} comment added and reserved by 4D.
#DECLARE
var $event : Object
$event := FORM Event
Case of
	: ($event.code = On Load)
		FillMessageDrops
		If (Form.mode = "edit")
			LoadMessage
		Else
			NewMessageDefaults
		End if
	: ($event.code = On Close Box)
		CANCEL DIALOG
End case
