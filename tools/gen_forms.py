#!/usr/bin/env python3
"""Generate the .4DForm files for FMP_ConsultRecords.

Follows the 4dform skill: skeleton with pages[0..1], top/left on every
object, truncateMode "none" on every list box column/footer, resizingMode
"legacy" on every list box.
"""
import json
import os

OUT = "Project/Sources/Forms"


def form(name, title_id, destination="detailScreen", width=800, height=600,
         events=("onLoad", "onUnload"), pages=None):
    return {
        "$4d": {"version": "1", "kind": "form"},
        "windowSizingX": "fixed",
        "windowSizingY": "fixed",
        "windowMinWidth": width,
        "windowMinHeight": height,
        "windowMaxWidth": width,
        "windowMaxHeight": height,
        "rightMargin": 0,
        "bottomMargin": 0,
        "events": list(events),
        "windowTitle": ":xliff:%s" % title_id,
        "destination": destination,
        # binding the form method requires this explicit property; a bare
        # method.4dm file at the conventional path is silently never invoked
        "method": "method.4dm",
        "pages": [{"objects": {}}] + (pages if pages is not None else [{"objects": {}}]),
    }


def text(name, x, y, w, h, title_id, align="right", bold=False, size=None, css=None):
    o = {
        "type": "text",
        "text": ":xliff:%s" % title_id,
        "left": x,
        "top": y,
        "width": w,
        "height": h,
        "textAlign": align,
    }
    if bold:
        o["fontWeight"] = "bold"
    if size:
        o["fontSize"] = size
    if css:
        o["class"] = css
    return name, o


def input(name, x, y, w, h, source, hint="text", placeholder=None, enterable=True,
          multiline=False, wordwrap=False, date_format=None, time_format=None,
          password=False):
    o = {
        "type": "input",
        "dataSource": source,
        "dataSourceTypeHint": hint,
        "left": x,
        "top": y,
        "width": w,
        "height": h,
        "enterable": enterable,
    }
    if password:
        # %password pseudo-font: masks input and disables the input method
        # editor (FEP), so a CJK IME cannot intercept keystrokes
        o["fontFamily"] = "%password"
    if placeholder:
        o["placeholder"] = placeholder
    if multiline:
        o["multiline"] = "yes"
    else:
        # explicit "no": the default lets Return insert a line break, which
        # wraps single-line fields such as the list search boxes
        o["multiline"] = "no"
    if wordwrap:
        o["wordwrap"] = "normal"
    if date_format:
        o["dateFormat"] = date_format
    if time_format:
        o["timeFormat"] = time_format
    return name, o


def button(name, x, y, w, h, title_id, method=None, default=False, css=None):
    o = {
        "type": "button",
        "text": ":xliff:%s" % title_id,
        "left": x,
        "top": y,
        "width": w,
        "height": h,
        "style": "regular",
        "events": ["onClick"],
    }
    if method:
        o["method"] = "ObjectMethods/%s.4dm" % name
    if default:
        o["defaultButton"] = True
    if css:
        o["class"] = css
    return name, o


def dropdown(name, x, y, w, h, source):
    return name, {
        "type": "dropdown",
        "dataSource": source,
        "dataSourceTypeHint": "object",
        "left": x,
        "top": y,
        "width": w,
        "height": h,
    }


def checkbox(name, x, y, w, h, title_id, source):
    return name, {
        "type": "checkbox",
        "text": ":xliff:%s" % title_id,
        "dataSource": source,
        "left": x,
        "top": y,
        "width": w,
        "height": h,
    }


def rectangle(name, x, y, w, h, fill=None, css=None):
    o = {
        "type": "rectangle",
        "left": x,
        "top": y,
        "width": w,
        "height": h,
    }
    if fill:
        o["fill"] = fill
    if css:
        o["class"] = css
    return name, o


def line(name, x, y, w):
    return name, {
        "type": "line",
        "left": x,
        "top": y,
        "width": w,
        "height": 0,
    }


