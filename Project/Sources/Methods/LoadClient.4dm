//%attributes = {"lang":"en"} comment added and reserved by 4D.
// Copy the entity selected in ClientList into the Form object (edit mode).
#DECLARE
var $e : 4D.Entity
$e := ds.Clients.get(Form.editID)
If ($e = Null)
	return
End if

Form.clientID := $e.clientID
Form.origID := $e.clientID
Form.fiscalYear := $e.fiscalYear
Form.fullName := $e.fullName
Form.genderDrop.index := DropIndexFor(Form.genderCodes; $e.genderCode)
Form.ageDrop.index := DropIndexFor(Form.ageCodes; $e.ageGroupCode)
Form.occupationDrop.index := DropIndexFor(Form.occupationCodes; $e.occupationCode)
Form.residenceDrop.index := DropIndexFor(Form.residenceCodes; $e.residenceCode)
Form.maritalDrop.index := DropIndexFor(Form.maritalCodes; $e.maritalStatusCode)
Form.familyDrop.index := DropIndexFor(Form.familyCodes; $e.familyStatusCode)
Form.contact := $e.contact
Form.urgencyDrop.index := DropIndexFor(Form.urgencyLabels; $e.urgency)
Form.cautionNote := $e.cautionNote
Form.careNote := $e.careNote
Form.progressMemo := $e.progressMemo
Form.attentionFlag := $e.attentionFlag
