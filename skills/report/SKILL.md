---
name: report
description: Use when the engineer asks for a report, rapport, PDF or summary of the checks run on a model, or for any page they will read or print. Writes one self-contained HTML page in the broadsheet-audit design, and a PDF printed from that page when they ask for a PDF. French by default.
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

Text and tables only. No drawings, no images.

## How to write it

- Language: French by default. Use the engineer's language if they wrote in another one.
- Short sentences. Write the date as it is today. Do not guess it.
- Never cut a text value to fit. If a cell is long, let it wrap.
- Put a "could not be checked" check in its own row with the reason. Do not mix it with passes.

## The page

Read `broadsheet-audit/design.md` in this skill's folder in full, then build the page from `broadsheet-audit/example.html`: copy its `<style>` block and its structure, and replace the example's content with the report's.

- One `.html` file, everything inline. No web fonts, no remote scripts or stylesheets, no images. The page opens offline.
- The first line inside `<style>` is `/* design: broadsheet-audit (https://github.com/arterialist/design-specs) */`.
- Set `<html lang>` to the report's language.
- Map the content onto the example's parts:
  - `h1` the title; `p.meta` the model name, date and scope; `nav` one link per check.
  - `.strip` the counts: checks run, passed, failed, could not be checked, elements checked, elements failed.
  - `.legend` the two status fills used.
  - one `h2` per check, a `table.kv` for rule, page, basis and corrections, then the failing-elements table (element id, name, storey, what is wrong) inside a `div.tw`.
  - result cells: `.cell-ok` passed, `.cell-gap` failed, `.cell-part` could not be checked. Numbers in `td.n`.
  - a long failing list goes in `<details>` under its counts.
  - the sources table, then the closing line.
- Leave out the example's waterfall, timeline matrix, decision blocks, action bar and its `<script>`: a report is read, not answered.
- Follow the spec's Do's and Don'ts: no em dashes, no introductory paragraph that restates a table, no colour outside status cells.
- Add one print rule so wide tables are not cut on paper: `@media print { .tw { overflow: visible; } nav { display: none; } }`.

Save it in the engineer's project folder as `rapport-<model>-<YYYY-MM-DD>.html` (`report-` in English), and tell them the path.

## PDF, when asked

Print the same page; do not write a second document. With a Chrome, Edge or Chromium on the machine:

```
<browser> --headless --disable-gpu --no-pdf-header-footer --print-to-pdf=<same name>.pdf <page>.html
```

Without one, do not install anything for it. Open the page and tell the engineer to print it with "Save as PDF". If you cannot reach the file, paste the full report text in the chat.

Do not change the model for the report.

The files in `broadsheet-audit/` are copied verbatim from github.com/arterialist/design-specs (commit bc92991, `designs/broadsheet-audit`) under the MIT license in `broadsheet-audit/LICENSE`. `design.md` names a `preview.png` that is not copied.
