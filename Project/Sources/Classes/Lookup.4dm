//%attributes = {"lang":"en"} comment added and reserved by 4D.
// Port of the FileMaker 属性コード / 相談ニーズ / 対応 / 対応結果 lookups.
shared singleton Class constructor()

// Labels of one 属性コード category, ordered by code.
Function labelsFor($category : Text) -> $labels : Collection
	var $es : 4D.EntitySelection
	var $e : 4D.Entity
	$es := ds.Codes.query("category = :1"; $category).orderBy("code")
	$labels := New collection()
	For each ($e; $es)
		$labels.push($e.content)
	End for each

// Codes parallel to labelsFor() (same order).
Function codesFor($category : Text) -> $codes : Collection
	var $es : 4D.EntitySelection
	var $e : 4D.Entity
	$es := ds.Codes.query("category = :1"; $category).orderBy("code")
	$codes := New collection()
	For each ($e; $es)
		$codes.push($e.code)
	End for each

Function codeForLabel($category : Text; $label : Text) -> $code : Text
	var $e : 4D.Entity
	$e := ds.Codes.query("category = :1 and content = :2"; $category; $label).first()
	$code := ""
	If ($e # Null)
		$code := $e.code
	End if

Function labelForCode($category : Text; $code : Text) -> $label : Text
	var $e : 4D.Entity
	$e := ds.Codes.query("category = :1 and code = :2"; $category; $code).first()
	$label := ""
	If ($e # Null)
		$label := $e.content
	End if

// 相談ニーズ: combined "大分類 - 小分類" labels with the full pair parallel.
Function needLabels() -> $labels : Collection
	var $es : 4D.EntitySelection
	var $e : 4D.Entity
	$es := ds.Needs.all().orderBy("mainCode, subCode")
	$labels := New collection()
	For each ($e; $es)
		$labels.push($e.mainLabel + " - " + $e.subLabel)
	End for each

Function needCodes() -> $codes : Collection
	var $es : 4D.EntitySelection
	var $e : 4D.Entity
	$es := ds.Needs.all().orderBy("mainCode, subCode")
	$codes := New collection()
	For each ($e; $es)
		$codes.push(New object("mainCode"; $e.mainCode; "mainLabel"; $e.mainLabel; "subCode"; $e.subCode; "subLabel"; $e.subLabel))
	End for each

// Stored code pair -> display pair (labels + combined label).
Function needPairFor($mainCode : Text; $subCode : Text) -> $pair : Object
	$pair := New object("combined"; ""; "mainLabel"; ""; "subLabel"; "")
	var $e : 4D.Entity
	If ($subCode # "")
		$e := ds.Needs.query("mainCode = :1 and subCode = :2"; $mainCode; $subCode).first()
		If ($e # Null)
			$pair.combined := $e.mainLabel + " - " + $e.subLabel
			$pair.mainLabel := $e.mainLabel
			$pair.subLabel := $e.subLabel
		End if
	Else
		If ($mainCode # "")
			$e := ds.Needs.query("mainCode = :1"; $mainCode).first()
			If ($e # Null)
				$pair.combined := $e.mainLabel
				$pair.mainLabel := $e.mainLabel
			End if
		End if
	End if

// 対応: same shape as 相談ニーズ.
Function responseLabels() -> $labels : Collection
	var $es : 4D.EntitySelection
	var $e : 4D.Entity
	$es := ds.Responses.all().orderBy("mainCode, subCode")
	$labels := New collection()
	For each ($e; $es)
		$labels.push($e.mainLabel + " - " + $e.subLabel)
	End for each

Function responseCodes() -> $codes : Collection
	var $es : 4D.EntitySelection
	var $e : 4D.Entity
	$es := ds.Responses.all().orderBy("mainCode, subCode")
	$codes := New collection()
	For each ($e; $es)
		$codes.push(New object("mainCode"; $e.mainCode; "mainLabel"; $e.mainLabel; "subCode"; $e.subCode; "subLabel"; $e.subLabel))
	End for each

Function responsePairFor($mainCode : Text; $subCode : Text) -> $pair : Object
	$pair := New object("combined"; ""; "mainLabel"; ""; "subLabel"; "")
	var $e : 4D.Entity
	If ($subCode # "")
		$e := ds.Responses.query("mainCode = :1 and subCode = :2"; $mainCode; $subCode).first()
		If ($e # Null)
			$pair.combined := $e.mainLabel + " - " + $e.subLabel
			$pair.mainLabel := $e.mainLabel
			$pair.subLabel := $e.subLabel
		End if
	Else
		If ($mainCode # "")
			$e := ds.Responses.query("mainCode = :1"; $mainCode).first()
			If ($e # Null)
				$pair.combined := $e.mainLabel
				$pair.mainLabel := $e.mainLabel
			End if
		End if
	End if

// 相談者 dropdown: "M230001 フルカワミチコ" labels, IDs parallel.
Function clientLabels() -> $labels : Collection
	var $es : 4D.EntitySelection
	var $e : 4D.Entity
	$es := ds.Clients.all().orderBy("clientID")
	$labels := New collection()
	For each ($e; $es)
		$labels.push($e.clientID + " " + $e.fullName)
	End for each

Function clientIDs() -> $ids : Collection
	var $es : 4D.EntitySelection
	var $e : 4D.Entity
	$es := ds.Clients.all().orderBy("clientID")
	$ids := New collection()
	For each ($e; $es)
		$ids.push($e.clientID)
	End for each

// 担当者 dropdown: "0001 担当　花子" labels, codes parallel.
Function staffLabels() -> $labels : Collection
	var $es : 4D.EntitySelection
	var $e : 4D.Entity
	$es := ds.Users.query("activeFlag = :1"; "有効").orderBy("userCode")
	$labels := New collection()
	For each ($e; $es)
		$labels.push($e.userCode + " " + $e.userName)
	End for each

Function staffCodes() -> $codes : Collection
	var $es : 4D.EntitySelection
	var $e : 4D.Entity
	$es := ds.Users.query("activeFlag = :1"; "有効").orderBy("userCode")
	$codes := New collection()
	For each ($e; $es)
		$codes.push($e.userCode)
	End for each

// 対応結果 labels/codes.
Function resultLabels() -> $labels : Collection
	var $es : 4D.EntitySelection
	var $e : 4D.Entity
	$es := ds.Results.all().orderBy("code")
	$labels := New collection()
	For each ($e; $es)
		$labels.push($e.label)
	End for each

Function resultCodes() -> $codes : Collection
	var $es : 4D.EntitySelection
	var $e : 4D.Entity
	$es := ds.Results.all().orderBy("code")
	$codes := New collection()
	For each ($e; $es)
		$codes.push($e.code)
	End for each

// Distinct 属性コード categories for the master list filter.
Function categories() -> $cats : Collection
	$cats := ds.Codes.all().distinct("category").orderBy()

// Selected label of an object-based dropdown; "" when nothing is selected.
Function selectedLabel($drop : Object) -> $label : Text
	$label := ""
	If ($drop # Null)
		If (Value type($drop.index) = Is longint)
			If ($drop.index >= 1)
				$label := $drop.values[$drop.index]
			End if
		End if
	End if
