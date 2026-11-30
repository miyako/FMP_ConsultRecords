//%attributes = {"lang":"en"} comment added and reserved by 4D.
#DECLARE
var $event : Object
$event := FORM Event
If ($event.code = On Clicked)
	var $params : Object
	$params := New object("mode"; "new"; "callerWindow"; Current form window)
	CALL WORKER("form:ClientEdit"; "RunForm"; "ClientEdit"; $params; Localized string("ClientEdit_WindowTitle"))
End if
