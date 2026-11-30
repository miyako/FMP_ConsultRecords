//%attributes = {"lang":"en"} comment added and reserved by 4D.
// "10:00:00" -> time; empty -> ?00:00:00?
#DECLARE($s : Text) -> $t : Time
$t := ?00:00:00?
If (Length($s) > 0)
	$t := Time($s)
End if
