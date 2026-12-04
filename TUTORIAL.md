# Install the Poststudio skills, step by step

[Français plus bas](#installer-les-skills-poststudio-pas-à-pas)

About 10 minutes. At the end, your Claude can open Poststudio models, check them against your office's rules and write reports.

## Before you start

- A Claude account. Sign up at https://claude.ai if you have none.
- Your Poststudio email and password. The workshop sends them to you.
- Pick one way to use Claude:
  - **Claude Code** (recommended). It runs in a terminal on your computer, and it is the route we test most.
  - **The Claude desktop app or the website**, if you prefer a chat window.

## Route A: Claude Code

**1. Install Claude Code.** You do not need administrator rights.

On macOS or Linux, open Terminal and run:

```
curl -fsSL https://claude.ai/install.sh | bash
```

On Windows, open PowerShell and run:

```
irm https://claude.ai/install.ps1 | iex
```

**2. Start it.** Make a folder for the workshop, open a terminal in it, and run:

```
claude
```

The first time, it opens your browser so you can sign in with your Claude account.

**3. Install the Poststudio plugin.** Inside Claude Code, type:

```
/plugin install poststudio --marketplace postlight-ai/poststudio-skills
```

A panel opens with the plugin's details. Choose to install it for yourself (user scope), then confirm.

If Claude Code says the command is unknown, your version is older. Use these two lines instead:

```
/plugin marketplace add postlight-ai/poststudio-skills
/plugin install poststudio@poststudio-workshop
```

**4. Load it.** Type `/reload-plugins`, or quit with `/exit` and run `claude` again.

**5. Sign in to Poststudio.** Type `/mcp`, choose `poststudio`, then sign in. Your browser opens the Poststudio sign-in page. Use your Poststudio email and password.

**6. Check it works.** Ask Claude:

```
Which Poststudio models can I open?
```

Claude should list the models in your space, including the sample model. If it does, you are ready.

## Route B: desktop app or website

**1. Open the plugins page.** In https://claude.ai or the Claude desktop app, select **Customize**, then **Plugins**. In the desktop app the sidebar may show **Plugins** directly.

**2. Add the marketplace.** Select **Add**, then **Add marketplace**. Enter:

```
postlight-ai/poststudio-skills
```

**3. Add the plugin.** Select `poststudio` in the list, then **Add**.

**4. Connect Poststudio.** Open the plugin from your plugins. Under **Connectors**, select `poststudio` and connect. Sign in with your Poststudio email and password.

**5. Turn on code execution.** Skills need it. Go to **Settings**, **Capabilities**, and turn on **Code execution and file creation**. On a Team or Enterprise plan, your organization's owner switches it on.

**6. Check it works.** Start a new chat and ask:

```
Which Poststudio models can I open?
```

### If the plugin will not add

1. Download this repository as a ZIP (green **Code** button, **Download ZIP**) and unzip it.
2. For each folder inside `skills/`, make a ZIP of that folder alone, with the folder at the top of the ZIP.
3. In **Customize**, **Skills**, select **+**, then **Create skill**, then **Upload a skill**, and upload each ZIP.
4. In **Customize**, **Connectors**, add a custom connector with the URL `https://poststudio.postlight.ai/mcp`, then sign in.

## When something goes wrong

| What you see | What to do |
| --- | --- |
| `claude: command not found` | Close the terminal and open a new one, then run `claude` again. |
| `/plugin` is unknown | Update Claude Code with `claude update`, then try again. |
| Claude does not mention Poststudio | Run `/reload-plugins`, or restart Claude, then ask again. |
| `/mcp` shows `poststudio` as failed or needing sign-in | Choose it and sign in again. |
| The Poststudio sign-in page refuses your password | Check the email the workshop sent you. Ask the workshop team to reset it. |
| You dropped a model file in the chat and it did not arrive | Ask Claude for an upload link and use the page it gives you. |

## What the skills do

| Skill | Ask Claude something like |
| --- | --- |
| Poststudio guide | "Open the sample model and tell me what is in it." |
| Rules from a document | "List the rules in this PDF with their page numbers." |
| Teach a check | "Every door needs a fire rating. Check it and save the check." |
| Run checks | "Run our saved checks on this model." |
| Report | "Write a PDF report of the results." |

---

# Installer les skills Poststudio, pas à pas

Environ 10 minutes. À la fin, votre Claude sait ouvrir les modèles Poststudio, les vérifier selon les règles de votre bureau et rédiger des rapports.

## Avant de commencer

- Un compte Claude. Créez-en un sur https://claude.ai si besoin.
- Votre email et votre mot de passe Poststudio, envoyés par l'atelier.
- Choisissez comment utiliser Claude :
  - **Claude Code** (recommandé). Il tourne dans un terminal sur votre ordinateur, et c'est la voie la plus testée.
  - **L'application de bureau Claude ou le site**, si vous préférez une fenêtre de discussion.

## Voie A : Claude Code

**1. Installez Claude Code.** Aucun droit administrateur n'est nécessaire.

Sur macOS ou Linux, ouvrez le Terminal et lancez :

```
curl -fsSL https://claude.ai/install.sh | bash
```

Sur Windows, ouvrez PowerShell et lancez :

```
irm https://claude.ai/install.ps1 | iex
```

**2. Démarrez-le.** Créez un dossier pour l'atelier, ouvrez un terminal dedans et lancez :

```
claude
```

La première fois, votre navigateur s'ouvre pour vous connecter avec votre compte Claude.

**3. Installez le plugin Poststudio.** Dans Claude Code, tapez :

```
/plugin install poststudio --marketplace postlight-ai/poststudio-skills
```

Un panneau s'ouvre avec le détail du plugin. Choisissez l'installation pour vous (portée utilisateur), puis confirmez.

Si Claude Code ne reconnaît pas la commande, votre version est plus ancienne. Utilisez ces deux lignes :

```
/plugin marketplace add postlight-ai/poststudio-skills
/plugin install poststudio@poststudio-workshop
```

**4. Chargez-le.** Tapez `/reload-plugins`, ou quittez avec `/exit` et relancez `claude`.

**5. Connectez-vous à Poststudio.** Tapez `/mcp`, choisissez `poststudio`, puis connectez-vous. La page de connexion Poststudio s'ouvre dans le navigateur. Utilisez votre email et votre mot de passe Poststudio.

**6. Vérifiez.** Demandez à Claude :

```
Quels modèles Poststudio puis-je ouvrir ?
```

Claude doit lister les modèles de votre espace, dont le modèle d'exemple. Si c'est le cas, vous êtes prêt.

## Voie B : application de bureau ou site

**1. Ouvrez la page des plugins.** Sur https://claude.ai ou dans l'application de bureau, choisissez **Personnaliser**, puis **Plugins**. Dans l'application, la barre latérale peut afficher **Plugins** directement.

**2. Ajoutez la place de marché.** Choisissez **Ajouter**, puis **Ajouter une place de marché**. Saisissez :

```
postlight-ai/poststudio-skills
```

**3. Ajoutez le plugin.** Choisissez `poststudio` dans la liste, puis **Ajouter**.

**4. Connectez Poststudio.** Ouvrez le plugin dans vos plugins. Sous **Connecteurs**, choisissez `poststudio` et connectez-le. Connectez-vous avec votre email et votre mot de passe Poststudio.

**5. Activez l'exécution de code.** Les skills en ont besoin. Allez dans **Paramètres**, **Capacités**, et activez **Exécution de code et création de fichiers**. Sur un forfait Team ou Enterprise, c'est le propriétaire de l'organisation qui l'active.

**6. Vérifiez.** Ouvrez une nouvelle discussion et demandez :

```
Quels modèles Poststudio puis-je ouvrir ?
```

### Si le plugin ne s'ajoute pas

1. Téléchargez ce dépôt en ZIP (bouton vert **Code**, **Download ZIP**) et décompressez-le.
2. Pour chaque dossier de `skills/`, faites un ZIP de ce seul dossier, le dossier en haut du ZIP.
3. Dans **Personnaliser**, **Skills**, choisissez **+**, **Créer un skill**, puis **Importer un skill**, et importez chaque ZIP.
4. Dans **Personnaliser**, **Connecteurs**, ajoutez un connecteur personnalisé avec l'URL `https://poststudio.postlight.ai/mcp`, puis connectez-vous.

## En cas de problème

| Ce que vous voyez | Que faire |
| --- | --- |
| `claude: command not found` | Fermez le terminal, ouvrez-en un nouveau et relancez `claude`. |
| `/plugin` n'est pas reconnu | Mettez Claude Code à jour avec `claude update`, puis réessayez. |
| Claude ne parle pas de Poststudio | Lancez `/reload-plugins` ou redémarrez Claude, puis redemandez. |
| `/mcp` indique `poststudio` en échec ou à connecter | Choisissez-le et reconnectez-vous. |
| La page Poststudio refuse votre mot de passe | Vérifiez l'email de l'atelier. Demandez à l'équipe de l'atelier de le réinitialiser. |
| Un fichier de modèle déposé dans la discussion n'arrive pas | Demandez à Claude un lien d'envoi et utilisez la page qu'il donne. |

## Ce que font les skills

| Skill | Demandez par exemple |
| --- | --- |
| Guide Poststudio | « Ouvre le modèle d'exemple et dis-moi ce qu'il contient. » |
| Règles d'un document | « Liste les règles de ce PDF avec leurs numéros de page. » |
| Apprendre une vérification | « Chaque porte doit avoir un degré coupe-feu. Vérifie-le et enregistre la vérification. » |
| Lancer les vérifications | « Lance nos vérifications enregistrées sur ce modèle. » |
| Rapport | « Rédige un rapport PDF des résultats. » |
