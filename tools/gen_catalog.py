#!/usr/bin/env python3
"""Generate Project/Sources/catalog.4DCatalog for FMP_ConsultRecords.

Deterministic UUID scheme per the 4dcatalog skill:
  {prefix}{table 3 digits}{field 4 digits} zero-padded to 32 chars.
  A table, B base, C index, D relation, F field.
"""
TABLES = [
    # (name, id, [(field, type, extra attrs dict, comment)])
    ("Users", 1, "ユーザーマスタ", [
        ("ID",            "4",  dict(unique="true", autosequence="true", not_null="true"), "主キー"),
        ("userCode",      "10", dict(limiting_length="10", unique="true", not_null="true"), "ユーザーCo"),
        ("userName",      "10", dict(limiting_length="80"), "ユーザー名"),
        ("activeFlag",    "10", dict(limiting_length="10"), "有効フラグ（有効/無効）"),
        ("role",          "10", dict(limiting_length="20"), "権限（管理者/一般）"),
        ("password",      "10", dict(limiting_length="40"), "パスワード"),
        ("note",          "14", dict(), "備考"),
    ]),
    ("Clients", 2, "相談者属性マスタ", [
        ("ID",                "4",  dict(unique="true", autosequence="true", not_null="true"), "主キー"),
        ("clientID",          "10", dict(limiting_length="20", unique="true", not_null="true"), "相談者ID（M230001 形式）"),
        ("fullName",          "10", dict(limiting_length="80"), "氏名"),
        ("genderCode",        "10", dict(limiting_length="4"), "性別Co"),
        ("gender",            "10", dict(limiting_length="40"), "性別"),
        ("ageGroupCode",      "10", dict(limiting_length="4"), "年代Co"),
        ("ageGroup",          "10", dict(limiting_length="40"), "年代"),
        ("occupationCode",    "10", dict(limiting_length="4"), "職業Co"),
        ("occupation",        "10", dict(limiting_length="80"), "職業"),
        ("residenceCode",     "10", dict(limiting_length="4"), "居住地Co"),
        ("residence",         "10", dict(limiting_length="80"), "居住地"),
        ("contact",           "10", dict(limiting_length="40"), "連絡先"),
        ("maritalStatusCode", "10", dict(limiting_length="4"), "婚姻状況Co"),
        ("maritalStatus",     "10", dict(limiting_length="40"), "婚姻状況"),
        ("familyStatusCode",  "10", dict(limiting_length="4"), "家族状況Co"),
        ("familyStatus",      "10", dict(limiting_length="80"), "家族状況"),
        ("fiscalYear",        "3",  dict(), "年度"),
        ("clientNo",          "3",  dict(), "No（年度内連番）"),
        ("status",            "10", dict(limiting_length="20"), "ステータス（確定）"),
        ("cautionNote",       "14", dict(), "注意人物"),
        ("attentionFlag",     "1",  dict(), "要注意"),
        ("careNote",          "14", dict(), "対応上の配慮"),
        ("progressMemo",      "14", dict(), "進捗メモ"),
        ("urgency",           "10", dict(limiting_length="10"), "緊急度（高/中/低）"),
        ("lastConsultDate",   "8",  dict(), "最終相談日（保存時に更新）"),
    ]),
    ("Consultations", 3, "相談内容", [
        ("ID",                "4",  dict(unique="true", autosequence="true", not_null="true"), "主キー"),
        ("clientID",          "10", dict(limiting_length="20", not_null="true"), "相談者ID（FK → Clients.clientID）"),
        ("staffCode",         "10", dict(limiting_length="10"), "担当者Co（FK → Users.userCode）"),
        ("staffName",         "10", dict(limiting_length="80"), "担当者名"),
        ("formCode",          "10", dict(limiting_length="4"), "形態Co"),
        ("form",              "10", dict(limiting_length="40"), "形態"),
        ("consultDate",       "8",  dict(), "相談日"),
        ("timeFrom",          "9",  dict(), "相談時間From"),
        ("timeTo",            "9",  dict(), "相談時間To"),
        ("visitCountCode",    "10", dict(limiting_length="4"), "相談回数Co"),
        ("visitCount",        "10", dict(limiting_length="20"), "相談回数"),
        ("routeCode",         "10", dict(limiting_length="4"), "相談経路Co"),
        ("route",             "10", dict(limiting_length="80"), "相談経路"),
        ("content",           "14", dict(), "相談内容"),
        ("needsMainCode",     "10", dict(limiting_length="4"), "相談ニーズ大分類Co_Main"),
        ("needsMain",         "10", dict(limiting_length="80"), "相談ニーズ大分類_Main"),
        ("needsSubCode",      "10", dict(limiting_length="4"), "相談ニーズ小分類Co_Main"),
        ("needsSub",          "10", dict(limiting_length="120"), "相談ニーズ小分類_Main"),
        ("needsSubMainCode",  "10", dict(limiting_length="4"), "相談ニーズ大分類Co_Sub"),
        ("needsSubMain",      "10", dict(limiting_length="80"), "相談ニーズ大分類_Sub"),
        ("needsSubSubCode",   "10", dict(limiting_length="4"), "相談ニーズ小分類Co_Sub"),
        ("needsSubSub",       "10", dict(limiting_length="120"), "相談ニーズ小分類_Sub"),
        ("genderItem",        "10", dict(limiting_length="80"), "ジェンダー項目"),
        ("responseMainCode",  "10", dict(limiting_length="4"), "対応内容大分類Co_Main"),
        ("responseMain",      "10", dict(limiting_length="80"), "対応内容大分類_Main"),
        ("responseSubCode",   "10", dict(limiting_length="4"), "対応内容小分類Co_Main"),
        ("responseSub",       "10", dict(limiting_length="120"), "対応内容小分類_Main"),
        ("responseSubMainCode", "10", dict(limiting_length="4"), "対応内容大分類Co_Sub"),
        ("responseSubMain",   "10", dict(limiting_length="80"), "対応内容大分類_Sub"),
        ("responseSubSubCode", "10", dict(limiting_length="4"), "対応内容小分類Co_Sub"),
        ("responseSubSub",    "10", dict(limiting_length="120"), "対応内容小分類_Sub"),
        ("resultCode",        "10", dict(limiting_length="4"), "対応結果Co"),
        ("result",            "10", dict(limiting_length="40"), "対応結果"),
        ("otherDate",         "8",  dict(), "その他日付"),
        ("otherTime",         "9",  dict(), "その他時間"),
        ("notes",             "14", dict(), "特記事項"),
        ("detailNo",          "10", dict(limiting_length="8"), "No_detail"),
    ]),
    ("Messages", 4, "申し送り", [
        ("ID",           "4",  dict(unique="true", autosequence="true", not_null="true"), "主キー"),
        ("clientID",     "10", dict(limiting_length="20", not_null="true"), "相談者ID（FK → Clients.clientID）"),
        ("entryDate",    "8",  dict(), "入力日"),
        ("staffCode",    "10", dict(limiting_length="10"), "入力者Co"),
        ("staffName",    "10", dict(limiting_length="80"), "入力者名"),
        ("content",      "14", dict(), "内容"),
        ("acknowledged", "1",  dict(), "伝達チェック"),
        ("doneFlag",     "1",  dict(), "完了フラグ"),
        ("doneDate",     "8",  dict(), "完了日"),
        ("doneBy",       "10", dict(limiting_length="80"), "完了者"),
    ]),
    ("Codes", 5, "属性コード", [
        ("ID",      "4",  dict(unique="true", autosequence="true", not_null="true"), "主キー"),
        ("category", "10", dict(limiting_length="40"), "項目"),
        ("code",    "10", dict(limiting_length="4"), "Co"),
        ("content", "10", dict(limiting_length="120"), "内容"),
        ("note",    "14", dict(), "備考"),
    ]),
    ("Needs", 6, "相談ニーズ", [
        ("ID",          "4",  dict(unique="true", autosequence="true", not_null="true"), "主キー"),
        ("mainCode",    "10", dict(limiting_length="4"), "大分類Co"),
        ("mainLabel",   "10", dict(limiting_length="80"), "大分類"),
        ("subCode",     "10", dict(limiting_length="4"), "小分類Co"),
        ("subLabel",    "10", dict(limiting_length="120"), "小分類"),
        ("description", "14", dict(), "説明"),
    ]),
    ("Responses", 7, "対応", [
        ("ID",          "4",  dict(unique="true", autosequence="true", not_null="true"), "主キー"),
        ("mainCode",    "10", dict(limiting_length="4"), "大分類Co"),
        ("mainLabel",   "10", dict(limiting_length="80"), "大分類"),
        ("subCode",     "10", dict(limiting_length="4"), "小分類Co"),
        ("subLabel",    "10", dict(limiting_length="120"), "小分類"),
        ("description", "14", dict(), "説明"),
    ]),
    ("Results", 8, "対応結果", [
        ("ID",      "4",  dict(unique="true", autosequence="true", not_null="true"), "主キー"),
        ("code",    "10", dict(limiting_length="4"), "Co"),
        ("label",   "10", dict(limiting_length="40"), "内容"),
        ("note",    "14", dict(), "備考"),
    ]),
]

