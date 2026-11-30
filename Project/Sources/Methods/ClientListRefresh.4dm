//%attributes = {"lang":"en"} comment added and reserved by 4D.
#DECLARE
var $sel : 4D.EntitySelection
If (Form.searchText = "")
	$sel := ds.Clients.all().orderBy("clientID")
Else
	// ordinal placeholders; contains-search via @ wildcards in the bound value
	$sel := ds.Clients.query("fullName = :1 or clientID = :2 or contact = :3 or careNote = :4"; "@"+Form.searchText+"@"; "@"+Form.searchText+"@"; "@"+Form.searchText+"@"; "@"+Form.searchText+"@")
End if
Form.clients := $sel