def listbox(name, x, y, w, h, source, columns, row_height=22, css=None, current=None):
    """columns: list of dicts with name/title_id/dataSource/width/minWidth/format."""
    cols = []
    for c in columns:
        col = {
            "name": c["name"],
            "dataSource": c["dataSource"],
            "width": c["width"],
            "minWidth": c.get("minWidth", 40),
            "truncateMode": "none",
            "header": {
                "name": "hdr_" + c["name"],
                "text": ":xliff:%s" % c["title_id"],
            },
        }
        if c.get("date_format"):
            col["dateFormat"] = c["date_format"]
        if c.get("time_format"):
            col["timeFormat"] = c["time_format"]
        cols.append(col)
    o = {
        "type": "listbox",
        "dataSource": source,
        # entity-selection/collection listboxes MUST declare this; without it
        # the listbox stays array-based and silently shows no rows
        "listboxType": "collection",
        "resizingMode": "legacy",
        "left": x,
        "top": y,
        "width": w,
        "height": h,
        "rowHeight": "%dpx" % row_height,
        "hideExtraBlankRows": True,
        "columns": cols,
    }
    if current:
        o["currentItemSource"] = current
    if css:
        o["class"] = css
    return name, o


def write_form(name, doc):
    path = os.path.join(OUT, name)
    os.makedirs(path, exist_ok=True)
    os.makedirs(os.path.join(path, "ObjectMethods"), exist_ok=True)
    with open(os.path.join(path, "form.4DForm"), "w", encoding="utf-8") as f:
        json.dump(doc, f, ensure_ascii=False, indent="\t")
        f.write("\n")
    return path


# ---------------------------------------------------------------------------
# Login
# ---------------------------------------------------------------------------
def build_login():
    doc = form("Login", "Login_WindowTitle", "detailScreen", 420, 240)
    objs = doc["pages"][1]["objects"]
    o = objs
    o.update(dict([rectangle("bg", 0, 0, 420, 60, css="band")]))
    o.update(dict([text("lblTitle", 20, 20, 380, 28, "Login_Title", align="center", bold=True, size=16, css="bandTitle")]))
    o.update(dict([text("lblSubtitle", 20, 48, 380, 0, "Login_Subtitle", align="center")]))
    # move subtitle below band
    o["lblSubtitle"]["top"] = 76
    o.update(dict([text("lblUser", 40, 110, 100, 20, "Login_UserCode")]))
    o.update(dict([input("inpUser", 150, 108, 220, 22, "Form.userCode")]))
    o.update(dict([text("lblPass", 40, 140, 100, 20, "Login_Password")]))
    o.update(dict([input("inpPass", 150, 138, 220, 22, "Form.password", password=True)]))
    o.update(dict([button("btnLogin", 150, 180, 220, 26, "Login_ButtonLogin",
                          method=True, default=True)]))
    write_form("Login", doc)


# ---------------------------------------------------------------------------
# Main hub
# ---------------------------------------------------------------------------
def build_main():
    doc = form("Main", "Main_WindowTitle", "detailScreen", 480, 380)
    objs = doc["pages"][1]["objects"]
    o = objs
    o.update(dict([rectangle("bg", 0, 0, 480, 64, css="band")]))
    o.update(dict([text("lblTitle", 20, 20, 440, 28, "Login_Title", align="center", bold=True, size=16, css="bandTitle")]))
    o.update(dict([text("lblUser", 20, 80, 440, 20, "Main_User", align="center")]))
    o.update(dict([button("btnConsultations", 100, 120, 280, 40, "Main_ButtonConsultations", method=True)]))
    o.update(dict([button("btnClients", 100, 170, 280, 40, "Main_ButtonClients", method=True)]))
    o.update(dict([button("btnMessages", 100, 220, 280, 40, "Main_ButtonMessages", method=True)]))
    o.update(dict([button("btnMaster", 100, 270, 280, 40, "Main_ButtonMaster", method=True)]))
    o.update(dict([text("lblHint", 20, 330, 440, 20, "Main_Hint", align="center")]))
    write_form("Main", doc)


