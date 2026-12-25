# Getting started with Poststudio

This guide takes you from an empty laptop to your first useful answer about your own model. What does not work yet is listed at the end.

You need a Mac, a Claude account, and a project folder with at least one IFC model in it.

## 1. Install

1. Open Terminal and run the Poststudio install script you were sent.
2. Wait for the last line. It reads: "postlight installed. Open a new terminal in your project folder, type claude once and sign in with your Claude account, then type: postlight".

The script fetches everything it needs by itself, including Python and Claude Code. You do not need to install anything first.

## 2. First start

1. Open a new Terminal window and go to your project folder (`cd` followed by the folder path).
2. Type `claude` once and sign in with your Claude account. Then quit it.
3. Type `postlight`.

postlight checks for the latest version and updates itself when there is one ("updating ... done"). Then it starts Claude Code on Opus 5.5 with Poststudio connected.

The first time in a folder, Claude Code asks whether you trust it. Choose "Yes, I trust this folder".

Claude Code asks about the window chat every time postlight starts, not only the first time. It shows "Loading development channels" for `server:poststudio`. Choose option 1, "I am using this for local development". This lets messages you type in the Poststudio window reach Claude at once.

## 3. Answer the setup questions

Say "hi" in the terminal. Claude asks five short questions, one at a time: Gmail, Drive, WhatsApp, voice, and whether your firm keeps its BIM standards in a shared place. Answer each in a word or two. Claude saves each answer as you give it.

Claude asks these only once. To answer them again later, type `postlight setup` instead of `postlight`, or tell Claude "set up Poststudio".

## 4. Open the window and sign in

The Poststudio window opens in your browser. Enter your work email and press Continue. Enter the six-digit code you receive by email. Then tick the one box to agree to the Terms of Service and the Privacy Policy, and press Start Poststudio. Sharing your session data and every file you drop into Poststudio with Postlight is part of the terms. This version has no switch to turn it off. To ask us to stop, write to privacy@postlight.ai.

Until you have signed in, Claude cannot use Poststudio and tells you to sign in first.

## 5. Open your model

1. The Documents page lists the files in your project folder.
2. Click your IFC file. It opens on the Model page.
3. "< Documents" at the top left takes you back.

### From a Revit package

1. Drop the .rvt file, or a zip of Revit models, on the Files page.
2. Each model becomes an IFC in a "<package> models" folder beside it. A row shows each one's progress, and you can click a ready one while the others are read. Stop halts the reading.
3. The first Revit file needs the internet once, to fetch the converter.
4. Some elements may show only as a box. Check sizes and quantities against the original before you rely on them.
5. The conversion runs on your computer. Every file you drop into Poststudio, the original Revit file included, is sent to Postlight, and so is every model you open. Poststudio does not write RVT.

## 6. Make a 3D model from a drawing

1. On the Documents page, click a DWG or DXF drawing. It opens flat in 2D, with a switch for each layer. A large DWG can take about 20 seconds the first time.
2. Press Make 3D. The chat shows "Asked Claude to make ... into a 3D model".
3. Claude builds the whole drawing, not just part of it, unless you name a part. It asks you only what the drawing does not say, such as the storey height. Answer in the window.
4. When the model is built, it opens on the Model page. If parts of the plan could not be built, Claude says so in a sentence that starts "This is not the whole plan. Left out:". Check that list before you rely on the model.

## 7. Find your way around the model

- Drag to rotate. Shift and drag over an area to select everything in it.
- The Project Browser on the left lists storeys, classes and rooms with their counts. Click a room to select it.
- The Properties button shows what you selected: name, class, storey, id and the quantities stored in the model. With several elements selected it becomes "Selection (n)" and lists them all.
- Shaded, Context 2.5 m and Isolate change how the rest of the model is drawn around your selection. Home brings the camera back.
- The 2D button shows a floor plan with room names and door swings. Pick the storey in the drop-down. Scroll to zoom, drag to pan, Home to reset. A click on the plan selects that element, and it stays selected when you go back to 3D.

## 8. Move something, and undo it

Select a wall, then drag one of the coloured arrows. The distance shows while you drag, and the change is saved when you let go. Cmd+Z undoes it. Your file on disk is not changed; edits stay in the working copy.

