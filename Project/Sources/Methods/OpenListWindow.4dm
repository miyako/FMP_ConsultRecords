//%attributes = {"lang":"en"} comment added and reserved by 4D.
// Open a non-modal list window in its own worker, reusing an existing
// window with the same title.
#DECLARE($formName : Text; $title : Text)

// the menu bar is installed before login; gate list windows on a session
If (cs.UserSession.new().userCode = "")
	ALERT(Localized string("AlertLoginRequired"))
	return
End if

ARRAY LONGINT($wins; 0)
WINDOW LIST($wins)
var $i : Integer
var $l : Integer
var $t : Integer
var $r : Integer
var $b : Integer
For ($i; 1; Size of array($wins))
	If (Get window title($wins{$i}) = $title)
		GET WINDOW RECT($l; $t; $r; $b; $wins{$i})
		SET WINDOW RECT($l; $t; $r; $b; $wins{$i})
		return
	End if
End for

CALL WORKER("form:"+$formName; "RunForm"; $formName; New object; $title)