# ---------------------------------------------------------------------------
# Consultation list
# ---------------------------------------------------------------------------
def build_consult_list():
    doc = form("ConsultList", "ConsultList_WindowTitle", "listScreen", 900, 560)
    objs = doc["pages"][1]["objects"]
    o = objs
    o.update(dict([rectangle("bg", 0, 0, 900, 48, css="band")]))
    o.update(dict([text("lblTitle", 16, 14, 200, 22, "ConsultList_WindowTitle", align="left", bold=True, size=14, css="bandTitle")]))
    o.update(dict([input("inpSearch", 380, 12, 300, 24, "Form.searchText", placeholder="")]))
    o.update(dict([button("btnSearch", 690, 12, 90, 24, "ConsultList_Search", method=True, default=True)]))
    cols = [
        dict(name="colDate", title_id="ConsultList_ColDate", dataSource="This.consultDate",
             width=90, date_format="iso8601"),
        dict(name="colClient", title_id="ConsultList_ColClient", dataSource="This.clientID", width=90),
        dict(name="colName", title_id="ConsultList_ColName", dataSource="This.client.fullName", width=130),
        dict(name="colForm", title_id="ConsultList_ColForm", dataSource="This.form", width=90),
        dict(name="colNeeds", title_id="ConsultList_ColNeeds", dataSource="This.needsMain", width=110),
        dict(name="colContent", title_id="ConsultList_ColContent", dataSource="This.content", width=280, minWidth=120),
        dict(name="colResult", title_id="ConsultList_ColResult", dataSource="This.result", width=90),
    ]
    o.update(dict([listbox("lbConsultations", 12, 60, 876, 440, "Form.consultations", cols,
                           css="listbox", current="Form.currentConsult")]))
    o.update(dict([button("btnNew", 12, 512, 120, 28, "ConsultList_ButtonNew", method=True)]))
    o.update(dict([button("btnEdit", 140, 512, 120, 28, "ConsultList_ButtonEdit", method=True)]))
    o.update(dict([button("btnPDF", 268, 512, 120, 28, "ConsultList_ButtonPDF", method=True)]))
    o.update(dict([button("btnClose", 768, 512, 120, 28, "ConsultList_ButtonClose", method=True)]))
    write_form("ConsultList", doc)


