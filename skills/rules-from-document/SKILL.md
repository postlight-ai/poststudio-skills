---
name: rules-from-document
description: Use when the engineer drops a rule document (BIM execution plan, naming rule, convention BIM, cahier des charges). Lists each rule with its page and marks which a model can be tested for.
---

# Rules from a document

Tool names and arguments are in the `poststudio-guide` skill.

## Steps

1. Read the whole document. If it is long, read it page by page. Do not skip annexes and tables.
2. Extract each rule as one line. A rule is a requirement that something must or must not be so. Skip background text.
3. For each rule record:
   - a number
   - the rule in the document's own words, translated only if the engineer asks
   - the page or section where it appears
   - a mark: **testable** or **not testable on a model**
   - for a testable rule, what in the IFC file it would read, such as class, name, property set, storey or geometry
   - for a rule not testable, the reason in a few words, for example "depends on a drawing sheet" or "a process rule"
4. If a rule is vague, mark it **testable only if clarified** and write the question that would settle it. Do not guess a threshold.
5. Show the numbered list as a table. Ask the engineer to correct it: wrong marks, missed rules, wrong pages.
6. Apply the corrections. Show the list again. Stop when the engineer confirms.

## Rules for you

- Never invent a rule or a page number. If a page is unclear, write "page unclear".
- Do not look at the model in this step. Marking a rule testable is a claim about the document and the IFC format, not a result.
- The confirmed list is the input of `teach-a-check`. Offer the next step: "Which rule do you want to turn into a check?"
- Answer in the engineer's language. Keep the document's term for each rule.
