# RISmax für Microsoft 365 Copilot

Ein deklarativer Agent für Microsoft 365 Copilot, dessen Aktion der MCP-Server `https://rismax.at/mcp` ist.
`build-microsoft.sh` baut das App-Paket aus den gemeinsamen Dateien (siehe Kopf des Skripts); hier liegt nur, was es
ausschließlich bei Microsoft gibt:

| Datei | Inhalt |
| --- | --- |
| `m365.json` | App-ID (GUID, bleibt für immer gleich), Kurzname für die Aktion (höchstens 20 Zeichen), Kurzbeschreibung deutsch und englisch (höchstens 80), OAuth-Registrierung |
| `store.md` | die Store-Texte nur für Microsoft, deutsch und englisch: Zielgruppe, unterstützte Produkte, Voraussetzungen, Einschränkungen, Links; der Build hängt sie an die gemeinsamen Store-Absätze an |
| `icons.mjs` | erzeugt beim Build `color.png` (192×192) und `outline.png` (32×32, weißes § auf transparent) aus `plugins/rismax-claude/.claude-plugin/icon.png` |
| `rechercheweg.md` | der Rechercheweg mit den Werkzeugen, nur für Copilot; der Build hängt ihn an den Skill an. Er beschreibt, welcher Schritt zu welchem Ergebnis führt, und erteilt keine Befehle |

Das Paket (`dist/microsoft`, gezippt) enthält `manifest.json` (App-Manifest 1.30), `declarativeAgent.json`
(Agent-Manifest 1.9: Name, Beschreibung, Anweisungen = der Skill + `rechercheweg.md`, zusammen höchstens 8000 Zeichen, Gesprächseinstiege = die
ChatGPT-Beispiel-Prompts, Antwortmodus „Think deeper“ als Voreinstellung, die Nutzer ändern können),
`ai-plugin.json` (Plugin-Manifest 2.4: Runtime `RemoteMCPServer`, die Werkzeuge holt Copilot zur Laufzeit vom
Server, `functions: []` und `run_for_functions: ["*"]`), `en.json` (die englischen Texte; `localizationInfo` im Manifest:
Standardsprache `de`, dazu `en`) und die beiden Icons. Name, Beschreibung und Gesprächseinstiege des Agenten selbst sind nur
deutsch. Neben dem Paket liegen in `dist/microsoft-store/` `de.html` und `en.html`, die Beschreibungen für Partner Center.

## Einmalig: OAuth-Registrierung

**Angelegt am 27.12.2026** im Teams Developer Portal des itdo-Tenants (statischer Weg unten), Name `RISmax`. Die Seite
öffnet sich erst, wenn der Tenant ein Abo mit Teams hat (Business Basic genügt, auch der Testmonat); ohne meldet sie „The
dependent service could not complete the request“.

Copilot meldet sich mit OAuth bei rismax.at an. Das Plugin-Manifest nennt dafür nur die ID einer
OAuth-Konfiguration (`reference_id`), die im Microsoft-Konto des Herausgebers liegt; Client-Daten und Tokens
speichert Microsoft selbst. Die ID ist kein Geheimnis und kommt nach dem Anlegen in `m365.json` unter
`oauth.referenceId`.

### Dynamische Registrierung (empfohlen)

rismax.at registriert Clients selbst (`https://rismax.at/oauth/register`, RFC 7591) und gibt dabei das Client-Secret
aus, das Microsoft verlangt. Microsoft findet den Server über `https://rismax.at/.well-known/oauth-protected-resource`
und `https://rismax.at/.well-known/oauth-authorization-server`. Die Konfiguration legt eines dieser Werkzeuge an:

- Microsoft 365 Agents Toolkit (VS Code): Agent → Aktion hinzufügen → „Mit einem MCP-Server starten“ →
  `https://rismax.at/mcp` → Authentifizierung „OAuth (mit dynamischer Registrierung)“.
- Work IQ Dev Tools: `wiqd agent add action --mcp-server-url https://rismax.at/mcp --mcp-auth-type oauth-dynamic`.

Das Werkzeug registriert einen Client bei rismax.at, legt die Konfiguration an und schreibt ihre ID in sein
`ai-plugin.json`; diese ID in `m365.json` übernehmen (das übrige Projekt des Werkzeugs wird nicht gebraucht, das Paket
baut `build-microsoft.sh`). Das Teams Developer Portal kann laut Microsoft noch keine dynamische Registrierung.

