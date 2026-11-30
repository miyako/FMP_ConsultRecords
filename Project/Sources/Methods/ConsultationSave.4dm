//%attributes = {"lang":"en"} comment added and reserved by 4D.
// Write the ConsultEdit Form object into ds.Consultations. Returns success.
#DECLARE -> $ok : Boolean
$ok := False

If (Form.clientDrop.index < 1)
	ALERT(Localized string("AlertSelectClient"))
	return
End if

var $e : 4D.Entity
If (Form.editID > 0)
	$e := ds.Consultations.get(Form.editID)
Else
	$e := ds.Consultations.new()
End if

$e.clientID := Form.clientIDs[Form.clientDrop.index]

If (Form.staffDrop.index >= 1)
	var $label : Text
	$label := Form.staffDrop.values[Form.staffDrop.index]
	$e.staffCode := Form.staffCodes[Form.staffDrop.index]
	$e.staffName := Substring($label; Position(" "; $label) + 1)
End if

$e.consultDate := Form.consultDate
$e.timeFrom := Form.timeFrom
$e.timeTo := Form.timeTo

If (Form.formDrop.index >= 1)
	$e.formCode := Form.formCodes[Form.formDrop.index]
	$e.form := Form.formDrop.values[Form.formDrop.index]
End if
If (Form.visitDrop.index >= 1)
	$e.visitCountCode := Form.visitCodes[Form.visitDrop.index]
	$e.visitCount := Form.visitDrop.values[Form.visitDrop.index]
End if
If (Form.routeDrop.index >= 1)
	$e.routeCode := Form.routeCodes[Form.routeDrop.index]
	$e.route := Form.routeDrop.values[Form.routeDrop.index]
End if

$e.content := Form.content

var $pair : Object
If (Form.needsMainDrop.index >= 1)
	$pair := Form.needsCodes[Form.needsMainDrop.index]
	$e.needsMainCode := $pair.mainCode
	$e.needsMain := $pair.mainLabel
	$e.needsSubCode := $pair.subCode
	$e.needsSub := $pair.subLabel
End if
If (Form.needsSubDrop.index >= 1)
	$pair := Form.needsCodes[Form.needsSubDrop.index]
	$e.needsSubMainCode := $pair.mainCode
	$e.needsSubMain := $pair.mainLabel
	$e.needsSubSubCode := $pair.subCode
	$e.needsSubSub := $pair.subLabel
End if

If (Form.respMainDrop.index >= 1)
	$pair := Form.respCodes[Form.respMainDrop.index]
	$e.responseMainCode := $pair.mainCode
	$e.responseMain := $pair.mainLabel
	$e.responseSubCode := $pair.subCode
	$e.responseSub := $pair.subLabel
End if
If (Form.respSubDrop.index >= 1)
	$pair := Form.respCodes[Form.respSubDrop.index]
	$e.responseSubMainCode := $pair.mainCode
	$e.responseSubMain := $pair.mainLabel
	$e.responseSubSubCode := $pair.subCode
	$e.responseSubSub := $pair.subLabel
End if

If (Form.resultDrop.index >= 1)
	$e.resultCode := Form.resultCodes[Form.resultDrop.index]
	$e.result := Form.resultDrop.values[Form.resultDrop.index]
End if

$e.notes := Form.notes

$e.save()
Form.editID := $e.ID
UpdateClientLastConsult($e.clientID)
$ok := True
