//%attributes = {"lang":"en"} comment added and reserved by 4D.
// Headless smoke test (tool4d --startup-method TestSmoke --create-data).
// Gates on the "SMOKE PASS" marker written to standard output; never on exit code.
#DECLARE
ON ERR CALL("dump_on_err"; ek local)

var $report : Object
$report := New object()

// --- 1. seed -------------------------------------------------------------
SeedDatabase
$report.counts := New object()
$report.counts.users := ds.Users.all().length
$report.counts.clients := ds.Clients.all().length
$report.counts.consultations := ds.Consultations.all().length
$report.counts.messages := ds.Messages.all().length
$report.counts.codes := ds.Codes.all().length
$report.counts.needs := ds.Needs.all().length
$report.counts.responses := ds.Responses.all().length
$report.counts.results := ds.Results.all().length

var $expected : Object
$expected := New object("users"; 3; "clients"; 3; "consultations"; 6; "messages"; 2; "codes"; 92; "needs"; 77; "responses"; 43; "results"; 4)
$report.countsOK := (($report.counts.users = $expected.users) && ($report.counts.clients = $expected.clients) && ($report.counts.consultations = $expected.consultations) && ($report.counts.messages = $expected.messages) && ($report.counts.codes = $expected.codes) && ($report.counts.needs = $expected.needs) && ($report.counts.responses = $expected.responses) && ($report.counts.results = $expected.results))

// --- 2. date/time conversion spot check ----------------------------------
var $c : 4D.Entity
$c := ds.Consultations.query("clientID = :1"; "M230001").orderBy("consultDate").first()
$report.firstConsultDate := String($c.consultDate)
$report.firstConsultTime := String($c.timeFrom)
$report.datesOK := (($c.consultDate = !2024-03-01!) && ($c.timeFrom = ?10:00:00?))

// --- 3. singleton classes -------------------------------------------------
$report.login := cs.UserSession.new().login("0001"; "0001")
$report.isAdmin := cs.UserSession.new().isAdmin()
$report.badLogin := Not(cs.UserSession.new().login("0001"; "wrong"))
$report.sessionUser := cs.UserSession.new().userName

$report.genderLabels := cs.Lookup.new().labelsFor("性別").length
$report.needLabels := cs.Lookup.new().needLabels().length
$report.resultLabels := cs.Lookup.new().resultLabels().length
$report.categories := cs.Lookup.new().categories().length
$report.lookupOK := (($report.genderLabels = 4) && ($report.needLabels = 77) && ($report.resultLabels = 4) && ($report.categories = 12))

// --- 4. ORDA relations ----------------------------------------------------
$report.clientName := $c.client.fullName
$report.relationOK := ($report.clientName = "フルカワミチコ")

// --- 5. FORM LOAD smoke (Form context) ------------------------------------
$report.formLoad := False
FORM LOAD("ConsultPrint")
Form.prtClient := "test"
$report.formLoad := (Form.prtClient = "test")
FORM UNLOAD

// --- report ---------------------------------------------------------------
$report.pass := (($report.countsOK = True) && ($report.datesOK = True) && ($report.login = True) && ($report.isAdmin = True) && ($report.badLogin = True) && ($report.lookupOK = True) && ($report.relationOK = True) && ($report.formLoad = True))

var $file : 4D.File
$file := Folder(fk database folder).file("TestReport.json")
$file.setText(JSON Stringify($report; *))

If ($report.pass)
	LOG EVENT(Into system standard outputs; "SMOKE PASS " + JSON Stringify($report); Information message)
Else
	LOG EVENT(Into system standard outputs; "SMOKE FAIL " + JSON Stringify($report); Information message)
End if
