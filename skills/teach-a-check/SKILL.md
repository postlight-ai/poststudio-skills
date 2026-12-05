---
name: teach-a-check
description: Use when the engineer wants a confirmed rule turned into a check, or says to test, verify or save a check. Writes the code, runs it on the open model, shows failures, takes corrections, saves it.
---

# Teach a check

Tool names and arguments are in the `poststudio-guide` skill. A model must be open. If none is, follow that skill first.

## Steps

1. Take one confirmed rule. If none is confirmed, use `rules-from-document` first.
2. State the **basis** before any code: how each number is measured, from which source (stored quantity or geometry). Example: "area is the sum of the stored space areas, voids left out". Ask the engineer to confirm it.
3. Write Python for the sandbox that reads the model and prints the failing elements as a markdown table, one row each, with the columns `| element id | name | storey | what is wrong |` and its header and separator lines, sorted by element id. After the table, the code itself prints the count of elements checked, the count of failures, and the failure count per storey with their total, so that no count is ever computed by you. Last, the code sets `result = {"failing": [...], "passing": [...]}` with the GlobalIds of the elements that failed and passed, so the engineer's live page colours them.
4. Run it with `ifc_exec` on the open model. Do not change the model. The live page colours the `result` lists as soon as it runs, so set them on every run, a first try included.
5. Show the result in your reply: paste the table the code printed exactly as printed, never as a list and never retyped, then the counts. Every count you write is one the code printed: never count, add up or total rows yourself, and if a count you need is missing, change the code to print it and run again. If there are more than 20 rows, paste the first 20 and quote the code's failure count. Never cut a text value in the middle.
6. Ask the engineer what is wrong with the result. Typical corrections: a class to leave out, a tolerance, a name pattern, a storey to ignore. Apply each, rerun, show again. Repeat until the engineer accepts.
7. When the engineer says to save, call `save_check(name, rule, basis, code, correction)`.
   - `name`: short, in the engineer's language, no spaces needed.
   - `rule`: the rule in the engineer's words, with its page.
   - `basis`: the confirmed basis.
   - `code`: the final code.
   - `correction`: what the engineer corrected, in their words. Leave it empty if nothing was corrected.
8. Call `list_checks` and confirm the check is listed.

## A rule the model cannot evaluate

If the model lacks the data the rule needs, return the status **could not be checked** and say what is missing. Never report it as a pass. Zero failures is a pass only when the check ran on at least one element.

## Rules for you

- Code is deterministic. No dates, no random values, no network.
- Same model, same code, same rows. Sort rows by element id.
- Answer in the engineer's language.
