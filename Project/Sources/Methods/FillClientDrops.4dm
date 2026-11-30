//%attributes = {"lang":"en"} comment added and reserved by 4D.
// Fill the object-based dropdowns of ClientEdit with parallel label/code arrays.
#DECLARE
Form.genderDrop := New object("values"; cs.Lookup.new().labelsFor("性別"); "index"; 0)
Form.genderCodes := cs.Lookup.new().codesFor("性別")
Form.ageDrop := New object("values"; cs.Lookup.new().labelsFor("年代"); "index"; 0)
Form.ageCodes := cs.Lookup.new().codesFor("年代")
Form.occupationDrop := New object("values"; cs.Lookup.new().labelsFor("職業"); "index"; 0)
Form.occupationCodes := cs.Lookup.new().codesFor("職業")
Form.residenceDrop := New object("values"; cs.Lookup.new().labelsFor("居住地"); "index"; 0)
Form.residenceCodes := cs.Lookup.new().codesFor("居住地")
Form.maritalDrop := New object("values"; cs.Lookup.new().labelsFor("婚姻状況"); "index"; 0)
Form.maritalCodes := cs.Lookup.new().codesFor("婚姻状況")
Form.familyDrop := New object("values"; cs.Lookup.new().labelsFor("家族状況"); "index"; 0)
Form.familyCodes := cs.Lookup.new().codesFor("家族状況")
Form.urgencyLabels := New collection("高"; "中"; "低")
Form.urgencyDrop := New object("values"; Form.urgencyLabels; "index"; 0)
