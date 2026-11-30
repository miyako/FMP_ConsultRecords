//%attributes = {"lang":"en"} comment added and reserved by 4D.
// Copy the entity selected in ConsultList into the Form object (edit mode).
#DECLARE
var $e : 4D.Entity
$e := ds.Consultations.get(Form.editID)
If ($e = Null)
	return
End if

Form.clientDrop.index := DropIndexFor(Form.clientIDs; $e.clientID)
Form.staffDrop.index := DropIndexFor(Form.staffCodes; $e.staffCode)
Form.consultDate := $e.consultDate
Form.timeFrom := $e.timeFrom
Form.timeTo := $e.timeTo
Form.formDrop.index := DropIndexFor(Form.formCodes; $e.formCode)
Form.visitDrop.index := DropIndexFor(Form.visitCodes; $e.visitCountCode)
Form.routeDrop.index := DropIndexFor(Form.routeCodes; $e.routeCode)
Form.content := $e.content

var $pair : Object
$pair := cs.Lookup.new().needPairFor($e.needsMainCode; $e.needsSubCode)
Form.needsMainDrop.index := DropIndexFor(Form.needsLabels; $pair.combined)
$pair := cs.Lookup.new().needPairFor($e.needsSubMainCode; $e.needsSubSubCode)
Form.needsSubDrop.index := DropIndexFor(Form.needsLabels; $pair.combined)
$pair := cs.Lookup.new().responsePairFor($e.responseMainCode; $e.responseSubCode)
Form.respMainDrop.index := DropIndexFor(Form.respLabels; $pair.combined)
$pair := cs.Lookup.new().responsePairFor($e.responseSubMainCode; $e.responseSubSubCode)
Form.respSubDrop.index := DropIndexFor(Form.respLabels; $pair.combined)

Form.resultDrop.index := DropIndexFor(Form.resultCodes; $e.resultCode)
Form.notes := $e.notes
