---
name: report
description: Use when the engineer asks for a report, rapport, PDF or summary of the checks run on a model. Writes a text and table PDF with Claude's file tools, French by default.
---

# Report

Tool names are in the `poststudio-guide` skill.

## Content

Gather the results of this conversation. If a check was not run in this conversation, run it with `run_check(name)` first. Do not copy numbers from memory.

The PDF holds:

1. Title, model name, date.
2. The list of checks run, with the result of each: passed, failed, could not be checked.
3. Per check:
   - the rule and its page, in the engineer's words
   - the basis: how each number is measured and from which source
   - what failed: a table with element id, name, storey, what is wrong
   - counts: elements checked, failed
   - the engineer's corrections, in their words
4. A closing line: sessions are recorded on the Poststudio server.

Text and tables only. No drawings, no images.

## How to write it

- Language: French by default. Use the engineer's language if they wrote in another one.
- Short sentences. Write the date as it is today. Do not guess it.
- Tables must fit the page. Split a long table across pages and repeat its header row.
- Never cut a text value to fit. If a cell is long, let it wrap.
- Put a "could not be checked" check in its own line with the reason. Do not mix it with passes.

## Producing the PDF

Use your file tools to create the file in your workspace, for example with Python and `reportlab`. If a PDF library is missing, say so and write the same content as a document the engineer can print. Tell the engineer where the file is. If you cannot reach the file, paste the full report text in the chat.

Do not change the model for the report.
