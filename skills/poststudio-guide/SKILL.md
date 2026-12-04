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
| `render` | Draw a view of the open model. |
| `ifc_exec` | Run Python in the sandbox on the open model. Use it for any measurement or check. |
| `upload_link(name)` | Return a one-time upload address for a model, valid a few minutes. |
| `save_check(name, rule, basis, code, correction="")` | Store a check while a model is open. `name` is lower-case letters, digits and `-`, for example `door-width`. `code` runs as in `ifc_exec`, prints one row per failing element and a count per rule, and never calls `commit()`. Saving again under the same name adds a version. Only the engineer who first saved a name can save over it. |
| `selection()` | The elements the engineer selected on the live page: GlobalId, name, class and storey. Call it when the engineer says "this" or "the selected". |
| `list_checks` | List every saved check in the room, with its author, its number of versions and its rule. Needs no open model. |
| `run_check(name)` | Run the latest version of a check on the open model. It returns the rule, the basis, then the rows and counts the code printed. A check whose code fails answers "Could not be checked" with the error. |

Tool arguments can change. Read the tool's own description before the first call.

## Sign in

The first tool call opens a sign-in page. The engineer signs in with their Poststudio email and password. Models and saved checks belong to the engineer's Poststudio space, and every engineer signed in to that space sees and runs them. Each engineer keeps their own working copy of a model and their own record of calls. Signing in again, or from a second Claude, is the same engineer. If a call answers that sign-in is needed, ask the engineer to connect `poststudio` in the connector list, then retry.

## Look at a model

1. Call `list_models`. If the model is not there, see "A model dropped into the chat".
2. Call `open_model(name)`.
3. Call `bim("inventory")` first. Then `bim("inspect", ID)` for the elements the question is about. Use `render` for a picture and `ifc_exec` for any number.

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
