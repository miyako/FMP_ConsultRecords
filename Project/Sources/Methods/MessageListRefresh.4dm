//%attributes = {"lang":"en"} comment added and reserved by 4D.
#DECLARE
var $sel : 4D.EntitySelection
$sel := ds.Messages.all().orderBy("entryDate desc")
If (Form.searchText # "")
	// ordinal placeholders; contains-search via @ wildcards in the bound value
	$sel := $sel.query("content = :1 or clientID = :2 or staffName = :3"; "@"+Form.searchText+"@"; "@"+Form.searchText+"@"; "@"+Form.searchText+"@")
End if
Form.messages := $sel
