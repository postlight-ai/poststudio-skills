---
name: package-codes
description: Use when the package engineer asks to code a package, propose OmniClass or Table 23 codes, prepare the Sage codification list, or says "codification", "codes article" or "step 3". Writes codes.csv and codes.json in the package folder, one OmniClass product and a stand-in article code per line.
---

# Package codes (agent #03)

Folder: `<project folder>/package/<package-slug>/`. The command ships with the OmniClass Table 23
codes this pack uses (`omniclass-23.csv`) and the Uniformat to OmniClass crosswalk per package
(`uniformat-to-omniclass-23.csv`), and reads them without being told where they are.

## What you do

1. If `takeoff.csv` is in the folder, code its lines. Otherwise code the model: pass every IFC file
   of the project with `--ifc`. One line per element type, so a line reads like a BoQ item.

   ```
   python -m bim_bench.package.codes <folder> --package <package-slug> \
     (--takeoff <folder>/takeoff.csv | --ifc A.ifc --ifc B.ifc) [--classes IfcSlab,IfcWall]
   ```

2. Tell the engineer the coverage printed (lines and elements coded) and list the unmapped lines
   from `codes.json` with their reason. An unmapped line stays empty: it is the engineer's call.
3. Suggest the stock check (`package-stock`) as the next step.

How a code is found, in this order: an OmniClass reference already in the model; the Uniformat code
from the take-off, from a Uniformat reference or Assembly Code in the model, or from the IFC class
and predefined type (`how_assigned` says which); then the package's row in the crosswalk.

## Questions you may ask

- If the client's own Table 23 exists (a `code,title` CSV), use it with `--table` instead of the
  shipped one. Ask once where it is if the engineer mentions it.
- When a line could take two codes, show both and ask which one. Never pick for them.

## Never

- Never invent an OmniClass code or title. A code must be in the table you pass; the pack carries
  only the codes its crosswalk uses, because OmniClass is CSI's copyright and needs their licence.
- `article_code` is invented (`ART-<omniclass>-<n>`) until the client sends their Sage article
  codes. Say "stand-in" every time you show it. `codes.json` carries `stand_in: true`.
- Never update Sage. The engineer exports the list and enters it.

## Writing codes into the model

Only when the engineer asks: inside `ifc_exec`, read `codes.csv` into a list of dicts, then
`from bim_bench.package.codes import write_back; print(write_back(ifc, rows)); print(commit())`.
It attaches an OmniClass IfcClassificationReference to each line's elements.

## After an edit

When the engineer changes a line's `omniclass`, `recompute(rows)` renumbers the article codes.

When this step is made, suggest the next one from `workflow.json` the way the package-inputs skill says, and act only on a yes.
