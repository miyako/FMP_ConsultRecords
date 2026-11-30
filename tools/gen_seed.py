#!/usr/bin/env python3
"""Build Resources/seed.json from the fmptools SQLite dump of 相談記録管理.fmp12.

Text is preserved verbatim from the dump (4dfmp12 verification workflow).
"""
import json, sqlite3, sys

db = sqlite3.connect("/tmp/fmp.sqlite")
db.row_factory = sqlite3.Row

def rows(sql):
    return [dict(r) for r in db.execute(sql).fetchall()]

def txt(v):
    return v if v is not None else ""

seed = {}

# ---- Users (ユーザーマスタ)
seed["users"] = [
    {
        "userCode": txt(r["ユーザーCo"]),
        "userName": txt(r["ユーザー名"]),
        "activeFlag": txt(r["有効フラグ"]),
        "role": txt(r["権限"]),
        "password": txt(r["パスワード"]),
        "note": txt(r["備考"]),
    } for r in rows("SELECT * FROM ユーザーマスタ")
]

# ---- Codes (属性コード)
seed["codes"] = [
    {
        "category": txt(r["項目"]),
        "code": txt(r["Co"]),
        "content": txt(r["内容"]),
        "note": txt(r["備考"]),
    } for r in rows("SELECT * FROM 属性コード")
]

# ---- Needs (相談ニーズ)
seed["needs"] = [
    {
        "mainCode": txt(r["大分類Co"]),
        "mainLabel": txt(r["大分類"]),
        "subCode": txt(r["小分類Co"]),
        "subLabel": txt(r["小分類"]),
        "description": txt(r["説明"]),
    } for r in rows("SELECT * FROM 相談ニーズ")
]

# ---- Responses (対応)
seed["responses"] = [
    {
        "mainCode": txt(r["大分類Co"]),
        "mainLabel": txt(r["大分類"]),
        "subCode": txt(r["小分類Co"]),
        "subLabel": txt(r["小分類"]),
        "description": txt(r["説明"]),
    } for r in rows("SELECT * FROM 対応")
]

# ---- Results (対応結果)
seed["results"] = [
    {
        "code": txt(r["Co"]),
        "label": txt(r["内容"]),
        "note": txt(r["備考"]),
    } for r in rows("SELECT * FROM 対応結果")
]

# ---- Clients (相談者属性マスタ)
seed["clients"] = [
    {
        "clientID": txt(r["相談者ID"]),
        "fullName": txt(r["氏名"]),
        "genderCode": txt(r["性別Co"]),
        "gender": txt(r["性別"]),
        "ageGroupCode": txt(r["年代Co"]),
        "ageGroup": txt(r["年代"]),
        "occupationCode": txt(r["職業Co"]),
        "occupation": txt(r["職業"]),
        "residenceCode": txt(r["居住地Co"]),
        "residence": txt(r["居住地"]),
        "contact": txt(r["連絡先"]),
        "maritalStatusCode": txt(r["婚姻状況Co"]),
        "maritalStatus": txt(r["婚姻状況"]),
        "familyStatusCode": txt(r["家族状況Co"]),
        "familyStatus": txt(r["家族状況"]),
        "fiscalYear": int(txt(r["年度"]) or 0),
        "clientNo": int(txt(r["No"]) or 0),
        "status": txt(r["ステータス"]),
        "cautionNote": txt(r["注意人物"]),
        "attentionFlag": txt(r["要注意"]) != "",
        "careNote": txt(r["対応上の配慮"]),
        "progressMemo": txt(r["進捗メモ"]),
        "urgency": txt(r["緊急度"]),
        "lastConsultDate": txt(r["c_最終相談日"]),
    } for r in rows("SELECT * FROM 相談者属性マスタ")
]

# ---- Consultations (相談内容)
seed["consultations"] = [
    {
        "clientID": txt(r["相談者ID"]),
        "staffCode": txt(r["担当者Co"]),
        "staffName": txt(r["担当者名"]),
        "formCode": txt(r["形態Co"]),
        "form": txt(r["形態"]),
        "consultDate": txt(r["相談日"]),
        "timeFrom": txt(r["相談時間From"]),
        "timeTo": txt(r["相談時間To"]),
        "visitCountCode": txt(r["相談回数Co"]),
        "visitCount": txt(r["相談回数"]),
        "routeCode": txt(r["相談経路Co"]),
        "route": txt(r["相談経路"]),
        "content": txt(r["相談内容"]),
        "needsMainCode": txt(r["相談ニーズ大分類Co_Main"]),
        "needsMain": txt(r["相談ニーズ大分類_Main"]),
        "needsSubCode": txt(r["相談ニーズ小分類Co_Main"]),
        "needsSub": txt(r["相談ニーズ小分類_Main"]),
        "needsSubMainCode": txt(r["相談ニーズ大分類Co_Sub"]),
        "needsSubMain": txt(r["相談ニーズ大分類_Sub"]),
        "needsSubSubCode": txt(r["相談ニーズ小分類Co_Sub"]),
        "needsSubSub": txt(r["相談ニーズ小分類_Sub"]),
        "genderItem": txt(r["ジェンダー項目"]),
        "responseMainCode": txt(r["対応内容大分類Co_Main"]),
        "responseMain": txt(r["対応内容大分類_Main"]),
        "responseSubCode": txt(r["対応内容小分類Co_Main"]),
        "responseSub": txt(r["対応内容小分類_Main"]),
        "responseSubMainCode": txt(r["対応内容大分類Co_Sub"]),
        "responseSubMain": txt(r["対応内容大分類_Sub"]),
        "responseSubSubCode": txt(r["対応内容小分類Co_Sub"]),
        "responseSubSub": txt(r["対応内容小分類_Sub"]),
        "resultCode": txt(r["対応結果Co"]),
        "result": txt(r["対応結果"]),
        "otherDate": txt(r["その他日付"]),
        "otherTime": txt(r["その他時間"]),
        "notes": txt(r["特記事項"]),
        "detailNo": txt(r["No_detail"]),
    } for r in rows("SELECT * FROM 相談内容")
]

# ---- Messages (申し送り)
seed["messages"] = [
    {
        "clientID": txt(r["相談者ID"]),
        "entryDate": txt(r["入力日"]),
        "staffCode": txt(r["入力者Co"]),
        "staffName": txt(r["入力者名"]),
        "content": txt(r["内容"]),
        "acknowledged": txt(r["伝達チェック"]) == "1",
        "doneFlag": txt(r["完了フラグ"]) == "完了済み",
        "doneDate": txt(r["完了日"]),
        "doneBy": txt(r["完了者"]),
    } for r in rows("SELECT * FROM 申し送り")
]

import os
os.makedirs("Resources", exist_ok=True)
with open("Resources/seed.json", "w", encoding="utf-8") as f:
    json.dump(seed, f, ensure_ascii=False, indent="\t")
    f.write("\n")

for k, v in seed.items():
    print(k, len(v))
