//%attributes = {"lang":"en"} comment added and reserved by 4D.
// "2024/03/01" (FileMaker export) -> date; empty -> !00/00/00!
#DECLARE($s : Text) -> $d : Date
$d := !00/00/00!
If (Length($s) > 0)
	$d := Date(Replace string($s; "/"; "-"))
End if
