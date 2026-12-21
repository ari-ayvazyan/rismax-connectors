# RISmax für Claude Code

<!-- store:de: dieser Absatz ist auch die Beschreibung im ChatGPT-Store und im Microsoft-Paket (build-chatgpt.sh, build-microsoft.sh); Leerzeile = neuer Absatz -->
Recherche im österreichischen Recht und im EU-Recht mit Quellen, aus den offenen Daten des RIS und von EUR-Lex.

Quellen: Bundes- und Landesrecht in jeder Fassung; Entscheidungen und Rechtssätze von VfGH, VwGH, OGH, OLG und LG,
BVwG, AsylGH, LVwG, UVS, Vergabekontrolle und Datenschutzkommission; EGMR-Entscheidungen im RIS; alle geltenden
EU-Verordnungen und -Richtlinien, AEUV, EUV und Grundrechtecharta; Rechtsprechung von EuGH und EuG samt
Schlussanträgen. Laufend kommen weitere Quellen hinzu.

Funktionen: Gesetzesstellen zu einem Stichtag, wortgenauer Fassungsvergleich, Geschäftszahlen, Zitiernetz
(Folgejudikatur, meistzitierte Judikatur zu einer Norm), Zählungen nach Jahr, Gericht und Ausgang.

Jedes Ergebnis mit Dokumentnummer und Link auf die amtliche Fassung. Keine Rechtsberatung.
<!-- /store:de -->

## Installation

```
/plugin marketplace add ari-ayvazyan/rismax-connectors
/plugin install rismax@rismax
```

Das Plugin verbindet den MCP-Server `https://rismax.at/mcp`. Beim ersten Werkzeugaufruf meldet sich Claude Code über
OAuth an: E-Mail-Adresse auf rismax.at bestätigen, kostenlos. Danach einfach eine Rechtsfrage stellen, etwa
„Wie lautete § 21 Abs. 7 BFA-VG am 1. Mai 2019?“ oder „Welche Folgejudikatur zitiert RS0078341?“. Der Skill
`rismax-recherche` beschreibt das Vorgehen einer Rechtsrecherche und warum es hilft, die Zitiergrundsätze und eine
Gliederung für das Ergebnis. Mit `rismax-feedback` geht eine Rückmeldung an RISmax: ein Fehler, eine Frage, die
RISmax nicht gut bearbeiten kann, oder ein Vorschlag.

## Was das Plugin enthält und sendet

- Zwei Skills (Text) und die Adresse eines entfernten MCP-Servers. Das Plugin führt keinen Code aus, startet keine
  Prozesse, hat keine Hooks und ändert keine Einstellungen.
- Alle Werkzeuge lesen nur öffentliche Rechtsdaten; nur `feedback` speichert etwas: die Rückmeldung für den
  Betreiber, ohne Telefonnummern und ähnliche Kennungen (eine E-Mail-Adresse für eine Antwort bleibt).
- An rismax.at gehen nur die Werkzeugaufrufe, die Claude sendet (etwa ein Suchbegriff, eine Geschäftszahl oder eine
  Dokumentnummer), nicht das Gespräch. Bei der Anmeldung die E-Mail-Adresse, die die Person auf rismax.at eingibt.
- rismax.at speichert Zugriffe samt IP-Adresse höchstens 30 Tage; Einzelheiten in der
  [Datenschutzerklärung](https://rismax.at/datenschutz).

## English

<!-- store:en: this paragraph is also the English translation in the ChatGPT store (build-chatgpt.sh); blank line = new paragraph -->
Research Austrian and EU law with sources, from the official open data of the Austrian RIS and EUR-Lex.

Sources: federal and state law in every version; decisions and legal principles (Rechtssätze) of the Constitutional
Court (VfGH), the Supreme Administrative Court (VwGH), the Supreme Court (OGH), the higher regional and regional
courts, the Federal Administrative Court (BVwG), the Asylum Court, the regional administrative courts (LVwG), the
UVS tribunals, public procurement review and the Data Protection Commission; ECHR decisions held in the RIS; every
EU regulation and directive in force, the EU treaties and the Charter; case law of the CJEU and the General Court with
the Advocates General's opinions. New sources are added continuously.

Features: statutes as in force on a given date, word-by-word comparison of versions, case numbers, citation network
(later case law, the most cited decisions on a provision), counts by year, court and outcome.

Every result carries its document number and a link to the official version. Content in German. Not legal advice.
<!-- /store:en -->

Sign in via OAuth on first use.

What it contains and sends: two skills (text) and the address of a remote MCP server; no code, hooks or settings
changes. Every tool only reads public legal data, except `feedback`, which stores a note for the operator (identifiers
such as phone numbers removed; an e-mail address for an answer stays). rismax.at receives only the tool calls Claude makes (e.g. a search
term or case number), not the conversation, and at sign-in the e-mail address the person enters. Access logs with IP
addresses are kept at most 30 days.

- Privacy: https://rismax.at/datenschutz · Terms: https://rismax.at/nutzungsbedingungen · Support: https://rismax.at/kontakt
