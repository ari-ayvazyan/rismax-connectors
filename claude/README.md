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

## English

Research Austrian law with sources: statutes in every version, Austrian case law, EU law and CJEU, citation network
and statistics, each result with its document number and a link to the official version. Sign in via OAuth on first
use. Content is in German. Not legal advice.

- Privacy: https://rismax.at/datenschutz · Terms: https://rismax.at/nutzungsbedingungen · Support: https://rismax.at/kontakt