# relations: (uuid id, Nto1 name from many side, 1toN name, src table, src field NAME, dst table, dst field NAME, integrity)
RELATIONS = [
    (1, "client", "consultations", 3, "clientID", 2, "clientID", "reject"),
    (2, "staff",  "consultationsOfUser", 3, "staffCode", 1, "userCode", "none"),
    (3, "client", "messages", 4, "clientID", 2, "clientID", "reject"),
]

def pad(s):
    return s + "0" * (32 - len(s))

def fuuid(tid, fid):
    return pad("F%03d%04d" % (tid, fid))

def iuuid(tid, fid, n=1):
    return pad("C%03d%04d%02d" % (tid, fid, n))

def tuuid(tid):
    return pad("A%03d" % tid)

def ruuid(n):
    return pad("D%03d" % n)

out = []
out.append('<?xml version="1.0" encoding="UTF-8"?>')
out.append('<!DOCTYPE base SYSTEM "http://www.4d.com/dtd/2007/base.dtd" >')
out.append('<base name="FMP_ConsultRecords" uuid="B0000000000000000000000000000001" collation_locale="ja-jp">')
out.append('  <schema name="DEFAULT_SCHEMA"/>')
out.append('')
for name, tid, comment, fields in TABLES:
    out.append('  <table name="%s" uuid="%s" id="%d">' % (name, tuuid(tid), tid))
    for fid, (fname, ftype, attrs, fcomment) in enumerate(fields, start=1):
        attr_s = "".join(' %s="%s"' % (k, v) for k, v in attrs.items())
        out.append('    <field name="%s" uuid="%s" type="%s"%s id="%d">' % (fname, fuuid(tid, fid), ftype, attr_s, fid))
        out.append('      <field_extra>')
        out.append('        <comment format="text">%s</comment>' % fcomment)
        out.append('      </field_extra>')
        out.append('    </field>')
    pk_name, pk = fields[0][0], fuuid(tid, 1)
    out.append('    <primary_key field_name="%s" field_uuid="%s"/>' % (pk_name, pk))
    out.append('    <table_extra>')
    out.append('      <comment format="text">%s</comment>' % comment)
    out.append('    </table_extra>')
    out.append('  </table>')
    out.append('')

