---
name: package-takeoff
description: Use when a package engineer asks for quantities from the model, a take-off, a comparison with the BoQ or DQE, or step 2 of package management. Measures each DQE line in the models, from quantity sets or geometry, and writes takeoff.csv and takeoff.json with the gap to the DQE, lines over 5% flagged.
---

# Package take-off against the DQE (step 2)

Tool names are in the `poststudio-guide` skill.

## Steps

1. Ask for the DQE workbook (.xlsx) if you do not have it, and the one measurement question you may ask, for waterproofing: **roof only, or wet-room floors and turn-ups as well?** Write the answer word for word; it goes into `--assume`.
2. Propose the mapping: `<project folder>/package/<package>/mapping.csv` with the columns `line,description,unit,measure,filter`, one row per DQE line you can find in the models.
   - `line`, `description` and `unit` are copied from the DQE.
   - `measure` is `area`, `volume`, `perimeter` or `count`, from the unit: m2 is area, m3 volume, ml or m perimeter, u or ens count.
   - `filter` is an IfcOpenShell selector query, for example `IfcSlab, PredefinedType=ROOF` or `IfcSlab, Name=/.*Toiture.*/`. Look at the model first (`bim inventory`, `ifc_exec`) and use classes, predefined types, names or storeys that exist in it.
   - Leave out a line no element answers; the take-off marks it **missing in model**.
3. Show the mapping as a table and wait for the engineer to confirm or edit it. Do not run before that.
4. Run, with the wheel URL from this plugin's `.mcp.json`:
   ```
   uv run --python 3.13 --with "poststudio @ <wheel URL>" python -m bim_bench.package.takeoff \
       --mapping <mapping.csv> --dqe <dqe.xlsx> --assume "<the engineer's answer>" \
       --out <project folder>/package/<package> <model files>
   ```
   Add `--sheet <name>` when the DQE is not on the first sheet.
5. Report the printed line and flag counts, then every flagged line with its model quantity, DQE quantity, gap and `how_measured` (quantity set, geometry or count). Copy numbers from `takeoff.csv`; never compute them yourself.
6. Suggest the next step in one line from `workflow.json` (OmniClass codes, `package-codes`, by default), the way the package-inputs skill says. Do not run it unasked.

## Rules for you

- Never invent a DQE quantity, price or line. A line not in the DQE stays **missing in DQE**.
- Areas from geometry are the upward faces of each element; say so when the DQE measures on plan.
- The engineer decides whether a gap is a BoQ error or a legitimate variation. You show it.
- When the engineer edits a quantity in the table, the gap and flag follow; do not rerun unless the mapping or a model changed.