# ---------------------------------------------------------------------------
# Consultation edit (detail)
# ---------------------------------------------------------------------------
def build_consult_edit():
    doc = form("ConsultEdit", "ConsultEdit_WindowTitle", "detailScreen", 900, 700)
    objs = doc["pages"][1]["objects"]
    o = objs
    y = 16
    o.update(dict([rectangle("bg", 0, 0, 900, 700, fill="automatic")]))
    # section: record basics
    o.update(dict([text("secRecord", 20, y, 860, 24, "ConsultEdit_SectionRecord", align="left", bold=True, size=13, css="section")]))
    y += 36
    o.update(dict([text("lblClient", 20, y, 120, 20, "ConsultEdit_Client"),
                   dropdown("dropClient", 150, y - 2, 300, 24, "Form.clientDrop")]))
    o.update(dict([text("lblDate", 480, y, 80, 20, "ConsultEdit_Date"),
                   input("inpDate", 570, y - 2, 120, 24, "Form.consultDate", hint="date", date_format="iso8601")]))
    y += 32
    o.update(dict([text("lblTime", 20, y, 120, 20, "ConsultEdit_TimeFrom"),
                   input("inpFrom", 150, y - 2, 90, 24, "Form.timeFrom", hint="time", time_format="hh_mm_ss"),
                   text("lblTimeTo", 250, y, 30, 20, "ConsultEdit_TimeTo", align="center"),
                   input("inpTo", 290, y - 2, 90, 24, "Form.timeTo", hint="time", time_format="hh_mm_ss")]))
    o.update(dict([text("lblStaff", 480, y, 80, 20, "ConsultEdit_Staff"),
                   dropdown("dropStaff", 570, y - 2, 220, 24, "Form.staffDrop")]))
    y += 32
    o.update(dict([text("lblForm", 20, y, 120, 20, "ConsultEdit_Form"),
                   dropdown("dropForm", 150, y - 2, 200, 24, "Form.formDrop")]))
    o.update(dict([text("lblVisit", 480, y, 80, 20, "ConsultEdit_Visit"),
                   dropdown("dropVisit", 570, y - 2, 200, 24, "Form.visitDrop")]))
    y += 32
    o.update(dict([text("lblRoute", 20, y, 120, 20, "ConsultEdit_Route"),
                   dropdown("dropRoute", 150, y - 2, 300, 24, "Form.routeDrop")]))
    y += 44
    o.update(dict([text("lblContent", 20, y, 120, 20, "ConsultEdit_Content"),
                   input("inpContent", 150, y - 2, 720, 96, "Form.content", multiline=True, wordwrap=True)]))
    y += 108
    # needs
    o.update(dict([text("secNeeds", 20, y, 860, 24, "ConsultEdit_Needs", align="left", bold=True, size=13, css="section")]))
    y += 36
    o.update(dict([text("lblNeedsMain", 20, y, 120, 20, "ConsultEdit_NeedsMain"),
                   dropdown("dropNeedsMain", 150, y - 2, 200, 24, "Form.needsMainDrop"),
                   dropdown("dropNeedsSub", 360, y - 2, 300, 24, "Form.needsSubDrop")]))
    y += 32
    o.update(dict([text("lblNeedsSub2", 20, y, 120, 20, "ConsultEdit_NeedsSub"),
                   dropdown("dropNeedsSub2", 150, y - 2, 200, 24, "Form.needsSubDrop"),
                   dropdown("dropNeedsSub3", 360, y - 2, 300, 24, "Form.needsSubDrop")]))
    y += 44
    # response
    o.update(dict([text("secResponse", 20, y, 860, 24, "ConsultEdit_Response", align="left", bold=True, size=13, css="section")]))
    y += 36
    o.update(dict([text("lblRespMain", 20, y, 120, 20, "ConsultEdit_ResponseMain"),
                   dropdown("dropRespMain", 150, y - 2, 200, 24, "Form.respMainDrop"),
                   dropdown("dropRespSub", 360, y - 2, 300, 24, "Form.respSubDrop")]))
    y += 32
    o.update(dict([text("lblRespSub2", 20, y, 120, 20, "ConsultEdit_ResponseSub"),
                   dropdown("dropRespSub2", 150, y - 2, 200, 24, "Form.respSubDrop"),
                   dropdown("dropRespSub3", 360, y - 2, 300, 24, "Form.respSubDrop")]))
    y += 32
    o.update(dict([text("lblResult", 20, y, 120, 20, "ConsultEdit_Result"),
                   dropdown("dropResult", 150, y - 2, 200, 24, "Form.resultDrop")]))
    y += 44
    o.update(dict([text("lblNotes", 20, y, 120, 20, "ConsultEdit_Notes"),
                   input("inpNotes", 150, y - 2, 720, 60, "Form.notes", multiline=True, wordwrap=True)]))
    y += 80
    o.update(dict([button("btnOK", 640, y, 110, 28, "ConsultEdit_ButtonOK", method=True, default=True),
                   button("btnCancel", 760, y, 110, 28, "ConsultEdit_ButtonCancel", method=True)]))
    write_form("ConsultEdit", doc)