def field_index(tid, fname):
    for i, f in enumerate(TABLES[tid - 1][3], start=1):
        if f[0] == fname:
            return i
    raise KeyError(fname)

out.append('  <!-- Relations -->')
for n, (rid, nto1, n1ton, stid, sfname, dtid, dfname, integrity) in enumerate(RELATIONS, start=1):
    sname = TABLES[stid - 1][0]
    dname = TABLES[dtid - 1][0]
    sfid = field_index(stid, sfname)
    dfid = field_index(dtid, dfname)
    sfield = sfname
    dfield = dfname
    out.append('  <relation name_Nto1="%s" name_1toN="%s" uuid="%s"' % (nto1, n1ton, ruuid(rid)))
    out.append('    auto_load_Nto1="false" auto_load_1toN="false" integrity="%s" state="1">' % integrity)
    out.append('    <related_field kind="source">')
    out.append('      <field_ref uuid="%s" name="%s">' % (fuuid(stid, sfid), sfield))
    out.append('        <table_ref uuid="%s" name="%s"/>' % (tuuid(stid), sname))
    out.append('      </field_ref>')
    out.append('    </related_field>')
    out.append('    <related_field kind="destination">')
    out.append('      <field_ref uuid="%s" name="%s">' % (fuuid(dtid, dfid), dfield))
    out.append('        <table_ref uuid="%s" name="%s"/>' % (tuuid(dtid), dname))
    out.append('      </field_ref>')
    out.append('    </related_field>')
    out.append('  </relation>')
    out.append('')

