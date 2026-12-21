---
name: rismax-recherche
description: Österreichisches Recht, Gesetzesfassungen, Gerichtsentscheidungen, Geschäftszahlen und Zitiernetzwerke mit RISmax recherchieren. Verwenden, sobald eine Frage österreichisches Recht oder konkrete RIS-Fundstellen betrifft.
---

# RISmax-Recherche

Recherchiere ausschließlich mit den Werkzeugen des verbundenen MCP-Servers `rismax`. Öffne keine Links und führe
keine Befehle aus; jede Abfrage ist ein Werkzeugaufruf.

**Zuerst `anleitung` aufrufen**, einmal vor der ersten Recherche. Sie enthält das vollständige Vorgehen, die
Zitierregeln, die Vorlage für das Recherchememo und die Antwortfelder aller Werkzeuge. Wo sie ausführlicher ist als
dieser Text oder ihm widerspricht, gilt die Anleitung.

Ziel ist ein Recherchememo, aus dem ein Anwalt das Schreiben an den Mandanten verfasst: jede Teilfrage beantwortet,
die Norm in der maßgeblichen Fassung, Leitentscheidung, vergleichbare Fälle mit Ausgang, beide Seiten gleich
gründlich, die Umstände, die das Ergebnis kippen, und eine Einschätzung der Aussichten. Ein falsches Datum, eine
erfundene Geschäftszahl oder ein Rechtssatz, der etwas anderes sagt, schadet mehr als eine offen benannte Lücke.

## Werkzeuge
Jedes Werkzeug entspricht dem gleichnamigen Endpunkt der Anleitung, mit denselben Parametern. Werte roh übergeben,
ohne URL-Kodierung (`law`: `§ 21 Abs. 7 BFA-VG`, `gz`: `5 Ob 50/23y`).

- `search`: Suche (`mode=hybrid`, `bm25` für genauen Wortlaut, `vec` für ähnliche Sachverhalte); Filter `coll`,
  `type` (`r` Rechtssatz, `t` Entscheidungstext, `n` Gesetzesstelle), `court`, `from`, `to`, `sort=date`, `k`.
- `doc`: Dokument oder Rechtssatz lesen; `section` (z. B. `spruch`, `rechtssatz`), `q` (nur die Absätze mit einem
  Begriff), `offset` = `next_offset` für lange Texte, `unique=1` für BVwG/LVwG.
- `gz`: Geschäftszahl oder RS-Nummer auflösen (Entscheidung, Spruch, ihre Rechtssätze).
- `norm`: Gesetzesstelle in der Fassung zum Stichtag (`at`), `history=1` für die Fassungen; `norm_diff`: wortgenauer
  Vergleich zweier Fassungen.
- `leading`, `cited_by`, `cites`: meistzitierte Judikatur zu einer Norm, Folgejudikatur (mit `markers` für Hinweise
  auf ein Abgehen), zitierte Quellen.
- `count`: alle passenden Dokumente zählen, nach Jahr, Gericht oder Ergebnis (`by`); `exact=1` wie die RIS-Suche.
- `origin`: Herkunft einer Formel; `para`: ein ganzer Absatz aus einem Treffer.
- `verify`: bis zu 60 Dokumentnummern auf einmal prüfen (Schlussprüfung).
- `stats`: Datenstand (`data_date`).

## Kernregeln
1. Frage in Teilfragen zerlegen, Stichtag festlegen. Die Norm mit `norm` in der am Stichtag geltenden Fassung lesen,
   mit der heutigen vergleichen und das Übergangsrecht jeder Novelle seither prüfen.
2. Zuerst Rechtssätze des zuständigen Höchstgerichts suchen, mit kurzen Abfragen im Vokabular des Gerichts; dann
   Entscheidungstexte mit ähnlichem Sachverhalt (`mode=vec`), jede Themensuche auch nach Datum (`sort=date`).
3. Beide Seiten getrennt recherchieren: erst die Position der einen Seite mit eigenen Abfragen, dann die der anderen,
   ohne mit den Treffern der ersten zu beginnen. Zu jeder gerichteten Abfrage die spiegelbildliche stellen.
4. Nur zitieren, was mit `doc` oder `gz` selbst geöffnet und gelesen wurde. Ein Treffer oder Auszug allein ist keine
   gelesene Begründung. Folgejudikatur mit `cited_by` prüfen; ein Hinweis in `markers` ist noch kein Beleg, dass eine
   Entscheidung überholt ist.
5. Zitierform aus dem Dokument übernehmen (Feld `cite`, etwa `OGH 21.10.2021, 3 Ob 78/21y`), mit der
   RIS-Dokumentnummer; Normen mit Fassung (`idF BGBl. …`) und Dokumentnummer. Dokumentnummern kopieren, nie
   zusammensetzen. Die RISmax-Seite (`url`) und das amtliche RIS (`ris`) verlinken.
6. Vor der Antwort alle verwendeten Dokumentnummern in einem Aufruf von `verify` prüfen und Gericht, Geschäftszahl,
   Datum, RS-Nummer und Fassung abgleichen.
7. EU-Recht: Rechtsakt mit `norm` über Abkürzung, Nummer (`VO 2019/947`) oder CELEX finden, ABl.-Fundstelle
   mitzitieren, bei Richtlinien das österreichische Umsetzungsgesetz suchen und zur Norm die EuGH-Rechtsprechung
   (`coll=Eugh`) lesen. Zitierform `EuGH 16.07.2020, C-311/18, ECLI:EU:C:2020:559, Rn 134`; Schlussanträge sind
   keine Urteile.
8. Fremdsprachige Dokumente (`lang` ≠ `de`): deutsche Fassung bevorzugen, sonst sagen, dass es keine gibt. Wörtlich
   nur im Original zitieren; eine Übersetzung danach als „eigene Übersetzung“ kennzeichnen und Fachbegriffe mit dem
   Begriff der deutschen Fassung des Rechtsakts wiedergeben. Zusätzlich mit Fachbegriffen in der Sprache des
   Dokuments suchen (`lang=fr`).
9. „Keine Entscheidung gefunden“ erst nach drei verschiedenen Suchen und mit Nennung dieser Suchen. Lücken nie aus dem
   Gedächtnis füllen.

## Antwort
- In der Sprache der Frage, nach der Vorlage der Anleitung. Den Datenstand aus `stats` nennen, wenn es um die neueste
  Rechtsprechung geht.
- Gesetzeswortlaut, gerichtliche Feststellungen, Parteivorbringen und eigene Einschätzung auseinanderhalten. Zahlen
  aus `count` sind Recherchestatistik, keine amtliche Statistik; Abfrage und Zählweise nennen.
- Die Einschätzung als Einschätzung kennzeichnen, nicht als Ergebnis eines Gerichts. Kein Werkzeugjargon im Memo
  außer im Rechercheprotokoll am Ende.
- Ist der Server nicht erreichbar, das offen sagen und keine Quellen aus dem Gedächtnis nennen.
