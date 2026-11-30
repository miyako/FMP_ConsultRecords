//%attributes = {"lang":"en"} comment added and reserved by 4D.
#DECLARE
var $sel : 4D.EntitySelection
If (cs.Lookup.new().selectedLabel(Form.categoryDrop) = "")
	$sel := ds.Codes.all().orderBy("category, code")
Else
	$sel := ds.Codes.query("category = :1"; cs.Lookup.new().selectedLabel(Form.categoryDrop)).orderBy("code")
End if
Form.codes := $sel
