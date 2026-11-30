//%attributes = {"lang":"en"} comment added and reserved by 4D.
// Write the MessageEdit Form object into ds.Messages. Returns success.
#DECLARE -> $ok : Boolean
$ok := False

If (Form.clientDrop.index < 1)
	ALERT(Localized string("AlertSelectClient"))
	return
End if

var $e : 4D.Entity
If (Form.editID > 0)
	$e := ds.Messages.get(Form.editID)
Else
	$e := ds.Messages.new()
End if

$e.clientID := Form.clientIDs[Form.clientDrop.index]
$e.content := Form.content
If ($e.entryDate = !00/00/00!)
	$e.entryDate := Current date
End if
If ($e.staffCode = "")
	$e.staffCode := cs.UserSession.new().userCode
	$e.staffName := cs.UserSession.new().userName
End if

$e.save()
Form.editID := $e.ID
$ok := True
