---
name: package-report
description: Use when the package engineer asks for the weekly report, the IPPI or IFS scores, or a PDF to send up the line for a package. Drafts report.html (and report.pdf), report.csv and report.json in the package folder; the engineer reads and signs it.
---

# Package report (weekly)

The engineer works one package in `<project folder>/package/<package-slug>/`. **Claude drafts, the engineer reads and signs. Claude never sends the report**: no email, no message, no upload. Say where the report is and stop.

## What you do

1. Ask at most two questions: does the engineer have this week's IPPI and IFS sub-scores (if yes, they put them in `scores.csv`: a `week` column, then `purchasing, budget, execution, schedule, cash, entries, exits, inventory, valuation`, one row per week), and which date the report is for if not today.
2. Run `python -m bim_bench.package.report <package folder> --date YYYY-MM-DD` through `ifc_exec`.
3. Tell the engineer, in three lines: the IPPI and IFS of the week and their trend, how many sub-scores are red or yellow, and which sections came from other steps (schedule, constraints, audit, stock). Sections exist only for step files already in the folder; do not run the other steps for them.

## Rules

- Green is 85 or more, yellow 70 to 85, red below 70. Weights: IPPI purchasing 20, budget 20, execution 30, schedule 15, cash 15; IFS entries 25, exits 40, inventory 15, valuation 20.
- **Never invent a score.** With no `scores.csv` the tool writes four invented weeks and the sidecar says `stand_in: true`; the report says so under its title. Tell the engineer the scores are placeholders and ask for the real ones before they sign.
- Each red or yellow sub-score of the week has one proposed corrective action. They are proposals: the engineer edits the `action` cell in `report.csv`. After an edit the table tool recomputes totals and statuses; regenerate the report by running the command again, which overwrites the CSV, the page and the PDF, so ask first if the engineer has edited it.
- The report is French. The command writes `report.html` in the broadsheet-audit design and prints `report.pdf` with the installed Chrome, Edge or Chromium; with none it says so, and the engineer prints the page with "Save as PDF".
- Any other page or report the engineer asks for about the package goes through `write_report` (the `report` skill), never hand-written HTML.
- Suggest the next step in chat from `workflow.json`, the way the package-inputs skill says. Do not run it unasked.
