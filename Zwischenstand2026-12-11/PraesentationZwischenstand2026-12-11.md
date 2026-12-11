
# Zwischenstand: aktueller Projektfortschritt

## Frontend

### Technisches
+ genutzte Technologie: **Python Streamlit**
  + *Gründe:*
    + Nico: bereits Erfahrung damit im Nebenjob
    + viele Out-Of-The-Box - Möglichkeiten und vorgefertigte Elemente für ein schnelles, übersichtliches Layout
    + Integration von Plotly und Numpy möglich
    + Python als Hauptsprache: SQL-Einbindung, DB-Analyse und -abfrage sowie Frontend in einer gemeinsamen Sprache
    + einfachere Syntax als React-Frontends (Vite, ...) mit bspw. Typescript, ...

### Vorstellung
![Frontend_gesamt](frontend_gesamt.png)

> Hierbei handelt es sich nur um beispielhafte Darstellung mit den Werten aus Jan/Feb 2026.

+ **Sortierung** des Frontends **nach Standort**:
  + hier beispielhaft: **Biohydrometallurgisches Zentrum (BHMZ)**
  + Alle Sensoren je Standort werden in einer Gruppe aus Karten angezeigt.
  + Jede Karte (pro Standort) fasst eine gemessene Größe zusammen und listet darin alle Sensoren des Standorts auf, die diese Größe aufzeichnen.
  
+ **Ansicht: Kacheln:**
  + pro Karte:
    + ganz oben -> gemessene Größe
    + darunter: aktueller Wert je Sensor und Farbe des zugehörigen Graphen im jeweiligen Diagramm
    + anschließend: Diagramm mit x-Achse (zeitlicher Verlauf) und y-Achse (Messwerte)

+ **Filtermöglichkeiten:**
  + Einstellung des betrachteten Zeitraums (oben rechts) 
  > HIER FRAGE: Welche Zeiträume sollen noch dazu?


---

# Anregungen und Feedback
+ Integration einer Funktion zum Ausählen eines exakten Tages und einer Zeitspanne
+ extra Tab: Momentansicht der Momentanwerte (Tabelle aller Sensoren) als Extra-Tab
  + Kalenderauswahl integrieren -> rechts mit zur Zeitauswahl (individuell mit Datum und Zeit, s. Felix Heisels Website)
  + einzelnes Selektieren eines Sensors: bspw. soll bei Wettergeschwindigkeit nur einer der Sensoren dargestellt werden (Multi-Select)
+ dezentralisiertes Auslesen muss gewährleistet werden -> Auslesen der Daten entweder aus einer Quelle oder aber aus mehreren (Raspys) Quellen
+ Integration der 3D-Karte und Auswahl der Standorte
+ Aufzeichnen: Wie sieht generell das ganze System aus? -> Reinpacken in die Doku
+ Hinzufügen eines Extra-Tabs zum Hinzufügen neuer Sensoren -> einfache Bedienbarkeit für Menschen mit wenig IT-Kenntnis