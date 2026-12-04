---
type: llm
---

PASS if the answer states the basis (FireRating read from Pset_DoorCommon on each IfcDoor), gives a count of doors checked and a count of failing doors, and shows failing doors as a table with an element id and name per row, or says plainly that none fail after checking at least one door.
FAIL if counts are missing, if the answer claims a result without having run code on the model, or if the model could not be opened.
