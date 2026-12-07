---
name: package-audit
description: Use when a package engineer asks to audit the models of a package, list objects with no type or material, find duplicates or naming faults, check FireRating on doors and windows, or start step 1 of package management. Runs the default audit rules on every model of the package and writes audit.csv and audit.json, faults ranked critical, major or minor.
---

# Package audit (step 1)

Tool names are in the `poststudio-guide` skill.

## What you run

The rules are `default-audit.ids` beside this file, an IDS 1.0 document. Each specification's `identifier` is its severity: `critical`, `major` or `minor`. The audit adds three rules IDS cannot state: a missing type (major), a GlobalId used twice (critical) and the same name on two elements of one class (minor).

1. The models are the IFC files in the project folder, or the ones the engineer names; never reuse the paths an earlier `audit.json` recorded. Every model of the package is audited together, one discipline per model.
2. Ask the one question you may ask: does the project have an EIR or naming convention to use instead of the defaults? If yes, copy `default-audit.ids` to the package folder as `audit.ids`, edit the pattern or severity the engineer gives you there, and show the engineer the edited specification before running. Never invent a convention.
3. Run, with the wheel URL from this plugin's `.mcp.json`:
   ```
   uv run --python 3.13 --with "poststudio @ <wheel URL>" python -m bim_bench.package.audit \
       --ids <audit.ids or default-audit.ids> --out <project folder>/package/<package> <model files>
   ```
   It prints the total and the count per severity, and writes `audit.csv` (model, element_id, class, storey, rule, severity) and `audit.json`.
4. Report the printed counts exactly, then the counts per model and severity from `audit.csv`. Never count by hand.
5. Suggest the next step in one line from `workflow.json` (the take-off against the DQE, `package-takeoff`, by default), the way the package-inputs skill says. Do not run it unasked.

## Rules for you

- The engineer decides whether a missing object is an omission or an option, and what goes to the BIM manager as an RFI. You list; you do not judge.
- A model that fails to open is reported as **not audited** with the error, never as clean.
- Do not edit a model to clear a fault unless the engineer asks for that fault on that element.
- Answer in the engineer's language; keep rule names as written in the IDS.
