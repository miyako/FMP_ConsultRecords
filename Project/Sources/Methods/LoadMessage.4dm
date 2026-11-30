//%attributes = {"lang":"en"} comment added and reserved by 4D.
// Copy the entity selected in MessageList into the Form object (edit mode).
#DECLARE
var $e : 4D.Entity
$e := ds.Messages.get(Form.editID)
If ($e = Null)
	return
End if
Form.clientDrop.index := DropIndexFor(Form.clientIDs; $e.clientID)
Form.content := $e.content
