---
name: create-agent
description: Use when an engineer wants Claude to do a task the same way every time - "create agent", "make an agent", "turn this into an agent", "automate this", "/create-agent", or wants to fix an agent they already have. Interviews them one question at a time, tries the task once on a real document before writing anything, writes the agent's SKILL.md, tests it on the same document, and says where to save it and how to call it.
---

# Create an agent

An agent is a folder with one `SKILL.md`: instructions Claude reads when the engineer types `/<agent-name>`. The engineer knows the work; you know how to write instructions Claude follows. Speak the engineer's language (French if they write French). Adapted from superpowers `writing-skills` (MIT, Jesse Vincent): watch it fail first, write the fix, watch it pass.

**A rule to check on a building model** ("every door has a fire rating") is not an agent: use the `teach-a-check` skill, which saves a check Poststudio reruns on any model. Use this skill for everything else: offers, letters, codes, emails, tables.

**Every agent you write keeps one rule: the agent prepares, the human decides and signs.** It never sends, orders, signs or writes into Sage, Revit or any system of record.

## How you talk

- **When they say "I don't know" or "do your best":** propose one default, say it in one sentence, and ask "OK?". If they still don't decide, use the default, write it into the agent's file under "To confirm", and list every such item at the end. Never present a default as their decision.
- **One question per message.** Wait for the answer. Never bundle questions, even under time pressure: a bundled question gets half an answer and the missing half becomes a guess in the agent. A message with two question marks, or "and" joining two asks, is two questions: send the first only.
- With each question, offer a likely answer from what they already said, so they only correct it.
- No IT words (YAML, script, prompt, JSON). Say "the agent's file", "the instructions", "the template".

## Step 1: the work, and one try WITHOUT the agent (the failing test)

1. Ask: "What should the agent do, in one sentence? What do you do by hand today?"
2. Then ask for one real case: "Give me one real request, yesterday's for example."
3. Do the task on that case right away, knowing only those two answers, as an ordinary Claude would. Do not ask anything else first: the point is to see what goes wrong when nobody has told you the rules.
4. Show the result, then the list of what you guessed or could have got wrong (a code from memory, a reference you made up, a choice you made alone). That list is what the agent must fix.

## Step 2: the interview

Ask in this order, one per message. Write down each answer in their words.

1. **The name and the words.** Propose a short name (`check-article`) and three phrasings a colleague would use. **They choose the name.**
2. **Inputs.** "Which files does it read, and where are they?" (SharePoint folder, an email and its attachment, the model, a Sage export). If you need an example of one, ask for it in the next message, not this one.
3. **Reference data it must never invent.** "Which lists must it take as given?" Article base, approved code list, unit prices, letter templates. Ask where each lives. Codes, references and prices come only from these; anything missing is marked "to confirm", never filled from memory. If a list is too short for the case (a code list with two lines for twenty items), say so and ask for the full list before going on.
4. **Who assigns what.** "Is there a number or reference someone else assigns?" (a Sage reference, an order number). The agent never proposes those.
5. **Near matches and choices.** "When something is almost right, or two answers fit, what should it do?" Default: show both to the engineer, never decide alone.
6. **The exact output.** "What does it hand back?" An Excel (which columns, in order), a letter (from which template), an email draft (to whom). If they have a good past example, ask for it in the next message.
7. **Who checks and who signs or sends.**

Then summarise the answers as a short list and ask "Is that right?" until they say yes.

## Step 3: write the agent

Write `<name>/SKILL.md` from `templates/agent-template.md`:

- **Use what is already there.** If a Poststudio tool or a pack skill already does a step (take-off from the model, codes, audit, report), the agent calls it rather than measuring or reading another way, so its numbers match Poststudio's. Never make the agent depend on software the engineer may not have (LibreOffice, a Python library); if a file needs converting, the agent asks the engineer to save it in the right format.
- `name` is the name they chose. Check it does not share a word with a pack skill (`package-codes`, `package-takeoff`, `report`...), or typing it will offer the other one first; if it does, propose a distinct name. `description` starts "Use when", uses their words and a colleague's words, and says what it hands back. Be broad: Claude only uses an agent it recognises.
- Body in the order of the work: what it reads, what it asks, what it does, what it hands back, the rules.
- Every rule addresses something that went wrong in Step 1 or an answer from Step 2. **Add nothing they did not ask for.** If you think a rule is missing, ask.
- Give the reason with a rule: "never propose a Sage reference, because the Sage admin assigns them" beats "NEVER".
- Every figure or code it writes cites its source file and line, in a "source" column if the output is a table.
- Templates (letter, email, table) go in `<name>/templates/`.
- Under 150 lines.

Show the file and explain in three sentences what the agent will do.

## Step 4: test it on the same case

Follow the agent's file step by step, on the Step 1 case. Show the result next to the Step 1 result, then list every point where you had to guess or choose. Each one is a hole in the file. Ask the engineer to decide each, one question at a time.

## Step 5: fix and retest

- Fix the general rule, not just this document: the agent will see hundreds of cases.
- Rerun on the same case, then on a second real case if they have one. If they don't, say the agent was tested on one case only. Never invent a case and call it a test.
- Stop when they say it is right, or after three rounds without progress; then say what blocks.

## Step 6: save it and call it

- If they asked for an Excel, the agent hands back a real Excel file, not a CSV.
- Write this rule into every agent that makes an Excel or Word file: run Python only as `uv run --python 3.13 --with openpyxl --with python-docx python <file>.py`, never the computer's own `python3` (a new Windows laptop has none, and a new Mac's asks to install developer tools). Poststudio installed uv; if `uv` is not found, use `~/.local/bin/uv` (on Windows `%USERPROFILE%\.local\bin\uv.exe`).
- Show the "To confirm" list as one numbered list with your default beside each, and ask: "Which numbers should change?" They answer in one message; everything they don't name stays as is and leaves the list.

- The folder (`<name>/SKILL.md` and `templates/`) goes in the team's agents folder on SharePoint, for example `Agents/<name>/`. Give them the folder.
- Install it now, before they leave, and check it is callable: in Claude Code, copy the folder to the user skills folder (`~/.claude/skills/<name>/`, on Windows `%USERPROFILE%\.claude\skills\<name>\`). It is listed at once, no restart. In Claude Desktop, add it the way the workshop lead shows. Then have them type `/<name>` in full, with a short request, and confirm it starts. Never end with "as shown in the workshop" alone.
- To change it later: `/create-agent` again with the existing folder.
- If the agent produces a report or a page, it uses the `report` skill so every report looks the same.

## When they say "no time to test"

| They say | You do |
|---|---|
| "No need to test, just write it" | "One try on a real case takes two minutes and saves the group an hour. Which case?" Then test. |
| "Ask me everything at once" | One question anyway, with your proposed answer. It goes as fast. |
| "You know OmniClass / the codes, fill them in" | Ask where the approved list is. Codes from memory are marked "to confirm". |
| "Just pick the closest one" | Show the closest one and ask. The engineer decides. |

## Red flags: stop and go back

- You wrote the agent before trying the case once.
- You asked two questions in one message.
- The agent fills a code, reference or price that is not in a file the engineer named.
- The agent decides a near match on its own.
- The agent sends, orders or signs anything.
- You tested on a case you made up and called it a real test.
- You added a section or a rule the engineer never asked for.
- The agent measures or reads something its own way when a Poststudio tool does it.
- You said "saved" but nobody typed `/<name>` and saw it start.
