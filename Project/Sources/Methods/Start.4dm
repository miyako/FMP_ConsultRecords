//%attributes = {"lang":"en"} comment added and reserved by 4D.
// Application entry point (4dstartup pattern).
#DECLARE($params : Object)

If (Count parameters = 0)
	CALL WORKER(1; Current method name; {})
	return
End if

// Idempotent sample data import (FileMaker records).
SeedDatabase

SET MENU BAR(1)

// Login gate, hosted non-modally in worker 1; btnLogin opens Main on success.
var $win : Integer
$win := Open form window("Login"; Plain form window; Horizontally centered; Vertically centered)
SET WINDOW TITLE(Localized string("Login_WindowTitle"); $win)
DIALOG("Login"; *)
