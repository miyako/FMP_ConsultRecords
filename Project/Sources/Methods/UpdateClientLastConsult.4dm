//%attributes = {"lang":"en"} comment added and reserved by 4D.
// Keep Clients.lastConsultDate in sync (FileMaker used the c_最終相談日 calc).
#DECLARE($clientID : Text)
var $client : 4D.Entity
$client := ds.Clients.query("clientID = :1"; $clientID).first()
If ($client # Null)
	$client.lastConsultDate := ds.Consultations.query("clientID = :1"; $clientID).max("consultDate")
	$client.save()
End if
