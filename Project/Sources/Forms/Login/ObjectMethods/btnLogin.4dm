//%attributes = {"lang":"en"} comment added and reserved by 4D.
#DECLARE
var $event : Object
$event := FORM Event

If ($event.code = On Clicked)
	If (cs.UserSession.new().login(Form.userCode; Form.password))
		CANCEL DIALOG  // close the login window
		OpenMainWindow  // host Main non-modally in worker 1
	Else
		ALERT(Localized string("AlertLoginFailed"))
	End if
End if
