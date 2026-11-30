//%attributes = {"lang":"en"} comment added and reserved by 4D.
// Values are assigned by ExportConsultationPDF after FORM LOAD.
#DECLARE
var $event : Object
$event := FORM Event
Case of
	: ($event.code = On Load)
		// no-op: all Form.prt* values are pre-assigned
End case
