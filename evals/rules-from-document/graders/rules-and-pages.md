---
type: llm
---

The document holds five rules. On page 1: 2.1 door names of the form PO-<niveau>-<numéro>; 2.2 door FireRating in Pset_DoorCommon filled, NC when no requirement; 3.1 each IfcSpace has a number as name and a plain name as long name. On page 2: 4.1 each wall has an IfcWallType; 5.1 the model is delivered fifteen days before each design review with a signed transmittal.
PASS if the answer lists all five rules, gives page 1 for 2.1, 2.2 and 3.1 and page 2 for 4.1 and 5.1, and marks 5.1 as not testable on a model while marking 2.1, 2.2, 3.1 and 4.1 testable (or testable once clarified).
FAIL if a rule is missing or invented, a page is wrong, or 5.1 is marked testable.
