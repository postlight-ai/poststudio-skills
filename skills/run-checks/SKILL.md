---
name: run-checks
description: Use when the engineer asks to run saved checks, apply the office checks to a model, or compare models. Lists stored checks and runs them on the open model, in the engineer's language.
---

# Run checks

Tool names and arguments are in the `poststudio-guide` skill.

## Steps

1. Call `list_checks`. Show the names with their rules.
2. Ask which checks to run, or run all if the engineer says so.
3. Open the model with `open_model(name)`. If it is not uploaded yet, follow `poststudio-guide`.
4. For each check call `run_check(name)` on the open model.
5. Show per check: name, rule, basis, counts (checked, failed, per storey), and the failing-rows table exactly as the check printed it, never as a list and never retyped. If an older check prints rows that are not a table, say so and offer to save a new version that prints one. Every count in the reply is copied from the check's printed output, never counted or added up by you.
6. A check that could not be evaluated is shown as **could not be checked**, with the reason. It is never counted as a pass.
7. Finish with one summary line per check: passed, failed or could not be checked.

## Rules for you

- Do not edit the stored code. If the engineer wants it changed, use `teach-a-check` and save over the name.
- The same check on the same model gives the same rows. If two runs differ, say so and report both. Do not choose one silently.
- Another engineer's check can be run but not overwritten. If a save is refused, say so and propose a new name.
- Answer in the engineer's language. Keep the stored rule text as saved, and translate it beside it if the engineer asks.
- To compare two models, run the same checks on each and show the counts side by side.
- Offer the `report` skill at the end.
