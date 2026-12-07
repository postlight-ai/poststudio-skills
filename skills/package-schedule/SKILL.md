---
name: package-schedule
description: Use when the package engineer asks for the S-curve, the progress curve, the cash position, when the package is paid for, or the schedule step of a package. Reads the project schedule exported as XER or CSV and writes schedule.csv and schedule.json.
---

# Package schedule (S-curve and cash)

The engineer works one package in `<project folder>/package/<package-slug>/`. Claude proposes, the engineer checks the CSV in Excel and corrects it. Claude never invents a price, a quantity or a percent.

## What the engineer gives you

The schedule, exported from P6 as **XER** or from P6 or MS Project as **CSV**. Poststudio does not read `.mpp` files: there is no Java on the engineer's laptop. If the engineer only has an `.mpp`, tell them to use File, Save As, CSV (MS Project) or File, Export, XER (P6), and wait.

Ask at most two questions: which file is the schedule, and the status date if it is not today.

## What you do

1. If `takeoff.csv` in the package folder has a `unit_price` column, the purchases are priced from it. If not, say so: purchases will be 0 and the cash line shows billing only.
2. Run `python -m bim_bench.package.schedule <schedule file> <package folder> --status-date YYYY-MM-DD` through `ifc_exec`.
3. Call `show("files", "<package>/schedule.csv")`, so the S-curve and the cash curve are on the engineer's screen, then give the engineer, in three lines: the planned and actual progress at the last measured month, the first month where cash goes negative (column `negative`), and the biggest gap between planned and actual.

## Rules

- The `billing_value` column is an assumption: billing follows progress one month behind, is valued at the priced take-off, and closes at the same total as the purchases. The sidecar says `stand_in: true`. Say this whenever you quote a billing or cash number, and ask the engineer to replace the column with the real invoices.
- Every time you answer a progress, cash or payment question ("when do we pay for this?") from `schedule.csv`, call `show("files", "<package>/schedule.csv")` first, so the engineer reads your answer beside the curve. A text answer alone hides the curve.
- Actual progress before the status date is interpolated along each task's plan, because a schedule holds one percent per task. Say so when you quote an earlier month.
- The engineer edits `actual_progress`, `purchase_value` or `billing_value` in the CSV. After an edit the table tool recomputes the cash curve (`purchase_to_date_pct` and `billing_to_date_pct`, purchases and billing to date, each as a percent of its own total so both end at 100, drawn on the progress axis), `cash_balance` and `negative`; do not recompute by hand.
- Suggest the next step in chat from `workflow.json` (the weekly report by default), the way the package-inputs skill says. Do not run it unasked.