### Statische Registrierung (Ausweichweg)

Im [Teams Developer Portal](https://dev.teams.microsoft.com/tools) unter **Tools → OAuth client registration →
New OAuth client registration**:

- Registration name: `RISmax`; Base URL: `https://rismax.at/mcp`
- Restrict usage by org: **Any Microsoft 365 organization** (für einen öffentlichen Agenten)
- Restrict usage by app: **Any Teams app** (an eine App-ID gebunden scheitern laut Doku alle Aufrufe mit 404)
- Client ID: `oauth.clientId` aus `m365.json`, ein Client mit Secret (`client_secret_post`) für Microsofts Rücksprungadresse
  `https://teams.microsoft.com/api/platform/v1.0/oAuthRedirect`, von `https://rismax.at/oauth/register`
- Client secret: das Secret aus derselben Registrierung. rismax.at prüft es, ein Platzhalter scheitert mit 401. Es
  steht nur im Developer Portal und gehört nicht in dieses Repo; geht es verloren, einen neuen Client registrieren und
  Client ID und Secret im Portal ersetzen (die `reference_id` bleibt).
- Client password authentication method: Request body parameters
- Authorization endpoint: `https://rismax.at/oauth/authorize`; Token endpoint und Refresh endpoint:
  `https://rismax.at/oauth/token`; Scope: `rismax`; PKCE: an

## Testen

Voraussetzungen: ein Microsoft-365-Konto mit Copilot-Zugang und im Tenant erlaubtes Hochladen eigener Apps (Teams
Admin Center → Teams-Apps → Einrichtungsrichtlinien → Global → „Benutzerdefinierte Apps hochladen“).

```
bash build-microsoft.sh
cd dist/microsoft && zip -X -r ../rismax-microsoft.zip .
```

Das Zip in Teams oder Microsoft 365 unter **Apps → Apps verwalten → App hochladen** hochladen, dann in
[Microsoft 365 Copilot Chat](https://m365.cloud.microsoft/chat) den Agenten wählen und bei der ersten Frage bei
rismax.at anmelden (E-Mail-Adresse bestätigen, oder für Tests der Review-Login). Prüfen lässt sich das Paket mit
Microsofts Work IQ Dev Tools: `wiqd agent validate --mode package --package-file dist/rismax-microsoft.zip`.

## Veröffentlichen

- **Eine Organisation:** das Zip im Microsoft 365 Admin Center bzw. Teams Admin Center hochladen (Organisationskatalog).
- **Öffentlich (Microsoft Marketplace / Agent Store):** über Partner Center, Angebotstyp „Microsoft 365- und
  Copilot-Programm“, mit verifiziertem Herausgeberkonto; vorher das genaue Zip mit `wiqd` validieren. Die Listings (Deutsch und Englisch)
  bekommen als Zusammenfassung die Kurzbeschreibung und als Beschreibung `dist/microsoft-store/<sprache>.html`: Texte in
  Paket und Partner Center müssen gleich sein, und die Sprachen dort dieselben wie im Manifest. Jede
  Organisation installiert den Agenten danach selbst, die Nutzer melden sich bei rismax.at an.

Neue Versionen: `version` in `plugins/rismax-claude/.claude-plugin/plugin.json` erhöhen (gilt für alle Plugins); das Zip des Releases
neu hochladen. Werkzeuge und Datenbestand ändern sich ohne neues Paket, weil Copilot die Werkzeuge zur Laufzeit vom
Server liest.

## Quellen (Microsoft Learn, Stand Dezember 2026)

- Plugin-Manifest 2.4: https://learn.microsoft.com/de-de/microsoft-365/copilot/extensibility/plugin-manifest-2.4
- Agent-Manifest 1.9: https://learn.microsoft.com/de-de/microsoft-365/copilot/extensibility/declarative-agent-manifest-1.9
- MCP-Plugins: https://learn.microsoft.com/de-de/plugins/build-mcp-plugins ·
  https://learn.microsoft.com/de-de/plugins/plugin-dynamic-tool-discovery
- OAuth: https://learn.microsoft.com/de-de/plugins/plugin-authentication-oauth ·
  https://learn.microsoft.com/de-de/plugins/plugin-authentication-dynamic-client-registration
- App-Manifest: https://learn.microsoft.com/de-de/microsoft-365/extensibility/schema/
- Veröffentlichen: https://learn.microsoft.com/de-de/plugins/publish-plugin-publicly
