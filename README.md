# RISmax Connectors

Plugins, die KI-Assistenten mit [RISmax](https://rismax.at) verbinden. Was RISmax kann und welche Daten das Plugin
sendet, steht in [`plugins/rismax-claude/README.md`](plugins/rismax-claude/README.md).

## Installation in Claude Code

```
/plugin marketplace add ari-ayvazyan/rismax-connectors
/plugin install rismax@rismax
```

## Aufbau

Jeder gemeinsame Text und jede gemeinsame Datei steht nur einmal im Repo, in `plugins/rismax-claude/`. Das ChatGPT-Plugin und der
Agent für Microsoft 365 Copilot werden daraus gebaut, damit keines mit veraltetem Inhalt ausgeliefert wird.

| Pfad | Inhalt |
| --- | --- |
| [`plugins/rismax-claude/`](plugins/rismax-claude) | das Claude-Plugin und die Quelle für alle: Name, Version, Beschreibung, Autor, Keywords (`.claude-plugin/plugin.json`), MCP-Server (`.mcp.json`), Skills, Logo (`.claude-plugin/icon.png`); in `README.md` die Store-Texte (Absätze `<!-- store:de -->` und `<!-- store:en -->`, Leerzeile = neuer Absatz) |
| [`store.json`](store.json) | Titel und Links nur für ChatGPT und Microsoft; das Claude-Plugin lässt sie weg |
| [`check-claude.sh`](check-claude.sh) | prüft die Regeln des Verzeichnisses von Anthropic und erklärt sie |
| [`claude/`](claude) | eingefrorener Ordner des alten Eintrags im Verzeichnis: nicht ändern; löschen, sobald der Eintrag deaktiviert ist |
| [`chatgpt/`](chatgpt) | nur, was es ausschließlich bei ChatGPT gibt: `openai.json` (Kurzbeschreibung, Fähigkeiten, Beispiel-Prompts, Kategorie, Farbe, Testfälle für die Prüfung, Release Notes, deutscher Untertitel) und `assets/icon.png` |
| [`build-chatgpt.sh`](build-chatgpt.sh) | baut aus beiden das ChatGPT/Codex-Plugin nach `dist/chatgpt` |
| [`microsoft/`](microsoft) | nur, was es ausschließlich bei Microsoft gibt: `m365.json` (App-ID, Kurzname, Kurzbeschreibungen, OAuth-Registrierung), `store.md` (Store-Texte nur für Microsoft), `rechercheweg.md` (Rechercheweg für Copilot) und `icons.mjs` (die zwei App-Icons aus dem Logo); Einrichtung, Test und Veröffentlichung in [`microsoft/README.md`](microsoft/README.md) |
| [`build-microsoft.sh`](build-microsoft.sh) | baut den Agenten für Microsoft 365 Copilot (App-Manifest, deklarativer Agent, MCP-Aktion, Icons) nach `dist/microsoft`; Anweisungen = der Skill + `microsoft/rechercheweg.md`, Gesprächseinstiege und Farbe aus `chatgpt/openai.json` |
| [`.claude-plugin/marketplace.json`](.claude-plugin/marketplace.json) | Claude-Code-Marketplace mit dem Plugin aus `plugins/rismax-claude/` |

## Neue Version

1. `version` in `plugins/rismax-claude/.claude-plugin/plugin.json` erhöhen (gilt für alle Plugins), bei ChatGPT die
   `release_notes` in `chatgpt/openai.json` anpassen, auf `main` pushen. Der Workflow `Plugins` legt das Release
   `v<version>` mit den Zips für ChatGPT und Microsoft an (Microsoft erst mit OAuth-Registrierung; einmal je Version).
2. Claude: den Workflow `Claude release` auf `main` von Hand starten. Er prüft das Plugin, legt `claude-v<version>` an
   und zieht den Branch `claude-release` auf diesen Commit vor. Nur der Workflow schreibt auf diesen Branch.

Das Verzeichnis von Anthropic folgt dem Branch `claude-release`, nicht `main`: ein Push auf `main` erreicht es nicht. Name, Titel
und Autor müssen bleiben, wie sie im Eintrag stehen; Webadressen (außer dem Datenschutz-Link), Codeblöcke und Befehle
gehören nicht in das Claude-Plugin, sonst lehnt das Verzeichnis jede spätere Textänderung ab. Solange ein Appeal zu
diesem Eintrag offen ist, keine neue Version veröffentlichen.

## Build

Jeder Push auf `main` prüft und baut alle Plugins (Workflow `Plugins`, ohne Secrets). Im Lauf liegen die
Artefakte `rismax-claude-<version>`, `rismax-chatgpt-<version>` und `rismax-microsoft-<version>`; jeder Download ist das Plugin-Zip mit den
Dateien im Wurzelverzeichnis. Das ChatGPT-Zip ins OpenAI-Plugin-Dashboard hochladen. Pushes auf andere Branches und Pull Requests werden
nur geprüft.

Lokal (bash, jq; für Microsoft auch node):

```
bash build-chatgpt.sh
cd dist/chatgpt && zip -X -r ../rismax-chatgpt.zip .
bash build-microsoft.sh
bash check-claude.sh
claude plugin validate ./plugins/rismax-claude
```

Plugin-Dateien unter MIT-Lizenz (`LICENSE`); die Nutzung des Dienstes richtet sich nach den
[Nutzungsbedingungen](https://rismax.at/nutzungsbedingungen) von rismax.at.
