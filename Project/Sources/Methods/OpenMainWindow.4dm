//%attributes = {"lang":"en"} comment added and reserved by 4D.
// Open (or bring to the front) the Main window; host it non-modally here.
#DECLARE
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

var $win : Integer
$win := Open form window("Main"; Plain form window; Horizontally centered; Vertically centered)
SET WINDOW TITLE($title; $win)
DIALOG("Main"; *)
