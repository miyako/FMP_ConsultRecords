//%attributes = {"lang":"en"} comment added and reserved by 4D.
// 完了にする: stamp done date/user on the selected handover message.
#DECLARE($entity : 4D.Entity)
If ($entity = Null)
	ALERT(Localized string("AlertSelectRecord"))
	return
End if
$entity.doneFlag := True
$entity.doneDate := Current date
$entity.doneBy := cs.UserSession.new().userName
$entity.save()
