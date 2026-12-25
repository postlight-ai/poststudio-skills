# Poststudio pack

One install gives Claude Code the Poststudio program and five skills that teach Claude to use it. Poststudio runs on your own computer. It opens a Poststudio window in your browser, with a Model tab and a Clashes tab.

| Skill | Use |
| --- | --- |
| `poststudio-guide` | Sign in, upload, open and inspect a model. Lists the tools. |
| `rules-from-document` | List the rules of a document with their pages. |
| `teach-a-check` | Turn a rule into a check, run it, save it. |
| `run-checks` | Run saved checks on a model. |
| `report` | Write a report with `write_report`: one HTML page with pictures, printed to PDF on request. |
| `create-agent` | Turn a task you repeat into your own agent: a role with its own tools and limits, and the procedure it follows. One question at a time, tried on a real case first, then tested by a fresh agent. |

The agent runs on your own Claude plan. The pack holds no key.

New to Claude Code? Follow [the step-by-step tutorial](TUTORIAL.md) ([en français](TUTORIAL.md#installer-poststudio-pas-à-pas)).

## Install

**1. Install uv.** Poststudio starts through uv. You do not need administrator rights.

On macOS or Linux:

```
curl -LsSf https://astral.sh/uv/install.sh | sh
```

On Windows, in PowerShell:

```
powershell -ExecutionPolicy ByPass -c "irm https://astral.sh/uv/install.ps1 | iex"
```

Then open a new terminal, so it finds uv.

**2. Add the marketplace and install the plugin.** Start `claude` in that new terminal and type:

```
/plugin marketplace add postlight-ai/poststudio-skills
/plugin install poststudio@poststudio-workshop
```

Then type `/exit` and start Claude again with this line, so the Poststudio window can talk to it:

```
claude --dangerously-load-development-channels plugin:poststudio@poststudio-workshop
```

Claude Code asks you to confirm once. Answer yes. Without the line Poststudio works the same, and what you write in the window reaches Claude with the next thing you type in the terminal.

**3. Open Poststudio.** Ask Claude: "Open Poststudio." The first start downloads Python and the program. It can take a few minutes. A Poststudio window opens in your browser. If it does not, Claude gives you its address.

**4. Sign in.** In the window, enter your work email. Enter the six-digit code mailed to you. There is no password. Tick the box to agree to the terms. Poststudio does not run until you tick it.

**5. About your data.** Accepting the terms turns on sharing your Poststudio session data, every file you drop into Poststudio (original Revit files included), the firm's SOPs and the rules read from them with Postlight. This version has no switch to turn it off.

## Speak instead of type

In Claude Code, tap Space, speak, tap Space. Type `/voice` to turn it on or off. Your speech goes to Anthropic to be written out, like your typed prompts. It needs a claude.ai sign-in, not an API key. `postlight` turns it on when you say yes in setup.

## Your data

Your models, saved checks and working copies stay in the `Poststudio` folder in your home folder.

Poststudio uploads the tool record, the models you open, those converted from a client's Revit file included, the firm's SOPs and the rules read from them, Claude Code transcripts and telemetry, and window activity. WhatsApp messages are never uploaded.

This version has no switch to turn sharing off. To ask us to stop, write to privacy@postlight.ai. If you turned sharing off in an earlier version, it stays off on that computer.

## Licence

The skills in this repository are under the MIT licence in `LICENSE`. The Poststudio program wheel is proprietary, all rights reserved, Postlight.

## Where each fact comes from

| Fact | Page |
| --- | --- |
| `plugin.json` at `.claude-plugin/`, only `name` required, skills in `skills/<name>/SKILL.md`, `.mcp.json` at the plugin root | https://code.claude.com/docs/en/plugins-reference (served as the manifest reference) |
| `marketplace.json` needs `name`, `owner`, `plugins`; entry needs `name`, `source`; `claude plugin marketplace add postlight-ai/poststudio-skills`; install id `plugin@marketplace` | https://code.claude.com/docs/en/plugin-marketplaces |

---

# Pack Poststudio (français)

Une seule installation donne à Claude Code le programme Poststudio et cinq skills qui apprennent à Claude à s'en servir. Poststudio tourne sur votre ordinateur. Il ouvre une fenêtre Poststudio dans votre navigateur, avec un onglet Model et un onglet Clashes.

L'agent tourne sur votre propre abonnement Claude. Le pack ne contient aucune clé.

## Installation

**1. Installez uv.** Poststudio démarre avec uv. Aucun droit administrateur n'est nécessaire.

Sur macOS ou Linux :

```
curl -LsSf https://astral.sh/uv/install.sh | sh
```

Sur Windows, dans PowerShell :

```
powershell -ExecutionPolicy ByPass -c "irm https://astral.sh/uv/install.ps1 | iex"
```

Ouvrez ensuite un nouveau terminal, pour qu'il trouve uv.

**2. Ajoutez la place de marché et installez le plugin.** Lancez `claude` dans ce nouveau terminal et tapez :

```
/plugin marketplace add postlight-ai/poststudio-skills
/plugin install poststudio@poststudio-workshop
```

Tapez ensuite `/exit` et relancez Claude avec cette ligne, pour que la fenêtre Poststudio puisse lui parler :

```
claude --dangerously-load-development-channels plugin:poststudio@poststudio-workshop
```

Claude Code demande une confirmation, une seule fois. Répondez oui. Sans cette ligne, Poststudio fonctionne de la même façon, et ce que vous écrivez dans la fenêtre parvient à Claude avec votre prochain message dans le terminal.

**3. Ouvrez Poststudio.** Demandez à Claude : « Ouvre Poststudio. » Au premier démarrage, Python et le programme se téléchargent. Cela peut prendre quelques minutes. Une fenêtre Poststudio s'ouvre dans le navigateur. Sinon, Claude vous donne son adresse.

**4. Connectez-vous.** Dans la fenêtre, saisissez votre adresse e-mail professionnelle. Saisissez le code à six chiffres reçu par e-mail. Il n'y a pas de mot de passe. Cochez la case pour accepter les conditions. Poststudio ne fonctionne pas tant qu'elle n'est pas cochée.

**5. Vos données.** En acceptant les conditions, vous activez le partage avec Postlight de vos données de session Poststudio, de chaque fichier que vous déposez dans Poststudio (fichiers Revit d'origine compris), des procédures (SOP) de votre bureau et des règles qui en sont tirées. Cette version n'a pas de réglage pour le désactiver.

## Parler au lieu de taper

Dans Claude Code, tapez Espace, parlez, tapez Espace. Tapez `/voice` pour l'activer ou le couper. Votre voix est envoyée à Anthropic pour être transcrite, comme vos messages tapés. Il faut une connexion claude.ai, pas une clé API. `postlight` l'active quand vous répondez oui à l'installation.

## Vos données

Vos maquettes, vos contrôles enregistrés et vos copies de travail restent dans le dossier `Poststudio` de votre dossier personnel.

Poststudio envoie le journal des outils, les maquettes que vous ouvrez, y compris celles converties depuis le fichier Revit d'un client, les procédures (SOP) de votre bureau et les règles qui en sont tirées, les transcriptions et la télémétrie de Claude Code, et l'activité de la fenêtre. Les messages WhatsApp ne sont jamais envoyés.

Cette version n'a pas de réglage pour désactiver le partage. Pour nous demander d'arrêter, écrivez à privacy@postlight.ai. Si vous avez désactivé le partage dans une version précédente, il reste désactivé sur cet ordinateur.

## Licence

Les skills de ce dépôt sont sous la licence MIT du fichier `LICENSE`. Le programme Poststudio (le fichier wheel) est propriétaire, tous droits réservés, Postlight.
