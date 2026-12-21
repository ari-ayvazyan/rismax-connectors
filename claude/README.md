# RISmax für Claude Code

<!-- store:de: dieser Absatz ist auch die deutsche Beschreibung im ChatGPT-Store (build-chatgpt.sh) -->
Recherche im österreichischen Recht und im EU-Recht mit Quellen. RISmax durchsucht die offenen Daten des
Rechtsinformationssystems des Bundes (RIS) und von EUR-Lex: Bundesrecht und Landesrecht in jeder Fassung;
Entscheidungen und Rechtssätze von VfGH, VwGH und OGH, der Oberlandes- und Landesgerichte, des BVwG, des
Asylgerichtshofs, der Landesverwaltungsgerichte, der Unabhängigen Verwaltungssenate, der Vergabekontrolle (BVA,
Vergabekontrollsenate) und der Datenschutzkommission sowie die Entscheidungen des EGMR im RIS; alle geltenden
EU-Verordnungen und -Richtlinien, AEUV, EUV und Grundrechtecharta und die Rechtsprechung von EuGH und EuG samt
Schlussanträgen. Laufend kommen weitere Quellen hinzu, die hier nicht alle aufgezählt sind. Gesetzesstellen zu einem
Stichtag, wortgenauer Fassungsvergleich, Geschäftszahlen, Zitiernetz (Folgejudikatur, meistzitierte Judikatur zu einer
Norm) und Zählungen nach Jahr, Gericht und Ausgang. Jedes Ergebnis mit Dokumentnummer und Link auf die amtliche
Fassung der Datenquelle. Keine Rechtsberatung.
<!-- /store:de -->

## Installation

```
/plugin marketplace add ari-ayvazyan/rismax-connectors
/plugin install rismax@rismax
```

Das Plugin verbindet den MCP-Server `https://rismax.at/mcp`. Beim ersten Werkzeugaufruf meldet sich Claude Code über
OAuth an: E-Mail-Adresse auf rismax.at bestätigen, kostenlos. Danach einfach eine Rechtsfrage stellen, etwa
„Wie lautete § 21 Abs. 7 BFA-VG am 1. Mai 2019?“ oder „Welche Folgejudikatur zitiert RS0078341?“. Der Skill
`rismax-recherche` lässt Claude die Dokumentation des Servers lesen (Vorgehen, Zitierformen, Vorlage für ein
Recherchememo) und nur zitieren, was es selbst gelesen hat.

## Was das Plugin enthält und sendet

- Einen Skill (Text) und die Adresse eines entfernten MCP-Servers. Das Plugin führt keinen Code aus, startet keine
  Prozesse, hat keine Hooks und ändert keine Einstellungen.
- Alle Werkzeuge lesen nur öffentliche Rechtsdaten; keines schreibt oder ändert etwas.
- An rismax.at gehen nur die Werkzeugaufrufe, die Claude sendet (etwa ein Suchbegriff, eine Geschäftszahl oder eine
  Dokumentnummer), nicht das Gespräch. Bei der Anmeldung die E-Mail-Adresse, die die Person auf rismax.at eingibt.
- rismax.at speichert Zugriffe samt IP-Adresse höchstens 30 Tage; Einzelheiten in der
  [Datenschutzerklärung](https://rismax.at/datenschutz).

## English

<!-- store:en: this paragraph is also the ChatGPT store long description (build-chatgpt.sh) -->
Research Austrian and EU law with sources. RISmax searches the official open data of the Austrian legal information
system (RIS) and of EUR-Lex: federal and state law in every version; decisions and legal principles (Rechtssätze) of
the Constitutional Court (VfGH), the Supreme Administrative Court (VwGH) and the Supreme Court (OGH), the higher
regional and regional courts, the Federal Administrative Court (BVwG), the Asylum Court, the regional administrative
courts (LVwG), the independent administrative tribunals (UVS), the public procurement review bodies and the Data
Protection Commission, plus the decisions of the European Court of Human Rights held in the RIS; every EU regulation
and directive in force, the EU treaties and the Charter of Fundamental Rights, and the case law of the CJEU and the
General Court with the Advocates General's opinions. New sources are added continuously and are not all listed here.
It reads statutes as in force on a given date, compares versions word by word, resolves case numbers, follows the
citation network (which later decisions cite a decision, the most cited case law on a provision) and counts decisions
by year, court and outcome. Every result carries its document number and a link to the official version of its source.
For lawyers and anyone researching Austrian law. Content is in German. Not legal advice.
<!-- /store:en -->

Sign in via OAuth on first use.

What it contains and sends: one skill (text) and the address of a remote MCP server; no code, hooks or settings
changes. Every tool only reads public legal data. rismax.at receives only the tool calls Claude makes (e.g. a search
term or case number), not the conversation, and at sign-in the e-mail address the person enters. Access logs with IP
addresses are kept at most 30 days.

- Privacy: https://rismax.at/datenschutz · Terms: https://rismax.at/nutzungsbedingungen · Support: https://rismax.at/kontakt
