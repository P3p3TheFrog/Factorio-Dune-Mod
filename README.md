# Factorio Dune Mod - The Spice Planet

![alt text](https://github.com/P3p3TheFrog/Factorio-Dune-Mod/blob/main/a501e6b1-f7d5-4ad2-bf44-8ac624fae9dc.webp)

The Factory must grow, the spice must flow

English translation yet to come.

Eine kleine Mod die Arrakis und Spice zu Factorio hinzufügt.

Nutze das seltene Erz um bessere Module, Raketenantriebe und vieles mehr zu bauen.

Arrakis ist sehr ressourcenarm und stellt eine große Endgame Challenge dar.


# Changelog – Arrakis - Der Gewürzplanet (spice-planet)

Alle wichtigen Änderungen an der Mod Arrakis - Der Gewürzplanet (spice-planet) für Factorio 2.1 (Space Age & Quality).

### **[0.5.14]**

Behoben:

fuel_value für pure-spice-fuel ergänzt: Der Brennwert (fuel_value) von thruster-fuel (bzw. ein Fallback von 100kJ) wird nun auf pure-spice-fuel übertragen, sodass die Schubberechnung des Spice-Raketenantriebs in der Faktoripedia und im Spiel korrekt funktioniert und nicht mehr 0 N anzeigt.

Oxidator-Brennwert abgesichert: Falls thruster-oxidizer keinen eigenen fuel_value definiert hat, wird 100kJ gesetzt.

Geändert:

10-fache Triebwerksleistung wiederhergestellt: Sowohl fluid_usage als auch effectivity in min_performance und max_performance des spice-thruster wurden wieder sauber auf Faktor 10 skaliert.

### [0.5.13]

Geändert:
Anpassung der effectivity-Skalierung: Die effectivity-Skalierung in min_performance und max_performance des spice-thruster wurde testweise auf Faktor 2 begrenzt (bei weiterhin 10-fachem fluid_usage), um einen möglichen Überlauf oder Clamping bei der Schubanzeige in der Faktoripedia auszuschließen.

### [0.5.12]

Behoben:
Fluid-Eigenschaften von pure-spice-fuel vervollständigt: max_temperature = 1000 und heat_capacity = "1kJ" wurden ergänzt.

Prototyp-Bereinigung: Ungültige/eigene thrust-Felder aus min_performance und max_performance des spice-thruster wurden entfernt, da Factorio Space Age diese Felder in den Performance-Punkten nicht auswertet.

### [0.5.11]

Geändert:

Schub-Parameter beim Spice-Raketenantrieb: Explizite thrust-Werte (5990000000 bzw. 61000000000, entsprechend dem 10-fachen Basiswert) wurden zu min_performance und max_performance hinzugefügt.

### [0.5.1 – 0.5.10] – Spice-Raketenantrieb & Treibstoff-Produktion

Hinzugefügt:

Spice-Raketenantrieb (spice-thruster): Hochleistungstriebwerk für Raumplattformen mit 10-fachem Schub im Vergleich zum Standard-Raketentriebwerk; nutzt pure-spice-fuel als Treibstoff und water als Oxidator.

Flüssiger Treibstoff (pure-spice-fuel): Neuer Treibstoff für den Spice-Raketenantrieb.

Spice-Treibstoff-Fabrik (spice-fuel-factory): 3×3-Verarbeitungsgebäude, das pure-spice in flüssigen pure-spice-fuel umwandelt.

Technologie (spice-thruster): Forschungszweig zum Freischalten der Spice-Treibstoff-Fabrik, des Treibstoffs und des Spice-Raketenantriebs.

### [0.4.0] – Tier-4-Module (Exklusiv auf Arrakis)

Hinzugefügt:

Vier neue Stufe-4-Module:

Tempomodul 4 (speed-module-4): Erhöhter Geschwindigkeitsbonus gegenüber Stufe 3.

Produktivitätsmodul 4 (productivity-module-4): Erhöhter Produktivitätsbonus gegenüber Stufe 3.

Effizienzmodul 4 (efficiency-module-4): Verbesserte Energieeinsparung (bis zum Maximum von -80 %).

Qualitätsmodul 4 (quality-module-4): Doppelte Qualitätschance im Vergleich zu Qualitätsmodul 3 (+5 %), benötigt pure-spice zur Herstellung.

Standortbeschränkung (arrakis-crafting): Alle Tier-4-Module können ausschließlich in Maschinen auf dem Planeten Arrakis (pressure = 1200) und nicht per Hand oder auf anderen Planeten/Plattformen hergestellt werden.

Technologie (arrakis-tier-4-modules): Eigene Forschung zum Freischalten der Tier-4-Module.

### [0.3.0] – Riesiger Erzförderer & Wasserversorgung

Hinzugefügt:

Riesiger Erzförderer (giant-mining-drill): Massiver 8×8-Erzförderer mit großer Abbaufläche, hoher Abbaugeschwindigkeit und 8 Modulplätzen. Benötigt kontinuierlich Wasser (60/s bei Volllast) zum Betrieb.

Wasserbrunnen (water-well): 3×3-Anlage mit festem Rezept (water-well-pumping), die ohne offene Wasserfläche kleine Mengen Grundwasser (15/s) fördert.

Seltene Wasserquellen (arrakis-rare-water): Winzige Wasserstellen auf Arrakis mit Laufzeit-Logik (control.lua), die maximal eine Offshore-Pumpe pro Wasserquelle erlaubt.

### [0.2.0] – Spice-Veredelung & Verarbeitungsgebäude

Hinzugefügt:

Spice-Fabrik (spice-factory): 3×3-Verarbeitungsanlage für die Kategorie spice-processing.

Spice-Veredelungsrezept (spice-refining): Wäscht spice-ore mit water aus und trennt es in:

Reiner Spice (pure-spice) – 1 % Wahrscheinlichkeit

Normaler Spice (normal-spice) – 49 % Wahrscheinlichkeit

Unreiner Spice (impure-spice) – 50 % Wahrscheinlichkeit

Wüstensand (arrakis-sand) – 10 Einheiten als Nebenprodukt

### [0.1.0] – Erstveröffentlichung: Der Wüstenplanet Arrakis

Hinzugefügt:

Neuer Planet (arrakis): Wüstenplanet im Sonnensystem mit eigenem Luftdruck (1200), Schwerkraft (12), Solarenergie (220 %) und Demolisher-Territorien.

Gelände & Böden: Einführung von Tiefem Wüstensand (arrakis-deep-sand) und Verfestigtem Dünensand (arrakis-hard-sand), auf denen schwere Gebäude Betonfundamente benötigen.

Neue Ressource (spice-ore): Weltgenerierung (Autoplace) und Erz-Vorkommen für Spice-Erz auf Arrakis.

Raumrouten & Forschung: Raumverbindungen von Nauvis und Vulcanus nach Arrakis sowie die Entdeckungstechnologie planet-discovery-arrakis.
