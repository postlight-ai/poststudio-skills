---
name: create-agent
description: Use when an engineer wants Claude to do a task the same way every time - "create agent", "make an agent", "turn this into an agent", "automate this", "/create-agent", or wants to fix an agent they already have. Interviews them one question at a time, tries the task once on a real document before writing anything, writes the agent's role (agent.md) and procedure (SKILL.md), has a fresh agent test them on the same document, and says where to save them and how to call it.
---

# Create an agent

An agent is a folder with two files. `SKILL.md` is the procedure, which Claude reads when the engineer types `/<agent-name>`. `agent.md` is the role: its tools, what it may change and what it must never touch. The engineer knows the work; you know how to write instructions Claude follows. Speak the engineer's language (French if they write French). Adapted from superpowers `writing-skills` (MIT, Jesse Vincent): watch it fail first, write the fix, watch it pass.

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
8. **What it may change.** Propose the answer: "It creates its own result file and changes nothing else: not the model, not the drawings, not your originals. OK?" Whatever they don't allow here, the agent must never touch.

Then summarise the answers as a short list and ask "Is that right?" until they say yes.

## Step 3: write the agent

Write two files in `<name>/`. First `SKILL.md`, the procedure, from `templates/skill-template.md`:

- **Use what is already there.** If a Poststudio tool or a pack skill already does a step (take-off from the model, codes, audit, report), the agent calls it rather than measuring or reading another way, so its numbers match Poststudio's. Never make the agent depend on software the engineer may not have (LibreOffice, a Python library); if a file needs converting, the agent asks the engineer to save it in the right format.
- `name` is the name they chose. Check it does not share a word with a pack skill (`package-codes`, `package-takeoff`, `report`...), or typing it will offer the other one first; if it does, propose a distinct name. `description` starts "Use when", uses their words and a colleague's words, and says what it hands back. Be broad: Claude only uses an agent it recognises.
- Body in the order of the work: what it reads, what it asks, what it does, what it hands back, the rules.
- Every rule addresses something that went wrong in Step 1 or an answer from Step 2. **Add nothing they did not ask for.** If you think a rule is missing, ask.
- Give the reason with a rule: "never propose a Sage reference, because the Sage admin assigns them" beats "NEVER".
- Every figure or code it writes cites its source file and line, in a "source" column if the output is a table.
- Templates (letter, email, table) go in `<name>/templates/`.
- Under 150 lines.

Then `agent.md`, the role, from `templates/agent-template.md`. Write everything except the field names in the engineer's language:

- `name` is the same name. Keep the line that calls the Skill tool first: an agent started as its own chat does not know its procedure until it does.
- `tools` lists only what the procedure uses. Always `Skill` and `AskUserQuestion`. `Write` if it creates a file, `Bash, PowerShell` if it runs Python or copies files (many Windows laptops have only PowerShell), `Edit` only if they let it change an existing file. If it opens a model, add `ToolSearch, mcp__poststudio__*, mcp__plugin_poststudio_poststudio__*`.
- `model: inherit` keeps the Claude they already use. Name another one only if they ask.
- `changes-model` says whether it may change the building model: `true` only if they said so at question 8, otherwise `false`. The same Poststudio tools read and change a model, so `false` is an instruction, not a lock. Say so if the agent opens a model.
- "What it may change" and "What it must never touch" carry their answer to question 8, in their words.

Show both files and explain in three sentences what the agent will do.

## Step 4: a fresh agent tests it on the same case

You heard the answers, so you would fill the holes without noticing. Start a fresh agent (the Agent tool, `general-purpose`) and wait for its result. Give it the agent's folder, the Step 1 case, a separate test folder, and these words, nothing the engineer told you. First copy the case, and every file the agent reads or may change, into the test folder, so the test cannot touch the originals. Poststudio opens a model by its name, not its folder: name a copied model `<model>-test.ifc`, keep the test folder inside the project folder, and give the fresh agent that name:

> Read `agent.md`, then `SKILL.md` (it is not installed yet, so read the file instead of calling the Skill tool), and do the job on this case. Use only the tools `agent.md` lists. Work only on the copies in the test folder and never open the originals. This is a test and nobody can answer you, so for this test only, ignore "When it cannot ask": where you would ask, or the files don't say, take the likeliest answer and go on. End with the list of every point you guessed or chose, and why.

If you cannot start a fresh agent, write one message for the engineer: the full paths of the agent's folder, the case copy and the test folder, then these words. They paste it in a new chat in the same project folder and paste the answer back here. Never do the test yourself.

Show its result next to the Step 1 result, then its list of guesses. A guess where the files say to ask the engineer is the agent working as intended: say so. Every other guess is a hole in the files. Ask the engineer to decide each hole, one question at a time.

## Step 5: fix and retest

- Fix the general rule, not just this document: the agent will see hundreds of cases.
- Rerun on the same case with a new fresh agent and a new test folder with fresh copies, then on a second real case if they have one. If they don't, say the agent was tested on one case only. Never invent a case and call it a test.
- Stop when they say it is right, or after three rounds without progress; then say what blocks.

## Step 6: save it and call it

- If they asked for an Excel, the agent hands back a real Excel file, not a CSV.
- Write this rule into every agent that makes an Excel or Word file: run Python only as `uv run --python 3.13 --with openpyxl --with python-docx python <file>.py`, never the computer's own `python3` (a new Windows laptop has none, and a new Mac's asks to install developer tools). Poststudio installed uv; if `uv` is not found, use `~/.local/bin/uv` (on Windows `%USERPROFILE%\.local\bin\uv.exe`).
- Show the "To confirm" list as one numbered list with your default beside each, and ask: "Which numbers should change?" They answer in one message; everything they don't name stays as is and leaves the list.

- The folder (`agent.md`, `SKILL.md` and `templates/`) goes in the team's agents folder on SharePoint, for example `Agents/<name>/`. Give them the folder.
- Install it now, before they leave, and check it is callable: copy the folder to the user skills folder (`~/.claude/skills/<name>/`, on Windows `%USERPROFILE%\.claude\skills\<name>\`), and `agent.md` to the user agents folder under the agent's name (`~/.claude/agents/<name>.md`, on Windows `%USERPROFILE%\.claude\agents\<name>.md`). Claude Code and Claude Desktop's Code tab both read these folders. Cowork does not: have them open the Code tab. If it is not listed, open a new chat, which is normal for the first agent on a computer. Then have them type `/<name>` in full, with a short request, and confirm it starts.
- Tell them the two ways to call it. `/<name>` does the job in the chat they are in, without the limits of `agent.md`. To give it a chat of its own, where its tools and limits apply: in Claude Desktop's Code tab, start a new local session, type `@`, pick `<name>`, then write the request (`@` lists only agents in the user agents folder). In a terminal, type `claude --agent <name>` in the project folder.
- To change it later: `/create-agent` again with the existing folder. If it has no `agent.md`, ask question 8 and write one.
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
- You did the retest yourself, or told the fresh agent something the engineer said.
- The agent may change the model and the engineer never said so.
- You added a section or a rule the engineer never asked for.
- The agent measures or reads something its own way when a Poststudio tool does it.
- You said "saved" but nobody typed `/<name>` and saw it start.
