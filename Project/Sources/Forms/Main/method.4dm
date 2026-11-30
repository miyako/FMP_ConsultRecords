//%attributes = {"lang":"en"} comment added and reserved by 4D.
#DECLARE
var $event : Object
$event := FORM Event
Case of
	: ($event.code = On Load)
		Form.userInfo := Localized string("Main_User"; cs.UserSession.new().userName; cs.UserSession.new().role)
End case