# ---------------------------------------------------------------------------
# Client list
# ---------------------------------------------------------------------------
def build_client_list():
    doc = form("ClientList", "ClientList_WindowTitle", "listScreen", 820, 500)
    objs = doc["pages"][1]["objects"]
    o = objs
    o.update(dict([rectangle("bg", 0, 0, 820, 48, css="band")]))
    o.update(dict([text("lblTitle", 16, 14, 200, 22, "ClientList_WindowTitle", align="left", bold=True, size=14, css="bandTitle")]))
    o.update(dict([input("inpSearch", 380, 12, 240, 24, "Form.searchText")]))
    o.update(dict([button("btnSearch", 630, 12, 90, 24, "ConsultList_Search", method=True, default=True)]))
    cols = [
        dict(name="colID", title_id="ClientList_ColID", dataSource="This.clientID", width=90),
        dict(name="colName", title_id="ClientList_ColName", dataSource="This.fullName", width=140),
        dict(name="colGender", title_id="ClientList_ColGender", dataSource="This.gender", width=70),
        dict(name="colAge", title_id="ClientList_ColAge", dataSource="This.ageGroup", width=80),
        dict(name="colResidence", title_id="ClientList_ColResidence", dataSource="This.residence", width=90),
        dict(name="colContact", title_id="ClientList_ColContact", dataSource="This.contact", width=120),
        dict(name="colUrgency", title_id="ClientEdit_Urgency", dataSource="This.urgency", width=60),
        dict(name="colLast", title_id="ClientList_ColLast", dataSource="This.lastConsultDate", width=90, date_format="iso8601"),
    ]
    o.update(dict([listbox("lbClients", 12, 60, 796, 380, "Form.clients", cols, css="listbox", current="Form.currentClient")]))
    o.update(dict([button("btnNew", 12, 452, 120, 28, "ConsultList_ButtonNew", method=True)]))
    o.update(dict([button("btnEdit", 140, 452, 120, 28, "ConsultList_ButtonEdit", method=True)]))
    o.update(dict([button("btnClose", 688, 452, 120, 28, "ConsultList_ButtonClose", method=True)]))
    write_form("ClientList", doc)


# ---------------------------------------------------------------------------
# Client edit
# ---------------------------------------------------------------------------
def build_client_edit():
    doc = form("ClientEdit", "ClientEdit_WindowTitle", "detailScreen", 640, 600)
    objs = doc["pages"][1]["objects"]
    o = objs
    o.update(dict([rectangle("bg", 0, 0, 640, 600, fill="automatic")]))
    y = 20
    o.update(dict([text("lblID", 20, y, 140, 20, "ClientList_ColID"),
                   input("inpID", 170, y - 2, 160, 24, "Form.clientID")]))
    y += 34
    o.update(dict([text("lblName", 20, y, 140, 20, "ClientEdit_Name"),
                   input("inpName", 170, y - 2, 300, 24, "Form.fullName")]))
    y += 34
    o.update(dict([text("lblGender", 20, y, 140, 20, "ClientEdit_Gender"),
                   dropdown("dropGender", 170, y - 2, 160, 24, "Form.genderDrop")]))
    o.update(dict([text("lblAge", 360, y, 80, 20, "ClientEdit_AgeGroup"),
                   dropdown("dropAge", 450, y - 2, 160, 24, "Form.ageDrop")]))
    y += 34
    o.update(dict([text("lblOccupation", 20, y, 140, 20, "ClientEdit_Occupation"),
                   dropdown("dropOccupation", 170, y - 2, 300, 24, "Form.occupationDrop")]))
    y += 34
    o.update(dict([text("lblResidence", 20, y, 140, 20, "ClientEdit_Residence"),
                   dropdown("dropResidence", 170, y - 2, 300, 24, "Form.residenceDrop")]))
    y += 34
    o.update(dict([text("lblContact", 20, y, 140, 20, "ClientEdit_Contact"),
                   input("inpContact", 170, y - 2, 300, 24, "Form.contact")]))
    y += 34
    o.update(dict([text("lblMarital", 20, y, 140, 20, "ClientEdit_Marital"),
                   dropdown("dropMarital", 170, y - 2, 160, 24, "Form.maritalDrop")]))
    o.update(dict([text("lblFamily", 360, y, 80, 20, "ClientEdit_Family"),
                   dropdown("dropFamily", 450, y - 2, 160, 24, "Form.familyDrop")]))
    y += 34
    o.update(dict([text("lblUrgency", 20, y, 140, 20, "ClientEdit_Urgency"),
                   dropdown("dropUrgency", 170, y - 2, 160, 24, "Form.urgencyDrop")]))
    y += 44
    o.update(dict([text("lblCaution", 20, y, 140, 20, "ClientEdit_Caution"),
                   input("inpCaution", 170, y - 2, 440, 40, "Form.cautionNote", multiline=True, wordwrap=True)]))
    y += 52
    o.update(dict([text("lblCare", 20, y, 140, 20, "ClientEdit_Care"),
                   input("inpCare", 170, y - 2, 440, 60, "Form.careNote", multiline=True, wordwrap=True)]))
    y += 72
    o.update(dict([text("lblMemo", 20, y, 140, 20, "ClientEdit_Memo"),
                   input("inpMemo", 170, y - 2, 440, 60, "Form.progressMemo", multiline=True, wordwrap=True)]))
    y += 76
    o.update(dict([checkbox("chkAttention", 170, y, 200, 20, "ClientEdit_Attention", "Form.attentionFlag")]))
    y += 40
    o.update(dict([button("btnOK", 380, y, 110, 28, "ConsultEdit_ButtonOK", method=True, default=True),
                   button("btnCancel", 500, y, 110, 28, "ConsultEdit_ButtonCancel", method=True)]))
    write_form("ClientEdit", doc)


