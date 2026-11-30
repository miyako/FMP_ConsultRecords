//%attributes = {"lang":"en"} comment added and reserved by 4D.
#DECLARE
var $event : Object
$event := FORM Event
Case of
	: ($event.code = On Load)
		Form.categoryDrop := New object("values"; New collection(Localized string("MasterList_All")).concat(cs.Lookup.new().categories()); "index"; 0)
		MasterListRefresh
		: ($event.code = On Data Change)
		MasterListRefresh
	: ($event.code = On Close Box)
		CANCEL DIALOG
End case
