# Lost Places

**Lost Places: Entdecke das Vergessene. Erlebe das Abenteuer.**

 Die App richtet sich an Urbex-Enthusiasten, Fotografen und Abenteuer­reisende, die abseits der üblichen Pfade einzigartige Entdeckungen machen möchten.
 Sie löst das Problem, geeignete und sichere Lost-Places-Standorte zu finden, indem sie geprüfte Infos, exakte Weg­beschreibungen und Community-Bewertungen bündelt


## Design
Füge hier am Ende die Screenshots deiner App ein (achte hierbei auf die Guidelines).

<p>
  <img src="./img/93705DFC-0FB0-4CA4-AFC7-F87DFB663315_4_5005_c.jpeg" width="200">
  <img src="./img/screen2.png" width="200">
  <img src="./img/screen3.png" width="200">
</p>


## Features


**Tipp: Du kannst diese Punkte auch am Anfang ausfüllen und mit der Zeit abhaken, sodass am Ende eine vollständige Liste entsteht.**

- [ ] Bilder aufnhemen
- [ ] Routenplaner
- [ ] Makierungen setzen 


## Technischer Aufbau
Die App ist nach dem MVVM-Architekturpattern mit einem Repository-Layer aufgebaut, um eine klare Trennung von UI, Logik und Datenzugriff zu gewährleisten.

#### Projektaufbau
Meine App basiert auf der MVVM-Architektur, wobei das Repository Pattern zum Einsatz kommt, um den Datenzugriff vom ViewModel zu entkoppeln. Dies sorgt für eine saubere Trennung der Verantwortlichkeiten und ermöglicht eine bessere Testbarkeit und Wartbarkeit der Anwendung.

#### Datenspeicherung
Die App nutzt das MVVM-Architekturpattern mit Repository Pattern. Zur Datenspeicherung kommen sowohl SwiftData (für lokale, offline-verfügbare Daten) als auch Firebase (für cloudbasierte Synchronisation) zum Einsatz.
Gespeichert werden:

- Profildaten der Nutzer (z. B. Name, Avatar, Einstellungen)

- Orte von Lost Places (inkl. Titel, Beschreibung, Bilder, GPS-Koordinaten)

Lokal mit SwiftData: Für schnellen Offline-Zugriff auf bereits geladene Daten.
Cloud mit Firebase: Um Daten geräteübergreifend zu synchronisieren und mit anderen zu teilen.


#### API Calls
Welche APIs verwendest du?

#### 3rd-Party Frameworks
Verwendest du Frameworks, die nicht von dir stammen? Bspw. Swift Packages für Firebase, fertige SwiftUI-Views o.Ä.? Gib diese hier an.


## Ausblick
Beschreibe hier, wo die Reise nach deinem Praxisprojekt hin geht. Was möchtest du in Zukunft noch ergänzen?

- [ ] Community anbindung
- [ ] Austausch von Erfahrungen
- [ ] Austausch von Bildern
