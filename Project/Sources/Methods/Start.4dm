//%attributes = {"lang":"en"} comment added and reserved by 4D.
// Application entry point (4dstartup pattern).
#DECLARE($params : Object)

If (Count parameters = 0)
	CALL WORKER(1; Current method name; {})
	return
End if

// Idempotent sample data import (FileMaker records).
SeedDatabase

var $title : Text
$title := Localized string("Login_WindowTitle")

ARRAY LONGINT($wins; 0)
WINDOW LIST($wins)
var $i : Integer
For ($i; 1; Size of array($wins))
	If (Get window title($wins{$i}) = $title)
		GET WINDOW RECT($l; $t; $r; $b; $wins{$i})
		SET WINDOW RECT($l; $t; $r; $b; $wins{$i})
		return
	End if
End for

SET MENU BAR(1)

var $win : Integer
$win := Open form window("Login"; Plain form window; Horizontally centered; Vertically centered)
SET WINDOW TITLE($title; $win)

DIALOG("Login")  // blocking; the login button ACCEPTs on success

If (OK = 1)  // accepted by the login button
	return
End if
INVOKE ACTION(ak return to design mode)
