//%attributes = {"lang":"en"} comment added and reserved by 4D.
// Write the ClientEdit Form object into ds.Clients. Returns success.
#DECLARE -> $ok : Boolean
$ok := False

If (Form.clientID = "")
	ALERT(Localized string("AlertSelectClient"))
	return
End if

var $e : 4D.Entity
If (Form.editID > 0)
	$e := ds.Clients.query("clientID = :1"; Form.clientID).first()
	// keep editing the same entity even if the ID was changed
	If ($e = Null) && (Form.origID # "")
		$e := ds.Clients.query("clientID = :1"; Form.origID).first()
	End if
Else
	$e := ds.Clients.new()
End if
If ($e = Null)
	$e := ds.Clients.new()
End if

$e.clientID := Form.clientID
$e.fullName := Form.fullName

If (Form.genderDrop.index >= 1)
	$e.genderCode := Form.genderCodes[Form.genderDrop.index]
	$e.gender := Form.genderDrop.values[Form.genderDrop.index]
End if
If (Form.ageDrop.index >= 1)
	$e.ageGroupCode := Form.ageCodes[Form.ageDrop.index]
	$e.ageGroup := Form.ageDrop.values[Form.ageDrop.index]
End if
If (Form.occupationDrop.index >= 1)
	$e.occupationCode := Form.occupationCodes[Form.occupationDrop.index]
	$e.occupation := Form.occupationDrop.values[Form.occupationDrop.index]
End if
If (Form.residenceDrop.index >= 1)
	$e.residenceCode := Form.residenceCodes[Form.residenceDrop.index]
	$e.residence := Form.residenceDrop.values[Form.residenceDrop.index]
End if
If (Form.maritalDrop.index >= 1)
	$e.maritalStatusCode := Form.maritalCodes[Form.maritalDrop.index]
	$e.maritalStatus := Form.maritalDrop.values[Form.maritalDrop.index]
End if
If (Form.familyDrop.index >= 1)
	$e.familyStatusCode := Form.familyCodes[Form.familyDrop.index]
	$e.familyStatus := Form.familyDrop.values[Form.familyDrop.index]
End if

$e.contact := Form.contact
$e.urgency := cs.Lookup.new().selectedLabel(Form.urgencyDrop)
$e.cautionNote := Form.cautionNote
$e.careNote := Form.careNote
$e.progressMemo := Form.progressMemo
$e.attentionFlag := Form.attentionFlag
$e.fiscalYear := Form.fiscalYear
$e.status := "確定"

$e.save()
Form.editID := $e.ID
$ok := True
