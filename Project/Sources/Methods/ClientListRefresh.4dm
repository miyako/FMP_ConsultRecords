//%attributes = {"lang":"en"} comment added and reserved by 4D.
#DECLARE
var $sel : 4D.EntitySelection
If (Form.searchText = "")
	$sel := ds.Clients.all().orderBy("clientID")
Else
	$sel := ds.Clients.query("fullName :@ or clientID :@ or contact :@ or careNote :@"; Form.searchText; Form.searchText; Form.searchText; Form.searchText)
End if
Form.clients := $sel
