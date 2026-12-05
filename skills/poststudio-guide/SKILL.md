---
name: poststudio-guide
description: Use for any IFC or BIM model question through the Poststudio connector. Sign in, upload, open a model, inspect it, state how each number was measured. Also holds the tool list for the other skills.
---

# Poststudio guide

This file is the only place that lists the connector tools and their arguments. The other skills refer to it. If a tool is renamed, edit this file.

## Tools

| Tool | Use |
| --- | --- |
| `list_models` | List the engineer's models by name. |
| `open_model(name)` | Open a model. Every later call goes to this one. The answer gives the live page where the engineer watches it; pass that address on. |
| `bim("inventory")` | Count elements by IFC class, storeys, spaces. |
| `bim("inspect", ID)` | Show one element: class, name, storey, properties, quantities. |
| `bim("diff")` | What changed in the engineer's working copy since the model was opened: moved, added and removed elements, the engineer's own edits on the live page included. The engineer edits between your calls and you hear of it only in a tool answer, so call it whenever they ask what changed, even when you made no change yourself. |
| `render` | Draw a picture of the open model. It does not light anything on the engineer's live page, whatever its own highlight argument says: to show elements on the page, use `ifc_exec` and `highlight`. |
| `ifc_exec` | Run Python in the sandbox on the open model. Use it for any measurement or check. Whenever the code checks elements, it sets `result = {"failing": [GlobalId, ...], "passing": [GlobalId, ...]}`: the engineer's live page colours the failing ones red and lists both under Highlights. To light elements without judging them, set `result = {"highlight": [GlobalId, ...]}` instead, as in "Show elements on the page" below. Without a `result` the page shows nothing. |
| `upload_link(name)` | Return a one-time upload address for a model, valid a few minutes. |
| `save_check(name, rule, basis, code, correction="")` | Store a check while a model is open. `name` is lower-case letters, digits and `-`, for example `door-width`. `code` runs as in `ifc_exec`, prints one row per failing element and a count per rule, sets the same `result` as above, and never calls `commit()`. Saving again under the same name adds a version. Only the engineer who first saved a name can save over it. |
| `selection()` | The elements the engineer selected on the live page: GlobalId, name, class and storey. Call it when the engineer says "this" or "the selected". |
| `list_checks` | List every saved check in the room, with its author, its number of versions and its rule. Needs no open model. |
| `run_check(name)` | Run the latest version of a check on the open model. It returns the rule, the basis, then the rows and counts the code printed. A check whose code fails answers "Could not be checked" with the error. |

Tool arguments can change. Read the tool's own description before the first call.

## Sign in

Poststudio runs in one of two editions, and each signs in its own way.

- **Local** (the `poststudio` server runs on the engineer's computer and opens a Poststudio window in the browser). The engineer signs in inside that window: their work email, then the six-digit code mailed to it, then a tick in the box that agrees to the terms. There is no password. Until the box is ticked every tool answers that sign-in is needed and names the window's address; give the engineer that address and the three steps, then retry.
- **Hosted** (the connector at `poststudio.postlight.ai`). The first tool call opens a sign-in page, and the engineer signs in with their Poststudio email and password. If a call answers that sign-in is needed, ask the engineer to connect `poststudio` in the connector list, then retry.

In both editions, models and saved checks belong to the engineer's Poststudio space, and every engineer signed in to that space sees and runs them. Each engineer keeps their own working copy of a model and their own record of calls. Signing in again, or from a second Claude, is the same engineer.

## Look at a model

1. Call `list_models`. If the model is not there, see "A model dropped into the chat".
2. Call `open_model(name)`.
3. Call `bim("inventory")` first. Then `bim("inspect", ID)` for the elements the question is about. Use `render` for a picture and `ifc_exec` for any number.

## Show elements on the page

When the engineer asks to see, highlight or find elements ("highlight the MEP", "show me the ducts on the second floor"), pick them with `ifc_exec` (not `render`, which only draws a picture) and end the code with `result = {"highlight": [GlobalId, ...]}`. The live page lights those elements blue under Highlighted and ghosts the rest. It judges nothing: no red, no Failing. Say how you chose them in one sentence, for example the IFC classes or the storey, and give the count the code printed.

Use `failing` and `passing` only when a rule decides which elements are wrong, as in a check. Never put what the engineer asked to see under `failing`: the page paints it red. The engineer's next request replaces the lit set, so a follow-up such as "now only the second floor" is a new `highlight` list, not an edit of the last one. Set the key on every run, a first try included, and pass every GlobalId: the page takes the whole list.

## Say how each number was measured

Every number needs its method and its source, in the same sentence. Two sources exist.

- Stored quantity: read from the file, for example the stored area of each space.
- Geometry: computed from the shapes by `ifc_exec`.

They can disagree on one model. On an invented office floor, for example, the stored room areas could sum to 512.0 m2 while the geometry gives 548.6 m2. Report both when both are cheap to get. Say which one you used and why. Never give a bare total.

## A model dropped into the chat

1. Call `upload_link(name)` with the file name without extension.
2. From your workspace, send the raw bytes to the returned address with a short script. Use `curl --upload-file FILE "URL"` or Python `requests.put(URL, data=open(FILE, "rb"))`. Read the tool's description for the exact method.
3. Call `open_model(name)`.

If the send fails, say why in one line and give the upload link itself. It opens a drop page in the browser. Two known causes:

- The network is blocked. The engineer must allow the connector's domain in Settings, Capabilities, then retry.
- The file is over 30 MB. Claude cannot take it. Use the drop page.

Never leave the engineer without a way in.

## Rules

- Never change the model unless the engineer asks. `ifc_exec` reads by default.
- A call can time out after 120 seconds. Say so and try a smaller query.
- Answer in the engineer's language.
- Do not invent elements, counts or properties. If you did not measure it, say so.
