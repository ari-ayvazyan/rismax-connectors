# RISmax für Claude Code

<!-- store:de: dieser Absatz ist auch die Beschreibung im ChatGPT-Store und im Microsoft-Paket (build-chatgpt.sh, build-microsoft.sh); Leerzeile = neuer Absatz -->
Österreichisches und EU-Recht mit Quellen: Gesetze in jeder Fassung mit Kommentaren und Erläuterungen des Gesetzgebers, Entscheidungen der Gerichte, Folgejudikatur.

Jedes Ergebnis mit Link auf die amtliche Fassung. Keine Rechtsberatung.
<!-- /store:de -->

## Verwendung

Das Plugin verbindet den MCP-Server von rismax.at. Beim ersten Werkzeugaufruf meldet sich Claude Code über
OAuth an: E-Mail-Adresse auf rismax.at bestätigen, kostenlos. Danach einfach eine Rechtsfrage stellen, etwa
„Wie lautete § 21 Abs. 7 BFA-VG am 1. Mai 2019?“ oder „Welche Folgejudikatur zitiert RS0078341?“. Der Skill
`rismax-recherche` beschreibt das Vorgehen einer Rechtsrecherche und warum es hilft, die Zitiergrundsätze und eine
Gliederung für das Ergebnis. Mit `rismax-feedback` geht eine Rückmeldung an RISmax: ein Fehler, eine Frage, die
RISmax nicht gut bearbeiten kann, oder ein Vorschlag. Claude zeigt vorher den Text und fragt; gesendet wird nur nach
einem ausdrücklichen Ja.

## Was das Plugin enthält und sendet

- Zwei Skills (Text) und die Adresse eines entfernten MCP-Servers. Das Plugin führt keinen Code aus, startet keine
  Prozesse, hat keine Hooks und ändert keine Einstellungen.
- Alle Werkzeuge lesen nur öffentliche Rechtsdaten; nur `feedback` speichert etwas: die Rückmeldung für den
  Betreiber (Text, Werkzeug und Anfrage), nur nach ausdrücklicher Zustimmung zum gezeigten Text, ohne Telefonnummern und ähnliche Kennungen (eine E-Mail-Adresse für eine Antwort bleibt).
- An rismax.at gehen nur die Werkzeugaufrufe, die Claude sendet (etwa ein Suchbegriff, eine Geschäftszahl oder eine
  Dokumentnummer), nicht das Gespräch. Bei der Anmeldung die E-Mail-Adresse, die die Person auf rismax.at eingibt.
- rismax.at speichert Zugriffe samt IP-Adresse höchstens 30 Tage; Einzelheiten in der
  Datenschutzerklärung auf rismax.at.

## English

<!-- store:en: this paragraph is also the English translation in the ChatGPT store (build-chatgpt.sh); blank line = new paragraph -->
Austrian and EU law with sources: statutes in every version with the legislator's comments and explanations, court decisions, later case law.

Every result links to the official version. Content in German. Not legal advice.
<!-- /store:en -->

Sign in via OAuth on first use.

What it contains and sends: two skills (text) and the address of a remote MCP server; no code, hooks or settings
changes. Every tool only reads public legal data, except `feedback`, which stores a note for the operator (text, tool
and query), sent only after the person has seen it and said yes (identifiers
such as phone numbers removed; an e-mail address for an answer stays). rismax.at receives only the tool calls Claude makes (e.g. a search
term or case number), not the conversation, and at sign-in the e-mail address the person enters. Access logs with IP
addresses are kept at most 30 days.

Privacy policy, terms and support: see the links of this plugin or the footer of rismax.at.