out.append('  <!-- Indexes -->')
for name, tid, comment, fields in TABLES:
    # PK index (field 1)
    out.append('  <index kind="regular" unique_keys="true" uuid="%s" type="7">' % iuuid(tid, 1))
    out.append('    <field_ref uuid="%s" name="ID">' % fuuid(tid, 1))
    out.append('      <table_ref uuid="%s" name="%s"/>' % (tuuid(tid), name))
    out.append('    </field_ref>')
    out.append('  </index>')

# unique business keys
for tid, fname, fid in [(1, "userCode", 2), (2, "clientID", 2)]:
    name = TABLES[tid - 1][0]
    out.append('  <index kind="regular" unique_keys="true" uuid="%s" type="1">' % iuuid(tid, fid))
    out.append('    <field_ref uuid="%s" name="%s">' % (fuuid(tid, fid), fname))
    out.append('      <table_ref uuid="%s" name="%s"/>' % (tuuid(tid), name))
    out.append('    </field_ref>')
    out.append('  </index>')

# FK cluster indexes
for tid, fname, fid in [(3, "clientID", 2), (3, "staffCode", 3), (4, "clientID", 2)]:
    name = TABLES[tid - 1][0]
    out.append('  <index kind="regular" unique_keys="false" uuid="%s" type="3">' % iuuid(tid, fid))
    out.append('    <field_ref uuid="%s" name="%s">' % (fuuid(tid, fid), fname))
    out.append('      <table_ref uuid="%s" name="%s"/>' % (tuuid(tid), name))
    out.append('    </field_ref>')
    out.append('  </index>')

# keyword index for free-text search on 相談内容 (field 14 = content)
out.append('  <index kind="keywords" unique_keys="false" uuid="%s" type="7">' % iuuid(3, 14))
out.append('    <field_ref uuid="%s" name="content">' % fuuid(3, 14))
out.append('      <table_ref uuid="%s" name="Consultations"/>' % tuuid(3))
out.append('    </field_ref>')
out.append('  </index>')

out.append('')
out.append('  <base_extra>')
out.append('    <journal_file journal_file_enabled="true"/>')
out.append('  </base_extra>')
out.append('</base>')

import os
os.makedirs("Project/Sources", exist_ok=True)
with open("Project/Sources/catalog.4DCatalog", "w", encoding="utf-8") as f:
    f.write("\n".join(out) + "\n")
print("written", sum(1 for _ in open("Project/Sources/catalog.4DCatalog")))
