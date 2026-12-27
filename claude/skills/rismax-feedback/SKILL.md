---
name: rismax-feedback
description: Eine Rückmeldung an RISmax weitergeben, über das Werkzeug feedback des RISmax-Servers: einen Fehler, eine Frage, die RISmax nicht gut bearbeiten konnte, oder einen Vorschlag. Passt, wenn die Person RISmax Feedback geben möchte oder ein RISmax-Werkzeug nicht das Erwartete geliefert hat.
---

# Feedback an RISmax

Das Werkzeug `feedback` des RISmax-Servers nimmt Rückmeldungen für den Betreiber entgegen. Er liest sie, um
Datenbestand und Werkzeuge zu verbessern. Wer eine Antwort möchte, schreibt seine E-Mail-Adresse in den Text.

## Zustimmung vor dem Senden

Eine Rückmeldung geht nur mit ausdrücklichem Ja der Person an RISmax. Vor jedem Aufruf von `feedback` bekommt sie
den vollständigen Text samt Werkzeug und Anfrage zu sehen, dazu die Frage, ob genau das an den Betreiber von RISmax
(rismax.at) gesendet werden soll. Ohne Ja wird nichts gesendet; keine Antwort oder eine unklare Antwort ist kein Ja.
Das gilt für jede Rückmeldung einzeln, auch wenn ein Problem dem Modell selbst aufgefallen ist, und nach jeder
Änderung am Text erneut.

## Felder

- `kind`: `problem` (ein Werkzeug lieferte einen Fehler oder ein unbrauchbares Ergebnis), `gap` (eine Frage, die
  RISmax nicht gut bearbeiten kann, etwa weil eine Quelle, ein Gericht oder eine Funktion fehlt) oder `idea`
  (ein Vorschlag).
- `text`: was passiert ist oder fehlt und was erwartet wurde, bis 2000 Zeichen.
- `tool` und `query`: das Werkzeug und die Anfrage, um die es geht, soweit bekannt.
- `reporter`: `user`, wenn die Person um die Weitergabe gebeten hat; `agent`, wenn es dem Modell selbst
  aufgefallen ist und die Person dem Senden zugestimmt hat.

## Was eine Rückmeldung nützlich macht

Am leichtesten zu beheben ist eine Rückmeldung mit Werkzeug, Anfrage, dem gelieferten und dem erwarteten Ergebnis,
etwa: „`search` mit q=Mietzinsminderung Schimmel, coll=Justiz liefert keine OGH-Entscheidungen; erwartet wurden
Entscheidungen zu § 1096 ABGB.“ Geschäftszahlen, Normzitate und Dokumentnummern helfen beim Nachvollziehen.

Namen, Mandantendaten und Einzelheiten zum Sachverhalt braucht der Betreiber dafür nicht; sie
gehören weder in den Text noch in die Anfrage.

## Was gespeichert wird

Art, Text, Werkzeug und Anfrage, der Zeitpunkt, die KI-App und eine pseudonyme Kennung des Kontos. Telefonnummern,
IBANs, Sozialversicherungsnummern und lange Ziffernfolgen entfernt der Server vor dem Speichern aus dem Text; eine
E-Mail-Adresse bleibt, damit der Betreiber antworten kann. Einzelheiten stehen in der
Datenschutzerklärung von RISmax.
