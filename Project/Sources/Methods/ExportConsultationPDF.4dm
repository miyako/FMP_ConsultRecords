//%attributes = {"lang":"en"} comment added and reserved by 4D.
// Print one consultation record to PDF under the database folder.
#DECLARE($entity : 4D.Entity)
If ($entity = Null)
	ALERT(Localized string("AlertSelectRecord"))
	return
End if

var $file : 4D.File
$file := Folder(fk database folder).file("Consultation_" + String($entity.ID) + ".pdf")
$file.parent.create()
If ($file.exists)
	$file.delete()  // so the poll below cannot mistake a stale export for success
End if

// Destination must be set before the print job opens (error 1009 otherwise).
SET PRINT OPTION(Destination option; 3; $file.platformPath)

OPEN PRINTING JOB
FORM LOAD("ConsultPrint")
Form.prtClient := $entity.clientID + " " + $entity.client.fullName
Form.prtDate := String($entity.consultDate)
Form.prtStaff := $entity.staffName
Form.prtForm := $entity.form
Form.prtNeeds := $entity.needsMain + " - " + $entity.needsSub
Form.prtResponse := $entity.responseMain + " - " + $entity.responseSub
Form.prtResult := $entity.result
Form.prtContent := $entity.content
Form.prtNotes := $entity.notes

var $height : Integer
$height := Print form("ConsultPrint"; Form detail)
FORM UNLOAD
CLOSE PRINTING JOB

// With an explicit print job the PDF is complete when CLOSE PRINTING JOB
// returns (measured on 21.2 LTS); keep a short poll as a safety net.
var $i : Integer
For ($i; 1; 30)
	If ($file.exists) && ($file.size > 1000)
		// hand the generated PDF to the system viewer instead of an alert
		OPEN URL($file.platformPath)
		return
	End if
	DELAY PROCESS(Current process; 10)
End for

ALERT(Localized string("AlertPDFFailed"))
