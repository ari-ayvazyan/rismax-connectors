# RISmax für Claude Code

Recherche im österreichischen Recht mit Quellen über [RISmax](https://rismax.at): Bundes- und Landesrecht in der
Fassung zu jedem Stichtag mit wortgenauem Fassungsvergleich, Entscheidungen und Rechtssätze von VfGH, VwGH, OGH,
BVwG, LVwG und weiteren Gerichten, EU-Verordnungen und -Richtlinien mit EuGH-Rechtsprechung, Geschäftszahlen,
Zitiernetz (Folgejudikatur, meistzitierte Judikatur zu einer Norm) und Zählungen nach Jahr, Gericht und Ausgang.
Jedes Ergebnis trägt die Dokumentnummer und verlinkt die amtliche Fassung. Keine Rechtsberatung.

## Installation

```
/plugin marketplace add ari-ayvazyan/rismax-connectors
/plugin install rismax@rismax
```

Das Plugin verbindet den MCP-Server `https://rismax.at/mcp`. Beim ersten Werkzeugaufruf meldet sich Claude Code über
OAuth an: E-Mail-Adresse auf rismax.at bestätigen, kostenlos. Danach einfach eine Rechtsfrage stellen, etwa
„Wie lautete § 21 Abs. 7 BFA-VG am 1. Mai 2019?“ oder „Welche Folgejudikatur zitiert RS0078341?“. Der Skill
`rismax-recherche` gibt das Vorgehen und die Zitierregeln für ein Recherchememo vor.

## Was das Plugin enthält und sendet

- Einen Skill (Text) und die Adresse eines entfernten MCP-Servers. Das Plugin führt keinen Code aus, startet keine
  Prozesse, hat keine Hooks und ändert keine Einstellungen.
- Alle Werkzeuge lesen nur (öffentliche Rechtsdaten aus RIS und EUR-Lex); keines schreibt oder ändert etwas.
- An rismax.at gehen nur die Werkzeugaufrufe, die Claude sendet (etwa ein Suchbegriff, eine Geschäftszahl oder eine
  Dokumentnummer), nicht das Gespräch. Bei der Anmeldung die E-Mail-Adresse, die die Person auf rismax.at eingibt.
- rismax.at speichert Zugriffe samt IP-Adresse höchstens 30 Tage; Einzelheiten in der
  [Datenschutzerklärung](https://rismax.at/datenschutz).

## English

Research Austrian law with sources: statutes in every version, Austrian case law, EU law and CJEU, citation network
and statistics, each result with its document number and a link to the official version. Sign in via OAuth on first
use. Content is in German. Not legal advice.

What it contains and sends: one skill (text) and the address of a remote MCP server; no code, hooks or settings
changes. Every tool only reads public legal data. rismax.at receives only the tool calls Claude makes (e.g. a search
term or case number), not the conversation, and at sign-in the e-mail address the person enters. Access logs with IP
addresses are kept at most 30 days.

- Privacy: https://rismax.at/datenschutz · Terms: https://rismax.at/nutzungsbedingungen · Support: https://rismax.at/kontakt
