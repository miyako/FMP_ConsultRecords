//%attributes = {"lang":"en"} comment added and reserved by 4D.
#DECLARE
var $event : Object
$event := FORM Event
Case of
	: ($event.code = On Load)
		Form.userCode := "0001"
		Form.password := ""
	: ($event.code = On Close Box)
		CANCEL DIALOG
End case
