//%attributes = {"lang":"en"} comment added and reserved by 4D.
// Import Resources/seed.json (extracted from 相談記録管理.fmp12) once.
#DECLARE

If (ds.Users.all().length > 0)
	return  // already seeded
End if

var $file : 4D.File
$file := Folder(fk resources folder).file("seed.json")
If (Not($file.exists))
	ALERT("Resources/seed.json not found")
	return
End if

var $seed : Object
$seed := JSON Parse($file.getText(); Is object)

var $rows : Collection
var $row : Object
var $e : 4D.Entity

$rows := $seed.users
For each ($row; $rows)
	$e := ds.Users.new()
	$e.userCode := $row.userCode
	$e.userName := $row.userName
	$e.activeFlag := $row.activeFlag
	$e.role := $row.role
	$e.password := $row.password
	$e.note := $row.note
	$e.save()
End for each

$rows := $seed.codes
For each ($row; $rows)
	$e := ds.Codes.new()
	$e.category := $row.category
	$e.code := $row.code
	$e.content := $row.content
	$e.note := $row.note
	$e.save()
End for each

$rows := $seed.needs
For each ($row; $rows)
	$e := ds.Needs.new()
	$e.mainCode := $row.mainCode
	$e.mainLabel := $row.mainLabel
	$e.subCode := $row.subCode
	$e.subLabel := $row.subLabel
	$e.description := $row.description
	$e.save()
End for each

$rows := $seed.responses
For each ($row; $rows)
	$e := ds.Responses.new()
	$e.mainCode := $row.mainCode
	$e.mainLabel := $row.mainLabel
	$e.subCode := $row.subCode
	$e.subLabel := $row.subLabel
	$e.description := $row.description
	$e.save()
End for each

$rows := $seed.results
For each ($row; $rows)
	$e := ds.Results.new()
	$e.code := $row.code
	$e.label := $row.label
	$e.note := $row.note
	$e.save()
End for each

$rows := $seed.clients
For each ($row; $rows)
	$e := ds.Clients.new()
	$e.clientID := $row.clientID
	$e.fullName := $row.fullName
	$e.genderCode := $row.genderCode
	$e.gender := $row.gender
	$e.ageGroupCode := $row.ageGroupCode
	$e.ageGroup := $row.ageGroup
	$e.occupationCode := $row.occupationCode
	$e.occupation := $row.occupation
	$e.residenceCode := $row.residenceCode
	$e.residence := $row.residence
	$e.contact := $row.contact
	$e.maritalStatusCode := $row.maritalStatusCode
	$e.maritalStatus := $row.maritalStatus
	$e.familyStatusCode := $row.familyStatusCode
	$e.familyStatus := $row.familyStatus
	$e.fiscalYear := $row.fiscalYear
	$e.clientNo := $row.clientNo
	$e.status := $row.status
	$e.cautionNote := $row.cautionNote
	$e.attentionFlag := $row.attentionFlag
	$e.careNote := $row.careNote
	$e.progressMemo := $row.progressMemo
	$e.urgency := $row.urgency
	$e.lastConsultDate := SeedDate($row.lastConsultDate)
	$e.save()
End for each

$rows := $seed.consultations
For each ($row; $rows)
	$e := ds.Consultations.new()
	$e.clientID := $row.clientID
	$e.staffCode := $row.staffCode
	$e.staffName := $row.staffName
	$e.formCode := $row.formCode
	$e.form := $row.form
	$e.consultDate := SeedDate($row.consultDate)
	$e.timeFrom := SeedTime($row.timeFrom)
	$e.timeTo := SeedTime($row.timeTo)
	$e.visitCountCode := $row.visitCountCode
	$e.visitCount := $row.visitCount
	$e.routeCode := $row.routeCode
	$e.route := $row.route
	$e.content := $row.content
	$e.needsMainCode := $row.needsMainCode
	$e.needsMain := $row.needsMain
	$e.needsSubCode := $row.needsSubCode
	$e.needsSub := $row.needsSub
	$e.needsSubMainCode := $row.needsSubMainCode
	$e.needsSubMain := $row.needsSubMain
	$e.needsSubSubCode := $row.needsSubSubCode
	$e.needsSubSub := $row.needsSubSub
	$e.genderItem := $row.genderItem
	$e.responseMainCode := $row.responseMainCode
	$e.responseMain := $row.responseMain
	$e.responseSubCode := $row.responseSubCode
	$e.responseSub := $row.responseSub
	$e.responseSubMainCode := $row.responseSubMainCode
	$e.responseSubMain := $row.responseSubMain
	$e.responseSubSubCode := $row.responseSubSubCode
	$e.responseSubSub := $row.responseSubSub
	$e.resultCode := $row.resultCode
	$e.result := $row.result
	$e.otherDate := SeedDate($row.otherDate)
	$e.otherTime := SeedTime($row.otherTime)
	$e.notes := $row.notes
	$e.detailNo := $row.detailNo
	$e.save()
End for each

$rows := $seed.messages
For each ($row; $rows)
	$e := ds.Messages.new()
	$e.clientID := $row.clientID
	$e.entryDate := SeedDate($row.entryDate)
	$e.staffCode := $row.staffCode
	$e.staffName := $row.staffName
	$e.content := $row.content
	$e.acknowledged := $row.acknowledged
	$e.doneFlag := $row.doneFlag
	$e.doneDate := SeedDate($row.doneDate)
	$e.doneBy := $row.doneBy
	$e.save()
End for each
