//%attributes = {"lang":"en"} comment added and reserved by 4D.
// 1-based index of $value inside a dropdown's values collection; 0 when absent.
#DECLARE($values : Collection; $value : Text) -> $index : Integer
$index := 0
If ($values # Null) && ($value # "")
	var $pos : Integer
	$pos := $values.indexOf($value)
	If ($pos >= 0)
		$index := $pos + 1
	End if
End if
