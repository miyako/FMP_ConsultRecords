//%attributes = {"lang":"en"} comment added and reserved by 4D.
// Host one non-modal form window in this worker (DIALOG with *).
// Spawned/reused via CALL WORKER; the worker stays alive after this method
// returns and keeps the window open until the form closes itself
// (CANCEL from a button or the On Close Box handler).
#DECLARE($formName : Text; $params : Object; $title : Text)

// each worker process needs its own menu bar: without it the Edit menu
// (copy/paste/undo) is unavailable in the windows it hosts
SET MENU BAR(1)

var $win : Integer
$win := Open form window($formName; Plain form window; Horizontally centered; Vertically centered)
If (Count parameters >= 3)
	SET WINDOW TITLE($title; $win)
End if
If (Count parameters >= 2)
	DIALOG($formName; $params; *)
Else
	DIALOG($formName; *)
End if
