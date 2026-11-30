//%attributes = {"lang":"en"} comment added and reserved by 4D.
#DECLARE
var $event : Object
$event := FORM Event
If ($event.code = On Clicked)
	CANCEL  // ends the non-modal dialog; 4D closes its window itself
End if
