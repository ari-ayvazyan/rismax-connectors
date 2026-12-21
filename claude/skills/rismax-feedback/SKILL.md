---
name: rismax-feedback
description: Eine Rückmeldung an RISmax weitergeben, über das Werkzeug feedback des RISmax-Servers: einen Fehler, eine Frage, die RISmax nicht gut bearbeiten konnte, oder einen Vorschlag. Passt, wenn die Person RISmax Feedback geben möchte oder ein RISmax-Werkzeug nicht das Erwartete geliefert hat.
---

# Feedback an RISmax

Das Werkzeug `feedback` des RISmax-Servers nimmt Rückmeldungen für den Betreiber entgegen. Er liest sie, um
Datenbestand und Werkzeuge zu verbessern. Wer eine Antwort möchte, schreibt seine E-Mail-Adresse in den Text. Ohne KI-App geht dasselbe über das Formular auf https://rismax.at/feedback.

## Felder

- `kind`: `problem` (ein Werkzeug lieferte einen Fehler oder ein unbrauchbares Ergebnis), `gap` (eine Frage, die
  RISmax nicht gut bearbeiten kann, etwa weil eine Quelle, ein Gericht oder eine Funktion fehlt) oder `idea`
  (ein Vorschlag).
- `text`: was passiert ist oder fehlt und was erwartet wurde, bis 2000 Zeichen.
- `tool` und `query`: das Werkzeug und die Anfrage, um die es geht, soweit bekannt.
- `reporter`: `user`, wenn die Person um die Weitergabe gebeten hat; `agent`, wenn es dem Modell selbst
  aufgefallen ist.

## Was eine Rückmeldung nützlich macht

Am leichtesten zu beheben ist eine Rückmeldung mit Werkzeug, Anfrage, dem gelieferten und dem erwarteten Ergebnis,
etwa: „`search` mit q=Mietzinsminderung Schimmel, coll=Justiz liefert keine OGH-Entscheidungen; erwartet wurden
Entscheidungen zu § 1096 ABGB.“ Geschäftszahlen, Normzitate und Dokumentnummern helfen beim Nachvollziehen.

Namen, Mandantendaten und Einzelheiten zum Sachverhalt braucht der Betreiber dafür nicht. Die Person sieht den Text
am besten vor dem Senden und entscheidet, was weitergeht.

## Was gespeichert wird

Art, Text, Werkzeug und Anfrage, der Zeitpunkt, die KI-App und eine pseudonyme Kennung des Kontos. Telefonnummern,
IBANs, Sozialversicherungsnummern und lange Ziffernfolgen entfernt der Server vor dem Speichern aus dem Text; eine
E-Mail-Adresse bleibt, damit der Betreiber antworten kann. Einzelheiten: https://rismax.at/datenschutz
