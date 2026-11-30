//%attributes = {"lang":"en"} comment added and reserved by 4D.
#DECLARE
var $event : Object
$event := FORM Event
Case of
	: ($event.code = On Load)
		FillConsultDrops
		If (Form.mode = "edit")
			LoadConsultation
		Else
			NewConsultationDefaults
		End if
	: ($event.code = On Close Box)
		CANCEL DIALOG
End case
