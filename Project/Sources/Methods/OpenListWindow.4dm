//%attributes = {"lang":"en"} comment added and reserved by 4D.
// Open a non-modal list window, reusing an existing window with the same title.
#DECLARE($formName : Text; $title : Text)

ARRAY LONGINT($wins; 0)
WINDOW LIST($wins)
var $i : Integer
var $l : Integer
var $l : Integer
var $l : Integer
var $l : Integer
For ($i; 1; Size of array($wins))
	If (Get window title($wins{$i}) = $title)
		GET WINDOW RECT($l; $t; $r; $b; $wins{$i})
		SET WINDOW RECT($l; $t; $r; $b; $wins{$i})
		return
	End if
End for

var $win : Integer
$win := Open form window($formName; Plain form window; Horizontally centered; Vertically centered)
SET WINDOW TITLE($title; $win)
DIALOG($formName; *)
