//%attributes = {"lang":"en"} comment added and reserved by 4D.
#DECLARE
Form.clientDrop := New object("values"; cs.Lookup.new().clientLabels(); "index"; 0)
Form.clientIDs := cs.Lookup.new().clientIDs()
