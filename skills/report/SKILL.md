---
name: report
description: Use when the engineer asks for a report, rapport, PDF or summary of the checks run on a model, or for any page they will read or print. Says what a report holds; the write_report tool writes it, as one HTML page with pictures and a PDF when asked. French by default.
---

# Report

Tool names are in the `poststudio-guide` skill.

## Content

Gather the results of this conversation. If a check was not run in this conversation, run it with `run_check(name)` first. Do not copy numbers from memory.

The report holds:

1. Title, model name, date.
2. The list of checks run, with the result of each: passed, failed, could not be checked.
3. Per check:
   - the rule and its page, in the engineer's words
   - the basis: how each number is measured and from which source
   - what failed: a table with element id, name, storey, what is wrong
   - counts: elements checked, failed
   - the engineer's corrections, in their words
4. The sources cited: each document and page a rule comes from.
5. A closing line: sessions are recorded on the Poststudio server.

## How to write it

- Call `write_report`. Never write the HTML yourself, and do not print a page with a browser yourself: the tool owns the design and the PDF.
- Language: French by default. Use the engineer's language if they wrote in another one, and pass it as `language`.
- Short sentences.
- Never cut a text value to fit. The page wraps it.
- Put a "could not be checked" check in its own row with the reason. Do not mix it with passes.

## Mapping the content

- `model` the model name; `title` the title; `meta` the model name, date and scope.
- `figures` the counts: checks run, passed, failed, could not be checked, elements checked, elements failed.
- One section per check: a table without header for rule, page, basis and corrections, then the failing-elements table (element id, name, storey, what is wrong).
- Result cells: `{"text": ..., "status": "ok"}` passed, `"gap"` failed, `"part"` could not be checked.
- A last section for the sources table; the closing line goes in `closing`.
- No em dashes, no introductory paragraph that restates a table.

## Pictures

Add one where it shows what a sentence cannot: where the failing elements are, or how one looks. Pass `{"caption": ..., "render": {"view": "plan", "storey": ..., "highlight": [ids]}}` for a view of the open model, or `{"caption": ..., "file": path}` for a PNG or JPEG the engineer gave you. A picture holds at most 8 MB.

## PDF, when asked

Pass `pdf=true`. When the answer says no browser printed it, tell the engineer the page's path and to print it with "Save as PDF". Do not install anything for it.

Tell the engineer the path the tool returns. Do not change the model for the report.
