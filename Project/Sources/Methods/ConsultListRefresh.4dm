//%attributes = {"lang":"en"} comment added and reserved by 4D.
#DECLARE
var $sel : 4D.EntitySelection
If (Form.searchText = "")
	$sel := ds.Consultations.all().orderBy("consultDate desc")
Else
	$sel := ds.Consultations.query("content :@ or notes :@ or clientID :@ or client.fullName :@"; Form.searchText; Form.searchText; Form.searchText; Form.searchText)
End if
Form.consultations := $sel
