//%attributes = {"lang":"en"} comment added and reserved by 4D.
#DECLARE
var $event : Object
$event := FORM Event

If ($event.code = On Clicked)
	If (cs.UserSession.new().login(Form.userCode; Form.password))
		ACCEPT()
	Else
		ALERT(Localized string("AlertLoginFailed"))
	End if
End if