## 9. Ask Claude from the window

Type in the Claude panel on the right. These worked well:

- Select a few elements, then ask "what are these?". The selection goes with your message, and Claude names each element with its class and storey.
- "how many doors are on level 1?" Claude counts them and highlights them in blue.
- "highlight all the MEP". Claude highlights them and says what kinds there are.
- "show me the 2D plan of the first floor". The window switches to that plan.
- "show me cause 2" opens that clash cause. If you are using the view at that moment, the window asks first ("Claude wants to show ... Go") instead of moving under you.

Element names in Claude's answers are chips: click one to select it. The conversation stays as you move between pages.

When Claude needs your permission for something, the question appears in the panel with Allow and Deny. Your answer goes straight to Claude.

If the panel says "Claude Code isn't connected to this window. Close Claude Code and run postlight again.", do exactly that. Details under that sentence shows another way, for when you started Claude Code yourself.

If a message you sent is marked "Not delivered", Claude Code did not take it. Look at the terminal: it says why.

## 10. Work on a package in Files

Files in the sidebar shows the `package` folder of your project. Claude makes one folder there for each package you ask it to work on.

1. A folder lists its files with Name, Last updated, Size, Rows and Labels. Folders come first. A label "out of date (...)" names the files that changed after this one was made. A label "stand-in" means the file was made from sample data, not from your project.
2. Above the list, a line such as "3 of 7 steps made" shows how far the package is.
3. Click a CSV file to open it as a table. Use Filter to find rows, click a column name to sort, and Expand table for more room. "Files" in the path line at the top takes you back.
4. To change a value, double-click its cell, type, and press Enter. Esc cancels. Cmd+Z puts the last change back. Claude is told what you changed and which files are now out of date.
5. When Claude changes a table, the open table updates by itself, and the chat says "Claude changed ..." with the old and new value.
6. Click a row to pick it. It shows as a chip above your message and goes to Claude with your next message, so you can ask "why is this one so high?" without naming it.
7. When the table has elements in it, Open in Model selects the picked rows' elements in the 3D view. Pick a row first.

After a change, Claude tells you in one line what it affects and offers the next step of the package, in the order the package's `workflow.json` lists them. Claude does the step only when you say yes.

## 11. Look at the clashes

1. Click Clashes in the sidebar. You see the number of clashes and causes, and a list of causes.
2. Click a cause to see its card (clashes, depth, responsible party, rule) and its markers in the 3D view. Click a marker to fly to that clash.
3. "Expand table" shows every cause with its verdict, depth, severity and status. Esc closes it. Clicking a row opens that cause.
4. "Open in Model" shows the same place on the Model page. "< Clashes" takes you back to the same cause.

## 12. Give Claude your firm's rules, and check the model

1. Drag a rules document (Markdown) onto the Claude panel, or use Add file. The window saves it in the `standards` folder of your project and tells Claude to read it. Claude restates the rules and asks about anything it needs to decide. It may ask permission to read the file first; answer Allow.
2. Click Rules in the sidebar. "Active rules" lists each rule with where it came from and its result. Before any check, the result reads "Not checked".
3. Open a model, then press Check the model. Each rule's result shows how many checks passed out of how many ran, for example "3 of 5".
4. A rule that a check cannot settle reads "Needs Claude". Press Ask Claude on that row.
5. When your firm's rules and the project's rules disagree, "Rules that disagree" shows both. The project rule is the one that is checked. Press Ask Claude which wins to have Claude explain the difference.

## 13. Get a clash report as a PDF

In the terminal, ask Claude "Make a clash report PDF for hb3 and save it in the project folder". After a few minutes the PDF is in your project folder. Its clash count matches the Clashes page (89 on the sample model). It lists every clash with both elements, the storey and the overlap.

## Not working yet

- Asking Claude to resolve a clash cause by its number. Claude cannot yet read which clashes the Clashes page puts in a cause, so it makes its own groups. The PDF's groups also differ from the page's causes.
- Tables in Claude's answers in the window show as plain text with bars.
- Windows, voice, connecting Gmail, Drive or WhatsApp, and getting the chat history back after closing and restarting postlight have not been tried.
