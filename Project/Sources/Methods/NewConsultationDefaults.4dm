//%attributes = {"lang":"en"} comment added and reserved by 4D.
#DECLARE
Form.consultDate := Current date
Form.timeFrom := ?10:00:00?
Form.timeTo := ?11:00:00?
// default staff: the signed-in user
Form.staffDrop.index := DropIndexFor(Form.staffCodes; cs.UserSession.new().userCode)
