---
name: package-constraints
description: Use when the package engineer asks what is still waiting on someone, which RFIs or reviewer comments are overdue, who has to answer what, or to build the open-items log (constraints) for a package from RFI PDFs, RFI checklists and comment sheets.
---

# Package constraints

Tool names and arguments are in the `poststudio-guide` skill. The files follow the package contract: everything goes in `package/<package-slug>/` of the project folder, as `constraints.csv` and `constraints.json`.

## Steps

1. Find the sources the engineer names: RFI PDFs, RFI checklists per discipline, reviewer comment sheets with replies. Read each one yourself (PDFs and spreadsheets open as they are). If a file cannot be read, list it and say why. Do not guess its content.
2. Fill the items list as `items.csv` in the package folder, one row per RFI or comment, with exactly these columns: `item, kind, raised, raised_by, waiting_on, answered, discipline, subject, element_refs, element_ids`.
   - `item` is the RFI or comment number as printed. `kind` is `rfi` or `comment`.
   - `raised` and `answered` are ISO dates (`YYYY-MM-DD`). Write a date only when the document shows it. A reply on a comment sheet is the `answered` date only if the reply is dated.
   - `raised_by` and `waiting_on` are copied as written. `waiting_on` is the party that owes the answer. Take it from the document, never from the item's topic.
   - `discipline` is the discipline the sheet or checklist belongs to. `subject` is one line from the document, in its own language.
   - `element_refs` holds the mark, grid, room or element name the item names, as written. Leave it empty when the item names none.
3. Never invent a date, a name, a number or a discipline. Leave the cell empty when the document does not give it. An item with no raised date gets no age and is never called overdue.
4. Resolve element references. When the model is open and an item names a mark, grid or element name, find the elements with `ifc_exec` (match on `Name`, `Tag`, `ObjectType` or the grid and storey the reference points to), print how many matched and which property matched, and put the GlobalIds in `element_ids`, separated by `;`. A reference that matches nothing, or too many elements to be one thing, stays empty in `element_ids`. Say which ones. Do not pick one of several.
5. Show the engineer `items.csv` and ask them to check and correct it. This is the only question to ask. It is the engineer's file; their corrections win.
6. Build the log: `python -m bim_bench.package.constraints items.csv <package folder>`. Add `--today YYYY-MM-DD` only if the engineer names a date. XLSX works when openpyxl is installed; otherwise save the list as CSV.
7. Report from the printed output only: the number of items, how many are open, answered and overdue (overdue means unanswered for more than 14 days, the workshop deck's window), the age bands, who is waited on for the most items, how many items point at elements, and which sources could not be read. Every count is copied from the files, never added up by you.
8. To show an item's element in the model, run `ifc_exec` with that row's `element_ids` and end the code with `result = {"highlight": [GlobalId, ...]}` (see "Show elements on the page" in `poststudio-guide`). Say which item the elements belong to.

## Rules for you

- The interface pairs in `constraints.json` are inferred from the items (raised under one discipline, waiting on another). The project has no interface matrix, so say "inferred" whenever you show them.
- After the engineer edits `items.csv` or `constraints.csv`, rerun step 6. Days open and status are computed, never typed.
- Chasing a reply officially needs the engineer's signature. Draft the reminder text if asked, and do not send anything.
- Offer the `report` skill at the end.

When this step is made, suggest the next one from `workflow.json` the way the package-inputs skill says, and act only on a yes.
