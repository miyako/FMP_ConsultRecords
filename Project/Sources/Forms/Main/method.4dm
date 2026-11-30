//%attributes = {"lang":"en"} comment added and reserved by 4D.
#DECLARE
var $event : Object
$event := FORM Event
Case of
	: ($event.code = On Load)
		// 21.2 LTS: Localized string takes no substitution parameters -- fill {1}/{2} manually
		var $sess : Object
		$sess := cs.UserSession.new()
		Form.userInfo := Replace string(Replace string(Localized string("Main_User"); "{1}"; $sess.userName); "{2}"; $sess.role)
	: ($event.code = On Close Box)
		CANCEL DIALOG
End case
