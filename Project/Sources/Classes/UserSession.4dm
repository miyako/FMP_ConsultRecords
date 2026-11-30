//%attributes = {"lang":"en"} comment added and reserved by 4D.
// Port of the FileMaker ユーザーマスタ access and the g_ログインユーザー* globals.
property userCode : Text
property userName : Text
property role : Text

shared singleton Class constructor()
	This.userCode := ""
	This.userName := ""
	This.role := ""

// ログイン: userCode + password. Only active users (有効) may sign in.
Function login($userCode : Text; $password : Text) -> $ok : Boolean
	var $user : 4D.Entity
	$user := ds.Users.query("userCode = :1 and activeFlag = :2"; $userCode; "有効").first()
	$ok := False
	If ($user # Null)
		If ($user.password = $password)
			Use (This)
				This.userCode := $user.userCode
				This.userName := $user.userName
				This.role := $user.role
			End use
			$ok := True
		End if
	End if

Function logout()
	Use (This)
		This.userCode := ""
		This.userName := ""
		This.role := ""
	End use

Function isAdmin() -> $admin : Boolean
	$admin := (This.role = "管理者")
