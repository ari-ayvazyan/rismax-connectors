# RISmax Connectors

Plugins, die KI-Assistenten mit [RISmax](https://rismax.at) verbinden: Recherche im österreichischen Recht mit
Quellen aus den offenen Daten des RIS und von EUR-Lex.

- Bundes- und Landesrecht in der Fassung zu jedem Stichtag, wortgenauer Fassungsvergleich
- Entscheidungen und Rechtssätze von VfGH, VwGH, OGH/Justiz, BVwG, LVwG und weiteren Gerichten
- EU-Verordnungen und -Richtlinien, AEUV/EUV/Grundrechtecharta, EuGH und EuG
- Geschäftszahlen und RS-Nummern auflösen, Zitiernetz (Folgejudikatur, meistzitierte Judikatur zu einer Norm)
- Zählungen nach Jahr, Gericht und Ausgang

Jedes Ergebnis trägt die Dokumentnummer und verlinkt die amtliche Fassung. Keine Rechtsberatung.

Beide Plugins verbinden den MCP-Server `https://rismax.at/mcp`. Die Anmeldung läuft über OAuth (E-Mail-Adresse
bestätigen, kostenlos); im Repo steht kein Schlüssel.

## Inhalt

| Ordner | Plugin |
| --- | --- |
| [`claude/`](claude) | Claude Code (`.claude-plugin/plugin.json`, `.mcp.json`, Skill `rismax-recherche`) |
| [`chatgpt/`](chatgpt) | ChatGPT / Codex (`plugin.json`, `.codex-plugin/plugin.json`, `mcp.json`, `.mcp.json`, Skill) |
| [`.claude-plugin/marketplace.json`](.claude-plugin/marketplace.json) | Claude-Code-Marketplace mit dem Plugin aus `claude/` |

Der Skill `skills/rismax-recherche/SKILL.md` ist in beiden Plugins gleich; der Workflow prüft das.

## Build

Jeder Push auf `master` prüft und baut beide Plugins (Workflow `Plugins`, ohne Secrets). Im Lauf liegen die
Artefakte `rismax-chatgpt-<version>` und `rismax-claude-<version>`; jeder Download ist das Plugin-Zip mit den Dateien
im Wurzelverzeichnis. Pushes auf andere Branches und Pull Requests werden nur geprüft.

## Claude Code

```
/plugin marketplace add ari-ayvazyan/rismax-connectors
/plugin install rismax@rismax
```

Beim ersten Werkzeugaufruf meldet sich Claude Code über OAuth bei rismax.at an (`/mcp` zeigt den Status).
Lokal testen: `claude --plugin-dir ./claude`. Prüfen: `claude plugin validate ./claude`.

## ChatGPT / Codex

Das Artefakt `rismax-chatgpt-<version>` aus dem letzten Lauf auf `master` ins OpenAI-Plugin-Dashboard hochladen.
Lokal:

```
cd chatgpt && zip -X -r ../rismax-chatgpt-<version>.zip .codex-plugin .mcp.json mcp.json plugin.json skills assets
```

Bei jeder Änderung `version` in `chatgpt/plugin.json` und `chatgpt/.codex-plugin/plugin.json` gleich erhöhen.

## English

Plugins that connect AI assistants to RISmax: research Austrian law (federal and state law in every version, case
law of the Austrian courts, EU law and CJEU) with document numbers and links to the official version. `claude/` is
the Claude Code plugin, `chatgpt/` the ChatGPT/Codex plugin; both use the MCP server `https://rismax.at/mcp` with
OAuth sign-in. Content is in German. Not legal advice.

## Links

- Website: https://rismax.at
- Privacy: https://rismax.at/datenschutz
- Terms: https://rismax.at/nutzungsbedingungen
- Support: https://rismax.at/kontakt

Plugin-Dateien unter MIT-Lizenz (`LICENSE`); die Nutzung des Dienstes richtet sich nach den Nutzungsbedingungen von
rismax.at.
