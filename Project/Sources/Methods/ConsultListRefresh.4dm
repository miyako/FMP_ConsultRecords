//%attributes = {"lang":"en"} comment added and reserved by 4D.
#DECLARE
var $sel : 4D.EntitySelection
If (Form.searchText = "")
	$sel := ds.Consultations.all().orderBy("consultDate desc")
Else
	// ordinal placeholders; contains-search via @ wildcards in the bound value
	$sel := ds.Consultations.query("content = :1 or notes = :2 or clientID = :3 or client.fullName = :4"; "@"+Form.searchText+"@"; "@"+Form.searchText+"@"; "@"+Form.searchText+"@"; "@"+Form.searchText+"@")
End if
Form.consultations := $sel
