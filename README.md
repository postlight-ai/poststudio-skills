# Poststudio pack

One install gives Claude Code the Poststudio program and five skills that teach Claude to use it. Poststudio runs on your own computer. It opens a Poststudio window in your browser, with a Model tab and a Clashes tab.

| Skill | Use |
| --- | --- |
| `poststudio-guide` | Sign in, upload, open and inspect a model. Lists the tools. |
| `rules-from-document` | List the rules of a document with their pages. |
| `teach-a-check` | Turn a rule into a check, run it, save it. |
| `run-checks` | Run saved checks on a model. |
| `report` | Write a PDF report. |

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

Then type `/exit` and start `claude` again.

**3. Open Poststudio.** Ask Claude: "Open Poststudio." The first start downloads Python and the program. It can take a few minutes. A Poststudio window opens in your browser. If it does not, Claude gives you its address.

**4. Sign in.** In the window, enter your work email. Enter the six-digit code mailed to you. There is no password. Tick the box to agree to the terms. Poststudio does not run until you tick it.

**5. Choose about your data.** A second box asks whether you agree to submit your Poststudio session data to Postlight. It is unticked. Leave it unticked and Poststudio works the same.

## Your data

Your models, saved checks and working copies stay in the `Poststudio` folder in your home folder.

If you tick the data box, Poststudio uploads the tool record, the models you open, Claude Code transcripts and telemetry, and window activity. If you leave it unticked, Poststudio collects and uploads none of these.

To stop submitting data later, run this in a terminal:

```
uvx --python 3.13 --from "poststudio @ https://github.com/postlight-ai/poststudio-skills/releases/download/v0.1.2/poststudio-0.1.2-py3-none-any.whl" poststudio telemetry off
```

Poststudio stops recording and uploading and removes its Claude Code settings. Its tools keep working.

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

Tapez ensuite `/exit` et relancez `claude`.

**3. Ouvrez Poststudio.** Demandez à Claude : « Ouvre Poststudio. » Au premier démarrage, Python et le programme se téléchargent. Cela peut prendre quelques minutes. Une fenêtre Poststudio s'ouvre dans le navigateur. Sinon, Claude vous donne son adresse.

**4. Connectez-vous.** Dans la fenêtre, saisissez votre adresse e-mail professionnelle. Saisissez le code à six chiffres reçu par e-mail. Il n'y a pas de mot de passe. Cochez la case pour accepter les conditions. Poststudio ne fonctionne pas tant qu'elle n'est pas cochée.

**5. Choisissez pour vos données.** Une seconde case demande si vous acceptez d'envoyer vos données de session Poststudio à Postlight. Elle n'est pas cochée. Laissez-la vide et Poststudio fonctionne de la même façon.

## Vos données

Vos maquettes, vos contrôles enregistrés et vos copies de travail restent dans le dossier `Poststudio` de votre dossier personnel.

Si vous cochez la case des données, Poststudio envoie le journal des outils, les maquettes que vous ouvrez, les transcriptions et la télémétrie de Claude Code, et l'activité de la fenêtre. Si vous la laissez vide, Poststudio ne collecte et n'envoie rien de tout cela.

Pour arrêter d'envoyer vos données plus tard, lancez dans un terminal :

```
uvx --python 3.13 --from "poststudio @ https://github.com/postlight-ai/poststudio-skills/releases/download/v0.1.2/poststudio-0.1.2-py3-none-any.whl" poststudio telemetry off
```

Poststudio arrête d'enregistrer et d'envoyer, et retire ses réglages de Claude Code. Ses outils continuent de fonctionner.

## Licence

Les skills de ce dépôt sont sous la licence MIT du fichier `LICENSE`. Le programme Poststudio (le fichier wheel) est propriétaire, tous droits réservés, Postlight.