# ---------------------------------------------------------------------------
# Message list
# ---------------------------------------------------------------------------
def build_message_list():
    doc = form("MessageList", "MessageList_WindowTitle", "listScreen", 820, 470)
    objs = doc["pages"][1]["objects"]
    o = objs
    o.update(dict([rectangle("bg", 0, 0, 820, 48, css="band")]))
    o.update(dict([text("lblTitle", 16, 14, 240, 22, "MessageList_WindowTitle", align="left", bold=True, size=14, css="bandTitle")]))
    cols = [
        dict(name="colDate", title_id="MessageList_ColDate", dataSource="This.entryDate", width=90, date_format="iso8601"),
        dict(name="colClient", title_id="MessageList_ColClient", dataSource="This.clientID", width=90),
        dict(name="colBy", title_id="MessageList_ColBy", dataSource="This.staffName", width=110),
        dict(name="colContent", title_id="MessageList_ColContent", dataSource="This.content", width=320, minWidth=120),
        dict(name="colDone", title_id="MessageList_ColDone", dataSource="This.doneFlag", width=60),
    ]
    o.update(dict([listbox("lbMessages", 12, 60, 796, 350, "Form.messages", cols, css="listbox", current="Form.currentMessage")]))
    o.update(dict([button("btnNew", 12, 422, 120, 28, "ConsultList_ButtonNew", method=True)]))
    o.update(dict([button("btnDone", 140, 422, 120, 28, "MessageList_ButtonDone", method=True)]))
    o.update(dict([button("btnClose", 688, 422, 120, 28, "ConsultList_ButtonClose", method=True)]))
    write_form("MessageList", doc)


# ---------------------------------------------------------------------------
# Message edit
# ---------------------------------------------------------------------------
def build_message_edit():
    doc = form("MessageEdit", "MessageEdit_WindowTitle", "detailScreen", 620, 360)
    objs = doc["pages"][1]["objects"]
    o = objs
    o.update(dict([rectangle("bg", 0, 0, 620, 360, fill="automatic")]))
    y = 20
    o.update(dict([text("lblClient", 20, y, 120, 20, "MessageEdit_Client"),
                   dropdown("dropClient", 150, y - 2, 300, 24, "Form.clientDrop")]))
    y += 40
    o.update(dict([text("lblContent", 20, y, 120, 20, "MessageEdit_Content"),
                   input("inpContent", 150, y - 2, 440, 140, "Form.content", multiline=True, wordwrap=True)]))
    y += 160
    o.update(dict([button("btnOK", 360, y, 110, 28, "ConsultEdit_ButtonOK", method=True, default=True),
                   button("btnCancel", 480, y, 110, 28, "ConsultEdit_ButtonCancel", method=True)]))
    write_form("MessageEdit", doc)


