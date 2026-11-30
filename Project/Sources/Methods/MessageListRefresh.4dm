//%attributes = {"lang":"en"} comment added and reserved by 4D.
#DECLARE
var $sel : 4D.EntitySelection
$sel := ds.Messages.all().orderBy("entryDate desc")
If (Form.searchText # "")
	$sel := $sel.query("content :@ or clientID :@ or staffName :@"; Form.searchText; Form.searchText; Form.searchText)
End if
Form.messages := $sel
