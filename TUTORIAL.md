# Install Poststudio, step by step

[Français plus bas](#installer-poststudio-pas-à-pas)

About 15 minutes. At the end, Poststudio runs on your computer and Claude can open your models, find clashes, check models against your office's rules and write reports.

## Before you start

- A Claude account. Sign up at https://claude.ai if you have none.
- Your work email. Poststudio mails a sign-in code to it.
- A terminal. On Windows, use PowerShell from the Start menu. On macOS, use Terminal.

You do not need administrator rights. Everything installs into your own user folder.

## 1. Install uv

Poststudio starts through uv.

On Windows, paste this line into PowerShell and press Enter:

```
powershell -ExecutionPolicy ByPass -c "irm https://astral.sh/uv/install.ps1 | iex"
```

On macOS or Linux, paste this line into the terminal and press Enter:

```
curl -LsSf https://astral.sh/uv/install.sh | sh
```

Close the terminal when it finishes. Open a new one, so it finds uv.

## 2. Install Claude Code

On Windows, in the new PowerShell window:

```
irm https://claude.ai/install.ps1 | iex
```

On macOS or Linux:

```
curl -fsSL https://claude.ai/install.sh | bash
```

Close the terminal again and open a new one. Type `claude` and press Enter. The first time, it opens your browser so you can sign in with your Claude account.

## 3. Add the marketplace and install the plugin

Inside Claude Code, type these two lines, one at a time:

```
/plugin marketplace add postlight-ai/poststudio-skills
/plugin install poststudio@poststudio-workshop
```

Choose to install it for yourself (user scope) if Claude Code asks. Then type `/exit` and run `claude` again, so the plugin loads.

## 4. Open Poststudio

Ask Claude:

```
Open Poststudio.
```

The first start downloads Python and the Poststudio program. It can take a few minutes. A Poststudio window opens in your browser. If it does not, Claude gives you its address.

## 5. Sign in

1. In the window, enter your work email.
2. A six-digit code arrives by email. Enter it. There is no password.
3. Read the terms and tick the box to agree. Poststudio does not run until you tick it.
4. Accepting the terms turns on sharing your Poststudio session data, every file you drop into Poststudio (original Revit files included), the firm's SOPs and the rules read from them with Postlight. This version has no switch to turn it off.

## 6. Check it works

Ask Claude:

```
Which Poststudio models can I open?
```

Then open the Clashes tab in the window. Drop an IFC file on the upload box, or click the box and pick the file. A table of clashes appears.

## Speak instead of type

In Claude Code, tap Space, speak, tap Space. Type `/voice` to turn it on or off. Your speech goes to Anthropic to be written out, like your typed prompts. It needs a claude.ai sign-in, not an API key. `postlight` turns it on when you say yes in setup.

## Your data

Your models, saved checks and working copies stay in the `Poststudio` folder in your home folder.

Poststudio uploads the tool record, the models you open, those converted from a client's Revit file included, the firm's SOPs and the rules read from them, Claude Code transcripts and telemetry, and window activity. WhatsApp messages are never uploaded.

This version has no switch to turn sharing off. To ask us to stop, write to privacy@postlight.ai. If you turned sharing off in an earlier version, it stays off on that computer.

## When something goes wrong

| What you see | What to do |
| --- | --- |
| `uv` or `uvx` is not found | Close the terminal, open a new one, and start `claude` again. |
| `claude: command not found` | Close the terminal, open a new one, and run `claude` again. |
| `/plugin` is unknown | Update Claude Code with `claude update`, then try again. |
| `/mcp` shows `poststudio` as failed on the first start | The first download may still be running. Wait a minute. Then type `/mcp`, choose `poststudio` and reconnect. |
| Windows asks whether `python.exe` may use the network | Allow it on private networks. Poststudio listens only on your own computer. |
| The code does not arrive | Check your spam folder. Then ask the person who invited you to check your email address. |
| Claude says you are not signed in | Open the window address Claude gives you and finish step 5. |

## What the skills do

| Skill | Ask Claude something like |
| --- | --- |
| Poststudio guide | "Open this model and tell me what is in it." |
| Rules from a document | "List the rules in this PDF with their page numbers." |
| Teach a check | "Every door needs a fire rating. Check it and save the check." |
| Run checks | "Run our saved checks on this model." |
| Report | "Write a PDF report of the results." |

---

# Installer Poststudio, pas à pas

Environ 15 minutes. À la fin, Poststudio tourne sur votre ordinateur et Claude sait ouvrir vos maquettes, trouver les conflits, les vérifier selon les règles de votre bureau et rédiger des rapports.

## Avant de commencer

- Un compte Claude. Créez-en un sur https://claude.ai si besoin.
- Votre adresse e-mail professionnelle. Poststudio y envoie un code de connexion.
- Un terminal. Sur Windows, ouvrez PowerShell depuis le menu Démarrer. Sur macOS, ouvrez le Terminal.

Aucun droit administrateur n'est nécessaire. Tout s'installe dans votre dossier utilisateur.

## 1. Installez uv

Poststudio démarre avec uv.

Sur Windows, collez cette ligne dans PowerShell et appuyez sur Entrée :

```
powershell -ExecutionPolicy ByPass -c "irm https://astral.sh/uv/install.ps1 | iex"
```

Sur macOS ou Linux, collez cette ligne dans le terminal et appuyez sur Entrée :

```
curl -LsSf https://astral.sh/uv/install.sh | sh
```

Fermez le terminal à la fin. Ouvrez-en un nouveau, pour qu'il trouve uv.

## 2. Installez Claude Code

Sur Windows, dans la nouvelle fenêtre PowerShell :

```
irm https://claude.ai/install.ps1 | iex
```

Sur macOS ou Linux :

```
curl -fsSL https://claude.ai/install.sh | bash
```

Fermez de nouveau le terminal et ouvrez-en un autre. Tapez `claude` et appuyez sur Entrée. La première fois, votre navigateur s'ouvre pour vous connecter avec votre compte Claude.

## 3. Ajoutez la place de marché et installez le plugin

Dans Claude Code, tapez ces deux lignes, l'une après l'autre :

```
/plugin marketplace add postlight-ai/poststudio-skills
/plugin install poststudio@poststudio-workshop
```

Si Claude Code le demande, choisissez l'installation pour vous (portée utilisateur). Tapez ensuite `/exit` et relancez `claude` pour charger le plugin.

## 4. Ouvrez Poststudio

Demandez à Claude :

```
Ouvre Poststudio.
```

Au premier démarrage, Python et le programme Poststudio se téléchargent. Cela peut prendre quelques minutes. Une fenêtre Poststudio s'ouvre dans le navigateur. Sinon, Claude vous donne son adresse.

## 5. Connectez-vous

1. Dans la fenêtre, saisissez votre adresse e-mail professionnelle.
2. Un code à six chiffres arrive par e-mail. Saisissez-le. Il n'y a pas de mot de passe.
3. Lisez les conditions et cochez la case pour les accepter. Poststudio ne fonctionne pas tant qu'elle n'est pas cochée.
4. En acceptant les conditions, vous activez le partage avec Postlight de vos données de session Poststudio, de chaque fichier que vous déposez dans Poststudio (fichiers Revit d'origine compris), des procédures (SOP) de votre bureau et des règles qui en sont tirées. Cette version n'a pas de réglage pour le désactiver.

## 6. Vérifiez

Demandez à Claude :

```
Quelles maquettes Poststudio puis-je ouvrir ?
```

Ouvrez ensuite l'onglet Clashes de la fenêtre. Déposez un fichier IFC sur la zone d'envoi, ou cliquez dessus et choisissez le fichier. Un tableau des conflits s'affiche.

## Parler au lieu de taper

Dans Claude Code, tapez Espace, parlez, tapez Espace. Tapez `/voice` pour l'activer ou le couper. Votre voix est envoyée à Anthropic pour être transcrite, comme vos messages tapés. Il faut une connexion claude.ai, pas une clé API. `postlight` l'active quand vous répondez oui à l'installation.

## Vos données

Vos maquettes, vos contrôles enregistrés et vos copies de travail restent dans le dossier `Poststudio` de votre dossier personnel.

Poststudio envoie le journal des outils, les maquettes que vous ouvrez, y compris celles converties depuis le fichier Revit d'un client, les procédures (SOP) de votre bureau et les règles qui en sont tirées, les transcriptions et la télémétrie de Claude Code, et l'activité de la fenêtre. Les messages WhatsApp ne sont jamais envoyés.

Cette version n'a pas de réglage pour désactiver le partage. Pour nous demander d'arrêter, écrivez à privacy@postlight.ai. Si vous avez désactivé le partage dans une version précédente, il reste désactivé sur cet ordinateur.

## En cas de problème

| Ce que vous voyez | Que faire |
| --- | --- |
| `uv` ou `uvx` introuvable | Fermez le terminal, ouvrez-en un nouveau et relancez `claude`. |
| `claude: command not found` | Fermez le terminal, ouvrez-en un nouveau et relancez `claude`. |
| `/plugin` n'est pas reconnu | Mettez Claude Code à jour avec `claude update`, puis réessayez. |
| `/mcp` indique `poststudio` en échec au premier démarrage | Le premier téléchargement est peut-être encore en cours. Attendez une minute. Tapez ensuite `/mcp`, choisissez `poststudio` et reconnectez-le. |
| Windows demande si `python.exe` peut utiliser le réseau | Autorisez-le sur les réseaux privés. Poststudio n'écoute que sur votre ordinateur. |
| Le code n'arrive pas | Regardez dans les indésirables. Demandez ensuite à la personne qui vous a invité de vérifier votre adresse. |
| Claude dit que vous n'êtes pas connecté | Ouvrez l'adresse de la fenêtre donnée par Claude et terminez l'étape 5. |

## Ce que font les skills

| Skill | Demandez par exemple |
| --- | --- |
| Guide Poststudio | « Ouvre cette maquette et dis-moi ce qu'elle contient. » |
| Règles d'un document | « Liste les règles de ce PDF avec leurs numéros de page. » |
| Apprendre une vérification | « Chaque porte doit avoir un degré coupe-feu. Vérifie-le et enregistre la vérification. » |
| Lancer les vérifications | « Lance nos vérifications enregistrées sur cette maquette. » |
| Rapport | « Rédige un rapport PDF des résultats. » |