# ---------------------------------------------------------------------------
# Master list (codes)
# ---------------------------------------------------------------------------
def build_master_list():
    doc = form("MasterList", "MasterList_WindowTitle", "listScreen", 760, 520)
    objs = doc["pages"][1]["objects"]
    o = objs
    o.update(dict([rectangle("bg", 0, 0, 760, 48, css="band")]))
    o.update(dict([text("lblTitle", 16, 14, 200, 22, "MasterList_WindowTitle", align="left", bold=True, size=14, css="bandTitle")]))
    o.update(dict([dropdown("dropCategory", 380, 12, 240, 24, "Form.categoryDrop")]))
    cols = [
        dict(name="colCategory", title_id="MasterList_ColCategory", dataSource="This.category", width=120),
        dict(name="colCode", title_id="MasterList_ColCode", dataSource="This.code", width=60),
        dict(name="colContent", title_id="MasterList_ColContent", dataSource="This.content", width=220),
        dict(name="colNote", title_id="MasterList_ColNote", dataSource="This.note", width=300, minWidth=100),
    ]
    o.update(dict([listbox("lbCodes", 12, 60, 736, 400, "Form.codes", cols, css="listbox")]))
    o.update(dict([button("btnClose", 628, 472, 120, 28, "ConsultList_ButtonClose", method=True)]))
    write_form("MasterList", doc)


# ---------------------------------------------------------------------------
# Consultation print layout (A4 portrait, 595 x 842 pt)
# ---------------------------------------------------------------------------
def build_consult_print():
    # A4 portrait paper is 595 x 842 pt; printers clip anything beyond the
    # margins, so the layout must stay inside a conservative printable area:
    # 520 x 720 leaves >=37 pt on every side of a 595-wide sheet. The white
    # background rectangle is the visible frame, so its right/bottom edges
    # must sit inside the printable area AND above the body marker.
    doc = form("ConsultPrint", "Print_Title", "detailPrinter", 520, 720, events=("onLoad",))
    # print-area markers: without them the detail area is zero-height and the
    # PDF prints blank (4dform form-concepts.md "Markers"); the body marker
    # sits 1 pt above the form bottom so the frame prints completely.
    doc["markerHeader"] = 0
    doc["markerBody"] = 719
    objs = doc["pages"][1]["objects"]
    o = objs
    # print forms must be colour-explicit: "automatic" adapts to dark mode,
    # which would print white text on a white page.
    # the frame rectangle stops 4 pt above the body marker: a stroke centred
    # on the form's last pixel would fall outside the printed area and the
    # bottom border would vanish again
    o.update(dict([rectangle("bg", 0, 0, 520, 716, fill="#FFFFFF")]))
    o.update(dict([text("prtTitle", 30, 30, 460, 24, "Print_Title", align="center", bold=True, size=15)]))
    y = 75
    fields = [
        ("prtClient", "ConsultEdit_Client"),
        ("prtDate", "ConsultEdit_Date"),
        ("prtStaff", "ConsultEdit_Staff"),
        ("prtForm", "ConsultEdit_Form"),
        ("prtNeeds", "ConsultEdit_Needs"),
        ("prtResponse", "ConsultEdit_Response"),
        ("prtResult", "ConsultEdit_Result"),
    ]
    for val_name, title_id in fields:
        o.update(dict([text("lbl" + val_name.capitalize(), 30, y, 90, 18, title_id)]))
        o.update(dict([input(val_name, 130, y, 360, 18, "Form." + val_name,
                             hint="text", enterable=False)]))
        y += 22
    o.update(dict([text("lblPrtContent", 30, y, 90, 18, "ConsultEdit_Content")]))
    o.update(dict([input("prtContent", 130, y, 360, 240, "Form.prtContent",
                         hint="text", enterable=False, multiline=True, wordwrap=True)]))
    y += 252
    o.update(dict([text("lblPrtNotes", 30, y, 90, 18, "ConsultEdit_Notes")]))
    o.update(dict([input("prtNotes", 130, y, 360, 140, "Form.prtNotes",
                         hint="text", enterable=False, multiline=True, wordwrap=True)]))
    # force dark text on every printed object (dark-mode default text is white)
    for name, obj in o.items():
        if name != "bg" and obj.get("type") in ("text", "input"):
            obj["stroke"] = "#000000"
            obj["fill"] = "#FFFFFF"
    write_form("ConsultPrint", doc)


build_login()
build_main()
build_consult_list()
build_consult_edit()
build_client_list()
build_client_edit()
build_message_list()
build_message_edit()
build_master_list()
build_consult_print()
print("forms written")
