---
name: package-inputs
description: Use when a package step needs a file the project has not given yet (the DQE workbook, the schedule, the RFI list, the stock export, the IPPI and IFS scores), when the engineer drops one of those files, when asked to run the whole package chain, or before quoting any number from a package step. Says which inputs are real and which are stand-ins, records a real file with inputs.put, and reruns the steps it puts out of date once the engineer says yes.
---

# Package inputs (real files and stand-ins)

The engineer works one package in `<project folder>/package/<package-slug>/`. Some files a step reads come from the project, not from a step. When the project has not given one yet, Poststudio invents a labelled stand-in so every step still runs, and replaces it the moment the real file arrives.

## The inputs

`inputs.json` in the package folder lists each input with its `path`, its `kind` (`real` or `stand-in`), its sha256 and the steps that read it.

| Input | Read by | Stand-in |
|---|---|---|
| `dqe` | takeoff | `dqe-standin.xlsx`: the take-off's lines in the French DQE layout, quantities deliberately off on some lines, unit prices assumed |
| `schedule` | schedule | `schedule-standin.csv`: supply, surface preparation, membrane, protection and tests over about six months |
| `rfis` | constraints | `items.csv` from the project listing stays real; with no listing, `rfis-standin.csv` invents dates only |
| `stock_export` | stock | `sage-stock-standin.csv`: the stock step's own invented export, fictional projects |
| `scores` | report | none on disk: the report invents four weeks itself when `scores.csv` is absent |

Every stand-in carries this label in the file itself: "STAND-IN: invented by Poststudio until the real file arrives". The step built on it has `stand_in: true` and `stand_in_inputs` in its sidecar.

## Running the chain

Run `python -m bim_bench.package.run <package folder> --stand-ins` through `ifc_exec`. It runs the steps in the order `workflow.json` gives (audit, takeoff, codes, stock, schedule, constraints and report by default), reruns only the steps that are out of date, and prints one line per step: `ran`, `skipped (up to date)`, or `not run` with what it needs. It also prints `stand-in used:` with the inputs that are invented. Without `--stand-ins` a missing input is named, not invented. `--from STEP` reruns that step and every step after it.

The models are the IFC files in the project folder unless the engineer names others: then pass exactly those, `--models A.ifc B.ifc`, and never the ones an earlier run recorded. A step made from other models reruns. Audit needs its IDS file and takeoff its mapping once; if the runner says `not run: needs the models`, run that step's own skill first.

## The next step

`workflow.json` in the package folder lists the package's steps in order, each with its `id`, its `title`, the file it `makes`, the `skill` that makes it and what it `reads`. The runner writes the default seven steps there when the folder has none. If the runner stops with `workflow.json is malformed`, tell the engineer what the message says and leave their file as it is.

After a step is made, after an edit to a step's file, and when the engineer asks what is next, read `workflow.json` and the out-of-date marks: `inputs.out_of_date(Path("<package folder>"), "<step>")` through `ifc_exec` names the files that changed since that step was made, or says "made by an older Poststudio; rerun to update" when code since fixed made it. The next step is the first one in order whose `makes` file is missing or out of date. Suggest it in chat in one line, with the inputs it would use that are still stand-ins, and act only when the engineer says yes. Make one suggestion at a time.

## Saying what is invented

Whenever you quote a number from a step whose sidecar has `stand_in: true`, say in the same sentence that it rests on a stand-in and name which one: "the DQE gap of 11% is against a stand-in DQE". Never present a stand-in quantity, price, date, percent or score as the project's. Never write a stand-in into a real file, and never invent an RFI's text, party or reply.

## When the engineer drops a real file

1. Ask, if it is not obvious, which input it is. That is the one question you may ask.
2. Record it: `inputs.put(Path("<package folder>"), "<input>", Path("<file>"))` from `bim_bench.package.inputs`, through `ifc_exec`. It returns the steps now out of date, the ones that read the file and the ones after them.
3. Tell the engineer which steps went out of date, and offer to rerun them with `python -m bim_bench.package.run <package folder>`. Do not rerun until the engineer says yes.
4. After the rerun, say which numbers changed and which inputs are still stand-ins.
