# RISmax Connectors

Plugins, die KI-Assistenten mit [RISmax](https://rismax.at) verbinden. Was RISmax kann, wie man das Plugin
installiert und welche Daten es sendet, steht in [`claude/README.md`](claude/README.md).

## Aufbau

Jeder gemeinsame Text und jede gemeinsame Datei steht nur einmal im Repo, in `claude/`. Das ChatGPT-Plugin wird
daraus gebaut, damit keines der beiden mit veraltetem Inhalt ausgeliefert wird.

| Pfad | Inhalt |
| --- | --- |
| [`claude/`](claude) | das Claude-Code-Plugin und die Quelle für beide: Name, Version, Beschreibung, Autor, Links, Keywords (`.claude-plugin/plugin.json`), MCP-Server (`.mcp.json`), Skill, Logo (`.claude-plugin/icon.png`); in `README.md` die Store-Texte (Absätze `<!-- store:de -->` und `<!-- store:en -->`) |
| [`chatgpt/`](chatgpt) | nur, was es ausschließlich bei ChatGPT gibt: `openai.json` (Kurzbeschreibung, Fähigkeiten, Beispiel-Prompts, Kategorie, Farbe, Testfälle für die Prüfung, Release Notes, deutscher Untertitel) und `assets/icon.png` |
| [`build-chatgpt.sh`](build-chatgpt.sh) | baut aus beiden das ChatGPT/Codex-Plugin nach `dist/chatgpt` |
| [`.claude-plugin/marketplace.json`](.claude-plugin/marketplace.json) | Claude-Code-Marketplace mit dem Plugin aus `claude/` |

Eine neue Version: `version` in `claude/.claude-plugin/plugin.json` erhöhen (gilt für beide Plugins), bei ChatGPT
die `release_notes` in `chatgpt/openai.json` anpassen, auf `main` pushen. Der Workflow legt dann das Release
`v<version>` mit beiden Zips an (einmal je Version; Pushes ohne neue Version erzeugen kein Release).

## Build

Jeder Push auf `main` prüft und baut beide Plugins (Workflow `Plugins`, ohne Secrets). Im Lauf liegen die
Artefakte `rismax-claude-<version>` und `rismax-chatgpt-<version>`; jeder Download ist das Plugin-Zip mit den
Dateien im Wurzelverzeichnis. Das ChatGPT-Zip ins OpenAI-Plugin-Dashboard hochladen; das Claude-Plugin liest das
Plugin-Verzeichnis von Anthropic direkt aus `claude/` auf `main`. Pushes auf andere Branches und Pull Requests werden
nur geprüft.

Lokal (bash und jq):

```
bash build-chatgpt.sh
cd dist/chatgpt && zip -X -r ../rismax-chatgpt.zip .
claude plugin validate ./claude
```

Plugin-Dateien unter MIT-Lizenz (`LICENSE`); die Nutzung des Dienstes richtet sich nach den
[Nutzungsbedingungen](https://rismax.at/nutzungsbedingungen) von rismax.at.
