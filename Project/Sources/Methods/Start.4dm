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
$title := Localized string("Main_WindowTitle")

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

SET MENU BAR(1)

// Login gate: the login button ACCEPTs on success, CANCEL dismisses.
var $win : Integer
$win := Open form window("Login"; Plain form window; Horizontally centered; Vertically centered)
SET WINDOW TITLE(Localized string("Login_WindowTitle"); $win)

DIALOG("Login")

If (OK # 1)
	return  // cancelled; nothing more to do (Return to Design stays in the menu)
End if

// Logged in: the Main window hosts the rest of the session.
$win := Open form window("Main"; Plain form window; Horizontally centered; Vertically centered)
SET WINDOW TITLE($title; $win)
DIALOG("Main")
