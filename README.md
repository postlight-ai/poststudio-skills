# Poststudio pack

One install gives your Claude the Poststudio connector (a remote MCP server, `poststudio`) and five skills that teach it to use the connector.

| Skill | Use |
| --- | --- |
| `poststudio-guide` | Sign in, upload, open and inspect a model. Lists the tools. |
| `rules-from-document` | List the rules of a document with their pages. |
| `teach-a-check` | Turn a rule into a check, run it, save it. |
| `run-checks` | Run saved checks on a model. |
| `report` | Write a PDF report. |

The agent runs on your own Claude plan. The pack holds no key. Sign-in is handled by the connector.

## Install

New to Claude? Follow [the step-by-step tutorial](TUTORIAL.md) ([en français](TUTORIAL.md#installer-les-skills-poststudio-pas-à-pas)).

**Claude Code**

```
/plugin marketplace add postlight-ai/poststudio-skills
/plugin install poststudio@poststudio-workshop
```

Run `/mcp`, choose `poststudio` and sign in in the browser. Use your Poststudio email and password. Your space's models and saved checks are shared with everyone signed in to the same space; your working copy of each model is your own.

**Website and desktop app**

1. Open Customize, then Plugins.
2. Choose Add, then Add marketplace. Enter `postlight-ai/poststudio-skills`. Add the `poststudio` plugin.
3. Under the plugin's Connectors, connect `poststudio` and sign in.
4. Skills and file creation need code execution on. Individual plans: Settings, Capabilities, "Code execution and file creation". Team and Enterprise: an owner switches it on.

If the plugin route fails, use the manual route:

1. Download the repository as a ZIP. In Customize, Skills, choose `+`, Create skill, Upload a skill. Upload each folder of `skills/` as its own ZIP, with the skill folder at the top of the ZIP.
2. In Customize, Connectors, add a custom connector with the URL `https://poststudio.postlight.ai/mcp`. Sign in.

Free accounts can use skills. Whether a Free account can add a custom connector is not confirmed in the docs we read. Test it before the day.

## One network setting

To drop a model file into the chat, Claude sends it to the connector from its own workspace. That workspace reaches only package sites by default. Allow the connector's domain, `poststudio.postlight.ai`, in Settings, Capabilities. On Team and Enterprise the owner does it. Files over 30 MB cannot be dropped. Claude then gives you an upload link that opens a drop page in the browser. You can also use that page at any time.

## What is recorded

Sessions are recorded on our server. We keep the saved checks, their versions, your corrections and each session's tool calls. Do not upload a model you may not share. Models stay evaluation-only until their owner agrees in writing.

## Where each fact comes from

| Fact | Page |
| --- | --- |
| `plugin.json` at `.claude-plugin/`, only `name` required, skills in `skills/<name>/SKILL.md`, `.mcp.json` at the plugin root | https://code.claude.com/docs/en/plugins-reference (served as the manifest reference) |
| `marketplace.json` needs `name`, `owner`, `plugins`; entry needs `name`, `source`; `claude plugin marketplace add postlight-ai/poststudio-skills`; install id `plugin@marketplace` | https://code.claude.com/docs/en/plugin-marketplaces |
| Remote server entry `{"type": "http", "url": ...}`, `type` required, OAuth discovered from a 401 with `WWW-Authenticate`, sign-in through `/mcp`, no `Authorization` header allowed if OAuth is used | https://code.claude.com/docs/en/mcp |
| Plugins on the website, desktop and Cowork: Customize, Plugins, Add marketplace with `owner/repo`; bundled connectors are connected from the plugin page; plugin ZIP upload | https://claude.com/docs/plugins/overview |
| Skill ZIP upload at Customize, Skills; skills on Free to Enterprise; code execution needed; skill folder at ZIP top | https://support.claude.com/en/articles/12512180-use-skills-in-claude |
| Allowed domain, 30 MB file limit, Poststudio sign-in, recording | the design note in this repository, not a Claude page |

---

# Pack Poststudio (français)

Une seule installation donne à votre Claude le connecteur Poststudio (serveur MCP distant `poststudio`) et cinq skills qui lui apprennent à l'utiliser. L'agent tourne sur votre propre abonnement Claude. Le pack ne contient aucune clé.

## Installation

**Claude Code**

```
/plugin marketplace add postlight-ai/poststudio-skills
/plugin install poststudio@poststudio-workshop
```

Lancez `/mcp`, choisissez `poststudio` et connectez-vous dans le navigateur avec votre nom et le code de l'atelier. Chaque connexion a son propre espace : une nouvelle connexion repart sans maquette.

**Site web et application de bureau**

1. Ouvrez Personnaliser, puis Plugins.
2. Choisissez Ajouter, puis Ajouter une place de marché. Saisissez `postlight-ai/poststudio-skills`. Ajoutez le plugin `poststudio`.
3. Dans les connecteurs du plugin, connectez `poststudio` et identifiez-vous.
4. Activez l'exécution de code et la création de fichiers: Paramètres, Capacités. Sur Team et Enterprise, c'est le propriétaire qui l'active.

Si le plugin échoue: importez chaque dossier de `skills/` en ZIP (Personnaliser, Skills, Importer un skill), puis ajoutez un connecteur personnalisé avec l'URL `https://poststudio.postlight.ai/mcp`.

Les noms de menu en français sont indicatifs. Ils peuvent différer à l'écran.

## Un réglage réseau

Pour déposer un fichier de maquette dans la conversation, Claude l'envoie au connecteur depuis son espace de travail. Cet espace n'atteint par défaut que les sites de paquets. Autorisez le domaine `poststudio.postlight.ai` dans Paramètres, Capacités. Au-delà de 30 Mo, le dépôt ne marche pas. Claude vous donne alors un lien d'envoi qui ouvre une page de dépôt dans le navigateur.

## Ce qui est enregistré

Les sessions sont enregistrées sur notre serveur. Nous gardons les contrôles enregistrés, leurs versions, vos corrections et les appels d'outils de chaque session. Une maquette reste réservée à l'évaluation tant que son propriétaire n'a pas donné son accord écrit.
