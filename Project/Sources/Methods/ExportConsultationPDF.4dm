//%attributes = {"lang":"en"} comment added and reserved by 4D.
// Print one consultation record to PDF under the database folder.
// Print layer requires full 4D (tool4d cannot drive printing).
#DECLARE($entity : 4D.Entity)
If ($entity = Null)
	ALERT(Localized string("AlertSelectRecord"))
	return
End if

var $file : 4D.File
$file := Folder(fk database folder).file("Consultation_" + String($entity.ID) + ".pdf")
$file.parent.create()

// Destination must be set before the print job opens (error 1009 otherwise).
SET PRINT OPTION(Destination option; 3; $file.platformPath)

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

// Print jobs are non-blocking since 20 R4: poll for the file.
var $i : Integer
For ($i; 1; 50)
	If ($file.exists) && ($file.size > 1000)
		ALERT(Replace string(Localized string("AlertPDFDone"); "{1}"; $file.platformPath))
		return
	End if
	DELAY PROCESS(Current process; 10)
End for

ALERT(Localized string("AlertPDFFailed"))
