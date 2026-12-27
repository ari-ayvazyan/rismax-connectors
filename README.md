# RISmax Connectors

Plugins, die KI-Assistenten mit [RISmax](https://rismax.at) verbinden. Was RISmax kann und welche Daten das Plugin
sendet, steht in [`claude/README.md`](claude/README.md).

## Installation in Claude Code

```
/plugin marketplace add ari-ayvazyan/rismax-connectors
/plugin install rismax@rismax
```

## Aufbau

Jeder gemeinsame Text und jede gemeinsame Datei steht nur einmal im Repo, in `claude/`. Das ChatGPT-Plugin und der
Agent für Microsoft 365 Copilot werden daraus gebaut, damit keines mit veraltetem Inhalt ausgeliefert wird.

| Pfad | Inhalt |
| --- | --- |
| [`claude/`](claude) | das Claude-Code-Plugin und die Quelle für alle: Name, Version, Beschreibung, Autor, Keywords (`.claude-plugin/plugin.json`), MCP-Server (`.mcp.json`), Skill, Logo (`.claude-plugin/icon.png`); in `README.md` die Store-Texte (Absätze `<!-- store:de -->` und `<!-- store:en -->`) |
| [`links.json`](links.json) | Website, Doku, Support, Datenschutz, Nutzungsbedingungen für die Pakete von ChatGPT und Microsoft; nicht in `plugin.json`, weil das Plugin-Verzeichnis von Anthropic Textänderungen an Plugins mit Webadressen ablehnt |
| [`chatgpt/`](chatgpt) | nur, was es ausschließlich bei ChatGPT gibt: `openai.json` (Kurzbeschreibung, Fähigkeiten, Beispiel-Prompts, Kategorie, Farbe, Testfälle für die Prüfung, Release Notes, deutscher Untertitel) und `assets/icon.png` |
| [`build-chatgpt.sh`](build-chatgpt.sh) | baut aus beiden das ChatGPT/Codex-Plugin nach `dist/chatgpt` |
| [`microsoft/`](microsoft) | nur, was es ausschließlich bei Microsoft gibt: `m365.json` (App-ID, Kurzname, Kurzbeschreibung, OAuth-Registrierung), `rechercheweg.md` (Rechercheweg für Copilot) und `icons.mjs` (die zwei App-Icons aus dem Logo); Einrichtung, Test und Veröffentlichung in [`microsoft/README.md`](microsoft/README.md) |
| [`build-microsoft.sh`](build-microsoft.sh) | baut den Agenten für Microsoft 365 Copilot (App-Manifest, deklarativer Agent, MCP-Aktion, Icons) nach `dist/microsoft`; Anweisungen = der Skill + `microsoft/rechercheweg.md`, Gesprächseinstiege und Farbe aus `chatgpt/openai.json` |
| [`.claude-plugin/marketplace.json`](.claude-plugin/marketplace.json) | Claude-Code-Marketplace mit dem Plugin aus `claude/` |

Eine neue Version: `version` in `claude/.claude-plugin/plugin.json` erhöhen (gilt für alle Plugins), bei ChatGPT
die `release_notes` in `chatgpt/openai.json` anpassen, auf `main` pushen. Der Workflow legt dann das Release
`v<version>` mit den Zips an (Microsoft erst mit OAuth-Registrierung; einmal je Version; Pushes ohne neue Version erzeugen kein Release).

## Build

Jeder Push auf `main` prüft und baut alle Plugins (Workflow `Plugins`, ohne Secrets). Im Lauf liegen die
Artefakte `rismax-claude-<version>`, `rismax-chatgpt-<version>` und `rismax-microsoft-<version>`; jeder Download ist das Plugin-Zip mit den
Dateien im Wurzelverzeichnis. Das ChatGPT-Zip ins OpenAI-Plugin-Dashboard hochladen; das Claude-Plugin liest das
Plugin-Verzeichnis von Anthropic direkt aus `claude/` auf `main`. Pushes auf andere Branches und Pull Requests werden
nur geprüft.

Lokal (bash, jq; für Microsoft auch node):

```
bash build-chatgpt.sh
cd dist/chatgpt && zip -X -r ../rismax-chatgpt.zip .
bash build-microsoft.sh
claude plugin validate ./claude
```

Plugin-Dateien unter MIT-Lizenz (`LICENSE`); die Nutzung des Dienstes richtet sich nach den
[Nutzungsbedingungen](https://rismax.at/nutzungsbedingungen) von rismax.at.
