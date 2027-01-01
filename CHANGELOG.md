# Profitdon

## 0.2.98

- **Hinweis auf eine neuere Version:** beim Spielstart steht einmal eine Zeile im Chat, wenn ein anderer Spieler eine neuere Version von Profitdon hat. Ein Schalter in den Optionen stellt das ab.

## 0.2.97
- Daten neu: Rezepte, Lernstufen, Händlerpreise, Writs und Startpreise aus All The Things vom 29.12., ForeverDB 0.95.0, Spielstand 71619 und euren Aufnahmen.

## 0.2.96
- Einkaufsliste: "x im Briefkasten" blieb stehen, wenn du die Post geholt hast, ohne dass Profitdon es mitbekam (zum Beispiel am anderen Rechner). Öffnest du den Briefkasten, gleicht Profitdon die Angabe jetzt mit dem ab, was wirklich drin liegt.
- Kaufen: Lehnt das Spiel einen Klick ab ("tried to call the protected function"), wartet der Knopf nicht mehr auf eine Antwort, die nie kommt. Es wurde nichts gekauft, und du kannst gleich nochmal klicken.

## 0.2.95
- Fehler am Reparaturbot behoben ("a secret string value" in Skill.lua und Merchant.lua): Gibt das Spiel den Namen oder die Kennung eines Händlers nur verdeckt heraus, liest Profitdon dessen Preise jetzt ohne den Namen mit, statt abzubrechen.

## 0.2.94
- "Für Händler" und Berufe "An Händler" rechnen nur mit dem Händlerpreis. Bringt ein Rezept dort Verlust, im Auktionshaus aber Gewinn (Arkanitbarren), steht das jetzt grün in der Zeile, zum Beispiel "im AH +6g 53s".

## 0.2.93
- Neuberechnung: Läuft das Spiel langsam (im Auktionshaus oft nur 10 bis 17 Bilder/s), bekommt die Rechnung einen festen Anteil der Zeit statt weniger Millisekunden je Bild. Außerdem wartet sie nur noch 0,3 s statt 1 s, bevor sie anfängt. Die Listen sind dadurch auch dort nach rund einer Sekunde fertig.
- Vollscan: Was der Server schon geschickt hat, wird gelesen, während der Rest noch ankommt. Ist die Liste vollständig, prüft Profitdon Stichproben und liest bei einer Abweichung alles neu. Auch das Auswerten ist schneller, und die Listen "Für Händler" und "AH" werden danach gleich mitgerechnet.
- Tooltips: Zeigst du länger auf einen Gegenstand, werden die Zeilen nicht mehr mehrmals pro Sekunde neu berechnet.
- Preisverlauf: Der Tageswechsel nach dem Login braucht weniger Rechenzeit.

## 0.2.92
- Listen unter Herstellen rechnen deutlich schneller, mit denselben Ergebnissen: Preise und Herstellwege werden einmal für alle Rezepte ermittelt statt für jedes neu.
- Die Listen "Für Händler" und "AH" werden nach dem Login im Hintergrund vorbereitet und stehen beim Öffnen des Fensters bereit. Gold je Stunde ist damit schon vor dem ersten Öffnen aktuell.
- Reiterwechsel und Klicks auf eine Zeile zeichnen das Fenster nur noch einmal. "Skillen" baut die Tooltips erst, wenn du mit der Maus darauf zeigst.

## 0.2.91
- Gewinn im AH: Was beim ersten Einstellen nicht weggeht, zählt jetzt als erneut eingestellt (bis zu fünfmal, mit Einstellgebühr) statt als zum Händlerpreis verkauft. Arkanitbarren und andere teure Ware standen dadurch im Minus, obwohl die Mats billiger waren als der Verkaufspreis.
- Listen: Nach einem neuen Preis oder einem Kauf wird nur noch neu gerechnet, was davon abhängt. Bei offenem Fenster und außerhalb des Kampfes bekommt die Rechnung mehr Zeit je Bild.
- Kaufen: Die Ergebnisliste im AH ruckelt beim Suchen und Neuzeichnen nicht mehr. "Mehr" behält die gewählte Zeile.
- Kaufen: Ist das AH beschäftigt, wartet die Suche und startet von selbst neu. Bei Einzelstücken wartet die nächste Suche auf die Antwort zum letzten Kauf.
- Verkaufen: Ein gesperrter Stapel wird von selbst noch einmal angesehen, ein verschobener wiedergefunden. Mehrere Einstellungen kurz nacheinander werden alle richtig gemerkt.
- Verlernte Berufe verschwinden samt Rezepten. Aufträge und Vermächtnis gelten je Charakter. Reste eines Zwischenschritts zählen für die nächsten Zeilen.
- Kräuter-, Seelen- und Munitionstaschen zählen nicht mehr als freier Platz für andere Ware.
- Import: Steht ein Gegenstand doppelt im Text, werden die Mengen addiert. Preise wie "12g50" werden als 12g 50s gelesen.
- Auswertung: Verkauf und Reparatur im selben Moment werden getrennt gebucht.

## 0.2.90
- Writs und Kisten: Ein Klick kauft jetzt höchstens ein Stück statt aller Angebote unter der Grenze. Mehr kaufst du mit einer eingetippten Menge.

## 0.2.89
- Einkaufsliste: Gegenstände, die dein Charakter herstellen kann, stehen auch so da, auch bei Rezepten mit Abklingzeit (Arkanitbarren). Ist die Abklingzeit bereit und das Herstellen nicht teurer, plant die Liste die Mats ein. Sonst steht der Weg darunter, und du wählst mit Rechtsklick oder über die Leiste "Selbst herstellen" oder "Fertig kaufen".
- Einkaufsliste: Das fertige Produkt lässt sich direkt kaufen, auch aus der Kopfzeile eines Rezepts ("Fertig kaufen").
- Kaufen: Ein Kauf bleibt nicht mehr ohne Meldung liegen. Steigt der Preis zwischen Suche und Klick, steht der neue Preis auf dem Knopf und ein weiterer Klick kauft. Ein Klick in die Spielwelt bricht einen laufenden Kauf nicht mehr ab. Antwortet das Auktionshaus nicht oder lehnt ab, steht der Grund da. Gegenstände ohne bekannten Preis und Einzelstücke über der Grenze lassen sich mit "Trotzdem kaufen" kaufen.
- Kaufen: Änderst du die Menge auf der Liste, zieht der Kaufknopf mit. Die Bestätigung großer Käufe gilt nur für die angezeigte Summe. Mehrere unbeantwortete Käufe zählen richtig.
- Verkaufen: Ein Klick auf ein Angebot rechts übernimmt dessen Preis, auch wenn das billigste Angebot unter dem Händlerpreis liegt. Unter Händlerpreis stellt Profitdon nichts mehr von selbst ein, bei auffällig billigen Lockangeboten fragt es nach.
- Einkaufsliste: Bei großen Mengen wird Kaufen, Herstellen und Händler mit der echten Menge verglichen.
- Entzaubern: Der Knopf entzaubert nichts mehr, das inzwischen auf demselben Taschenplatz liegt, und bleibt nicht an Stücken über deiner Fertigkeit hängen.
- Auswertung: Gleiche Verkäufe kurz nacheinander werden alle gebucht, Verkäufe kurz vor dem Schließen des Händlers landen richtig, kein Einbruch auf 0 Gold mehr in der Kurve.
- Scan: Eine Option während des Vollscans zu ändern verfälscht die Preise nicht mehr.
- Viele kleinere Korrekturen im Herstellfenster, bei Aufträgen, Auktionen und Import.

## 0.2.88
- Neue Schnittstelle für Questdons Rezeptliste: Umschalt-Klick auf ein Material sucht es in Profitdon, und die Liste zeigt die Mengen für die in Profitdon verfolgte Zahl an Herstellungen.

## 0.2.87
- Händler: "verkauft" steht erst im Chat, wenn die Gegenstände wirklich aus den Taschen sind. Antwortet der Server langsam, sagt Profitdon nach 3 s, dass es wartet; ein zweiter Klick verkauft in der Zeit nichts doppelt. Kommt nach 60 s keine Antwort, steht da ehrlich, wie viele angefragt und wie viele bestätigt sind.
- Einkaufen: Antwortet der Händler gar nicht (kein Gold weg, nichts in den Taschen), kauft Profitdon nicht mehr nach, sondern sagt es nach 30 s. Die Kaufzeile nennt dazu, was davon erst in den Taschen ist.

## 0.2.86
- Daten aktualisiert (Datenrunde 19.12.): Lehrerpreise, Rezepte, Händlerwaren, Writs und Startpreise aus den neuesten Quellen (All The Things 19.12., ForeverDB 0.91.2, Client 71542) und den Aufnahmen der Spieler.

## 0.2.85
- Vollscan: Der Maßstab für einen vollen Scan kann kein abgeschnittener Scan mehr sein. Eine Zahl genau auf einer Stückgrenze (Vielfaches von 1.024) zählt nicht als Maßstab, der beste volle Scan der letzten 7 Tage bleibt Maßstab, auch wenn danach ein kleinerer gespeichert wird, und ein abgeschnittener Scan ersetzt keinen größeren.

## 0.2.84
- Vollscan: Schickt der Server nur einen kleinen Teil (unter einem Viertel des letzten vollen Scans der letzten 7 Tage), gilt der Scan als Teilscan. Die Preise und der Preisverlauf bleiben dann vom letzten vollen Scan, fehlende Angebote zählen nicht als verkauft, und die Statuszeile sagt es gelb dazu.

## 0.2.83
- Vollscan: Liefert das Spiel die Auktionen langsam (etwa kurz nach dem Einloggen), las Profitdon nur die ersten 2.048 oder 4.096 und hielt das für alles. Jetzt wartet der Scan, bis wirklich nichts mehr nachkommt, und liest Auktionen, die während des Lesens noch eintreffen, mit.

## 0.2.82
- Daten aktualisiert (Datenrunde 15.12.): Lehrerpreise, Rezepte, Händlerwaren, Writs und Startpreise aus den neuesten Quellen (All The Things 15.12.) und den Aufnahmen der Spieler.

## 0.2.81
- Absatz: Eben eingestellte, noch laufende Auktionen zählen nicht mehr als unverkauft. Vorher machten 20 frisch eingestellte Stück die eigene Verkaufsquote 0 %, das Rezept stand auf "kaum" und -100 % Gewinn, obwohl der Markt hunderte am Tag verkauft. Gezählt wird jetzt erst, was verkauft oder abgelaufen ist.

## 0.2.80
- Daten aktualisiert (Datenrunde 12.12.): Lehrerpreise, Rezepte, Händlerwaren, Writs und Startpreise aus den neuesten Quellen (All The Things 12.12., ForeverDB 0.90.1) und den Aufnahmen der Spieler.

## 0.2.79
- Einkaufsliste: Liegt jedes Angebot über der Preisgrenze der Liste, zeigt die Leiste jetzt "Trotzdem kaufen: 4 ab 60s 50c". Der Klick kauft die fehlende Menge zum Livepreis, die billigsten zuerst. Vorher stand dort nur "Nichts mehr bis ... je Stück".

## 0.2.78
- Einkaufsliste: Ein gewählter Gegenstand einer eigenen Liste bot unten "In Skillen öffnen" an und warf beim Klick einen Lua-Fehler (Skill.lua:74). Dort steht jetzt "Im AH suchen".

## 0.2.77
- Einkaufslisten als Text: "Liste ..." > "Als Text kopieren (Export)" zeigt die Liste zum Kopieren, "Text einfügen (Import) ..." nimmt eingefügte Zeilen auf die Liste. Eine Zeile je Eintrag, z. B. "15 Elixir of Holy Power [21546]", "fest" am Ende für eine feste Menge. Name allein, Gegenstandslink, [Item-ID] oder #Item-ID gehen; nicht Gefundenes nennt der Chat.

## 0.2.76
- Writs: Daten mit Daniels Abgaberunde vom 09.12. (Egan, Caretaker Alen, Quartermaster Miranda Breechlock, An Old Tombstone für Ghostweave Vest).

## 0.2.75
- Writs: Die Abgabeorte, die Profitdon beim Annehmen von der Karte und beim Abgeben gelernt hat, stehen jetzt in den Daten für alle. Damit kennt Profitdon den Ort aller 150 Writs (vorher fehlten 11). Ein Ort ohne bekannten Namen zeigt "Abgabe (x, y), Name unbekannt".

## 0.2.74
- Writs: Der Tooltip einer Writ-Zeile war mit dem Angebotstext so breit wie der Bildschirm, die Werte standen ganz rechts. Angebot und Hinweis brechen jetzt um.

## 0.2.73
- Writs: Der Abgabeort von der Karte stand manchmal in der Nachbarzone (Hastings unter Blasted Lands statt Deadwind Pass, Searing-Gorge-Writs unter Dun Morogh), weil eine Zonenkarte auch die Markierungen der Nachbarn zeigt. Jetzt gewinnt die Zone der Daten, sonst die Markierung nahe der Kartenmitte; schon falsch gelernte Orte weichen der Datenzone.

## 0.2.72
- Favor-Kisten: Vermächtnis-Talent Performance Bonus (Chance auf doppelte Gunst bei der Abgabe) wird gelesen und als erwartete Gunst in Gold je Gunst gerechnet; Hinweis im Reiter. Eine doppelte Abgabe verfälscht die gemessene Gunst einer Kiste nicht mehr.

## 0.2.71
- Writs: Coin Pouch nach Daniels Messung (Expert etwa 2g 38s statt 90s geschätzt; Journeyman 95s, Artisan 5g 70s angenommen). Gold je Ruf sinkt damit deutlich, Expert-Writs bringen oft Gewinn.

## 0.2.70
- Writs: Vermächtnis-Talent Diplomat wird mitgerechnet (bis +10 % Ruf), Profitdon liest dafür alle drei Vermächtnis-Bäume. Die Kette bei Dokimi und Marcy Baker wird über die Quest-IDs aus ATT erkannt, Shipping Label mit 2000 Ruf. Writs gelten jetzt für beide Fraktionen (ATT). Daten: Preise, Lernstufen, Händlerware und Writs aus der Datenrunde vom 09.12., Gunst der Kisten wieder da.

## 0.2.69
- Writs nach dem Hotfix vom 08.12.: Ruf 175/225/300, Coin Pouch neu geschätzt (24s, 90s, 2g 24s), jeder Writ geht je Charakter nur noch einmal ("Schon erledigt" statt "Heute abgegeben"), Expert erst ab Stufe 20 und Artisan ab 35 (eigene Gruppe "Erst mit höherer Stufe"). Oben steht die neue einmalige Kette bei Dokimi und Marcy Baker (Shipping Label, You're Hired!, Special Deliveries) mit ihrem Stand. Der Tooltip eines Writs sagt, ob er für diesen Charakter schon erledigt ist und welche anderen Charaktere ihn abgegeben haben.

## 0.2.68
- Verkaufen: ungebundene Ausrüstung, die der Taschenknopf entzaubert, weil die Mats mehr bringen als das AH (z. B. BoE-Setteile), steht jetzt gedimmt im neuen Abschnitt "Entzaubern lohnt mehr" und lässt sich trotzdem einstellen. Abschaltbar in den Optionen.

## 0.2.67
- Daten: Preise, Rezepte, Lernstufen, Händlerware und Writs aus der Datenrunde vom 07.12.; DonCore auf dem Stand der anderen Don-Addons.

## 0.2.66
- Kaufen: der Tooltip von Ausrüstung mit Zufallsbonus ("of Defense", "of the Bear" ...) zeigt jetzt die Werte der Variante schon vor dem Anklicken, nicht mehr nur Rüstung und "Items in this group may vary".

## 0.2.65
- Daten: Preise, Rezepte, Lernstufen und Händlerware aus der Datenrunde vom 05.12.

## 0.2.64
- Verkaufen: Ware, die ein Händler ohne Grenze teurer verkauft, als das AH zahlt (Schwarzer Lotus und Arkankristall bei Mister Graphed), steht wieder in der Liste.

## 0.2.63
- Writs und Favor-Kisten: die angeklickte Zeile bleibt markiert, auch wenn die Maus weiterzieht.

## 0.2.62
- Die Marke "Rechnet neu ..." steht jetzt links vor allen Knöpfen der Leiste, in größerer Schrift und leicht pulsierend, damit sie nicht mehr untergeht.

## 0.2.61
- Daten: Rezepte, Lernstufen, Händlerpreise, Schreiben (Writs) und Startpreise neu aus den aktuellen Spieldaten (ForeverDB 0.81.1, ATT, Aufnahmen der Spieler vom 02.12.).

## 0.2.60
- Daten: Rezepte, Lernstufen, Händlerpreise, Schreiben (Writs) und Startpreise neu aus den aktuellen Spieldaten (ForeverDB 0.79.0, ATT, Aufnahmen der Spieler vom 01.12.).

## 0.2.59
- Beutemeldungen: Liefert das Spiel eine Beutemeldung als geschützten Text, den Addons nicht lesen dürfen, überspringt Profitdon sie jetzt, statt einen Fehler auszulösen.

## 0.2.58
- Abklingzeiten: Die Meldung "Abklingzeit vorbei" beim Einloggen prüft jetzt erst im Spiel, ob die Abklingzeit des eigenen Charakters wirklich vorbei ist. Wer an einem anderen PC hergestellt hat, bekam bisher eine falsche Meldung.

## 0.2.57
- Herstellen, Berufe, Entzaubern: Solange eine Liste neu gerechnet wird (nach einem Vollscan, neuen Live-Angeboten oder Taschen), steht oben neben der Suche die gelbe Marke "Rechnet neu ...". Bis dahin zeigt die Liste den letzten Stand, danach sortiert sie sich neu.

## 0.2.56
- Kaufen: Ausrüstung "of the ..." zeigt im Tooltip und in der Spalte "Besser" die Werte der Variante schon vor dem Anklicken (bisher nur Rüstung des Grundteils).

## 0.2.55
- Herstellen: Wurden die Rezeptdaten beim Start nicht geladen, sagt Profitdon das jetzt klar (Chat beim Login und gelbe Zeile in der Liste: "bitte /reload") statt "einmal das Berufsfenster öffnen".

## 0.2.54
- Kaufen: neue Spalte "Besser" für Ausrüstung. Sie zeigt, um wie viel Prozent ein Teil besser oder schlechter ist als das, was du in dem Platz trägst, mit dem grünen Upgrade-Pfeil davor; "leer", wenn der Platz frei ist; grau, was du nicht tragen kannst. Ein Klick auf den Kopf sortiert das beste Upgrade nach oben. Braucht Geardon ab Version 1.8.

## 0.2.53
- Verkaufen: Alle Questgegenstände, die im AH gehandelt werden, stehen jetzt in der Liste, zum Beispiel die Seiten der Grünen Hügel des Schlingendorntals. Was keinen AH-Preis hat, bleibt draußen.

## 0.2.52
- Verkaufen: Craftsman's Writs (die Auftragsseiten) stehen jetzt in der Liste und lassen sich ins AH einstellen. Bisher fielen sie als Questgegenstände heraus. Andere Questgegenstände bleiben draußen.

## 0.2.51
- Gold/30 min und Gold/h unter Herstellen rechnen den Platz jetzt mit aufgeräumten Taschen: Alles zählt als frei bis auf Ruhestein, Berufswerkzeug (Hammer, Spitzhacke, Messer, Ruten, Angel, Arcane Salvager und so weiter) und Gebundenes ohne Händlerpreis. So hängt der Vergleich der Rezepte nicht davon ab, was gerade in den Taschen liegt. Die Einkaufsliste nennt weiter den echten Platz von jetzt.

## 0.2.50
- Einkaufsliste: Die Zeile unter dem Rezept nennt jetzt neben dem Platz auch, wie viele Crafts in 30 Minuten passen, bevor das Spiel dich wegen AFK ausloggt (28 Minuten Zauberzeit, Zwischenschritte mitgezählt). Gelb, wenn du mehr eingetragen hast.

## 0.2.49
- Der Optionen-Knopf in der Titelleiste war von der Rahmengrafik verdeckt. Er liegt jetzt darüber und ist zu sehen.

## 0.2.48
- Optionen-Knopf oben in der Titelleiste, links neben dem Schließen-Kreuz.
- Klick auf das Symbol Boosted Disenchanting rechnet alle Entzauberwerte so, als liefe der Buff. So siehst du vorher, ob sich der Arcane Salvager lohnt. Noch ein Klick stellt zurück. Deine eigenen Entzauberungen werden weiter nach dem echten Buff mitgeschrieben.

## 0.2.47
- Master Chef wird je Charakter gemerkt statt einmal für alle. Ein Char, der selbst kocht, rechnet mit seinem eigenen Stand. Ein Char ohne Kochen (etwa am Auktionshaus) rechnet mit dem Stand deines besten Kochs. Der Tooltip des Symbols sagt, wessen Stand gilt.

## 0.2.46
- Zwei runde Symbole oben rechts über den Listen: Master Chef und Boosted Disenchanting. Farbig, solange der Bonus eingerechnet ist, sonst grau. Der Tooltip sagt, womit gerechnet wird (Rang und Chance beim Kochen, auch für ungelernte Rezepte; Verzauberer, Buff und Prozent beim Entzaubern).

## 0.2.45
- Einkaufsliste: Rechtsklick auf eine Zeile, die du selbst herstellen würdest, bietet "Fertig kaufen statt herstellen". Die Zeile kauft dann das fertige Produkt (Händler oder AH), die Mats darunter fallen weg, und sie nennt, was Herstellen je Stück gekostet hätte. Gilt nur für diesen Einkauf; "Wieder selbst herstellen" stellt vorher zurück.

## 0.2.44
- Herstellfenster: die Zeile "Braucht ..." färbt jedes Teil einzeln wie das Spiel. Werkzeug in den Taschen (Hammer, Spanner) ist weiß, auch wenn der Amboss noch fehlt und rot bleibt.
- "Auf die Einkaufsliste" und "Auf Liste ..." springen nicht mehr zur Liste. Die Seite bleibt, wo du bist; der Menüeintrag "schon drauf: öffnen" zeigt die Liste weiterhin.

## 0.2.43
- Neuer Reiter "Auktionen": alle deine Auktionen mit Anzahl, Preis je Stück, billigstem Angebot anderer und Restzeit. Unterbotene stehen rot oben, Verkaufte am Ende. Zeile anklicken, dann "Abbrechen" (zweiter Klick bestätigt, die Gebühr steht dabei). Außerhalb des Auktionshauses zeigt der Reiter den letzten Stand.

## 0.2.42
- Kaufen: die Preisliste zeigt deine eigenen Auktionen bei ihrem Preis ("dazu 20 von dir", oder "nur du: 4 Stück", wenn nur du zu dem Preis anbietest). Sie zählen nicht als Angebot zum Kaufen.

## 0.2.41
- Einkaufsliste: ein einzelnes Stück, das mehr kostet als der Höchstbetrag je Klick (z. B. eine Waffe für 355g), ließ sich nicht kaufen ("Teurer als der Höchstbetrag je Klick"). Jetzt geht ein Stück je Klick, solange das Gold reicht, mit dem zweiten Bestätigungsklick.

## 0.2.40
- Einkaufsliste und Rezeptkosten: wer nur wenige Stück braucht, bekam den Durchschnitt der ersten 20 im AH als Preis (bei Ausrüstung den Schnitt aller Auktionen). Ein Stück kostet jetzt das billigste Angebot, mehr Stück entsprechend dazwischen.

## 0.2.39
- Einkaufsliste, "Live prüfen": Ausrüstung und andere Einzelgegenstände (keine Handelsware) wurden zwar gesucht, das Ergebnis aber nicht übernommen, die Liste blieb beim Preis des letzten Scans. Jetzt zählt das billigste Angebot, und der Preis bleibt auch nach den 15 Minuten.
- Einkaufsliste: steht ein Gegenstand laut Live-Prüfung gar nicht im AH, sagt die Zeile "gerade nicht im AH" und sein alter Preis zählt nicht mehr in "Einkauf gesamt".

## 0.2.38
- Beim Händler kaufen: führt der Händler einzelne Käufe einer Runde nicht aus, merkt Profitdon das am Gold und kauft das Fehlende von selbst nach. Die Zeile im Chat nennt, was wirklich bezahlt wurde.

## 0.2.37
- Auswertung: beim Verlassen der Welt (Ausloggen, Ladebildschirm) wurde das ganze Gold einmal als "Unterhalt" ausgegeben gebucht. Das passiert nicht mehr; die alten Fehlbuchungen werden beim nächsten Login einmal herausgenommen.
- Auswertung: "Gesamt" zeigte nur den heutigen Tag, jetzt alles seit Beginn (auch "Je Produkt").
- Herstellen, Berufe: "Rechne die Rezepte ..." blieb stehen, solange hergestellt wurde; die fertige Liste erscheint jetzt sofort.

## 0.2.36
- Einkaufsliste: der Rechtsklick auf einen Eintrag einer eigenen Liste beginnt wieder mit "Im AH suchen" (fehlte, seit Gegenstand und Kaufzeile eine Zeile sind).

## 0.2.35
- Tooltip: die Zeilen, die Profitdon in Item-Tooltips schreibt (AH, Median, Entzaubern, Händler, Shift-Details), erscheinen im englischen Client auf Englisch, im deutschen auf Deutsch. Der Rest von Profitdon bleibt deutsch.

## 0.2.34
- Optionen öffnen nur noch Profitdons eigenes Fenster; in den Spieloptionen unter AddOns steht nur ein Knopf dorthin. Fensterstil ist die gemeinsame Option der Don-Addons unter "Fenster".
- Gegenstandsnamen laden von selbst nach, statt "Item 232438" in Skillen, Entzaubern und Händler.
- Einkaufsliste: ein gekaufter Gegenstand einer eigenen Liste steht in einer Zeile mit "im AH" und Preis; die Summe ist eine eigene, lesbare Zeile (rot nur bei Goldmangel); lange Hinweise unten auf zwei Zeilen.
- Auswertung: kürzere Namen in "Gewinn je Methode", nichts mehr am rechten Rand abgeschnitten.
- Kaufen und Verkaufen ohne leere zweite Kopfzeile; "Jewelry(OBSOLETE)" nicht mehr in den Kategorien.

## 0.2.33
- Blizzard-Look: die Kopfzeilen der Listen (Kategorien in Kaufen, Gruppen in den anderen Listen) sind jetzt die Leiste des Spiels, Plus und Minus stehen rechts.

## 0.2.32
- Eigene Einkaufslisten gehören jetzt dem Char, der sie anlegt. Chip "Nur meine Listen" / "Listen aller Chars" im Reiter Einkaufsliste schaltet die Listen der anderen Chars des Accounts dazu (mit Charname am Chip).
- Rechtsklick auf eine fremde Liste: "Auf diesen Char kopieren" oder "Zu diesem Char verschieben". Eine Kopie nimmt beim erneuten Kopieren nur die fehlenden Einträge, und die fremde Liste steht neben ihrer Kopie nicht noch einmal da.
- Bisherige Listen gehören dem Char, der sie nach dem Update zuerst lädt. Preiswecker melden nur für die Listen des eigenen Chars.

## 0.2.31
- Weniger Ruckler: die Rechnung "lohnt bis" und "Platz für" jedes Rezepts macht im Hintergrund nach jedem Schritt Pause, kein Schritt der Rezeptlisten dauert länger als ein paar Millisekunden.
- Die Liste "Für Händler" wird nicht mehr nach jedem Looten und jede Minute neu gerechnet, sondern nur, wenn sich Mats, Platz in den Taschen, Preise oder Rezepte ändern.
- "Platz für" sucht ab dem letzten Ergebnis und ist dadurch viel schneller; die Zeilen einer neuen Liste werden vorab in kleinen Schritten gebaut, das Neuzeichnen und das erste Öffnen des Fensters gehen schneller.
- /profit set rechnet die Listen gleich neu.

## 0.2.30
- Einkaufsliste: Preiswecker je Gegenstand einer eigenen Liste (Rechtsklick auf den Eintrag, "Preiswecker stellen ..."). Sieht Profitdon den Gegenstand im AH zu diesem Preis oder billiger (Vollscan, Berufsscan, "Live prüfen" und jede Suche der Liste), steht eine Zeile im Chat. Die Zeile der Liste zeigt den Wecker, grün wenn erreicht. Gemeldet wird einmal, erneut erst, wenn der Preis zwischendurch darüber lag.

## 0.2.29
- Kaufen: Rechtsklick auf ein Ergebnis setzt den Gegenstand auf eine eigene Einkaufsliste (oder eine neue), wie in den anderen Reitern.

## 0.2.28
- Fenster beim Händler: die erste Zeile zum Verkaufen ist schon gewählt, ein Klick auf Verkaufen genügt; ist sie verkauft, rückt die nächste nach.
- Kaufen zählt die Anzahl in der Zeile mit herunter, auch "Kaufen läuft ..." in der Leiste erscheint jetzt.
- Ein Listeneintrag mit fester Menge wird nach dem Kauf beim selben Händlerbesuch nicht noch einmal voll angeboten; eine getippte Anzahl behält nur den Rest.

## 0.2.27
- Hauptfenster öffnet ohne Standbild: Rezeptlisten rechnen im Hintergrund in kleinen Schritten, solange steht die letzte Liste oder "Rechne die Rezepte ...".
- Neuzeichnen von Herstellen, Berufe und Entzaubern > Herstellen ohne Neuberechnung der Zeilen und Tooltips; Itemdaten werden je Sitzung behalten.
- /profit diag nennt die Zeiten für Fenster öffnen, bauen und zeigen.

## 0.2.26
- Weniger Ruckler: Umbuchen der AH-Verkäufe, Rezepte und Altdaten lesen nach dem Login sowie das Berufsfenster beim Herstellen laufen in kleinen Schritten über mehrere Frames.
- Das Hauptfenster zeichnet bei neuen Itemdaten nur neu, wenn vorher ein Gegenstand fehlte.
- /profit diag zeigt unter "Langsam" die teuersten Aufrufe der letzten drei Tage.

## 0.2.25
- Favor-Kisten: neuer Schalter "Selbst herstellen" oben rechts. Aus: jedes Bündel wird gekauft (Händler oder AH) statt hergestellt, Gold je Gunst rechnet dann nur mit Kaufen.

## 0.2.24
- Favor-Kisten: jede Abgabe gibt 50c je Gunst zurück (2s 50c bis 10s), das rechnet Profitdon jetzt für jede Kiste ein, bis es selbst gemessen hat.
- Meldung "That bag is full.": /profit diag zeigt unter bagFull, was in dem Moment los war (letztes Herstellen, Taschen mit freien Plätzen und Art, Cursor, offene Fenster).

## 0.2.23
- Fehler behoben: Shift über einem fremden Fenster (z. B. beim Anklicken eines NPCs) meldete "Window.lua:1639: attempt to index field 'item'".

## 0.2.22
- Favor-Kisten: das Geld, das jede Abgabe zurückgibt (5s), zählt jetzt mit, in "Gold je Gunst" und in der Einkaufsliste. Profitdon misst den Betrag bei jeder Abgabe nach.

## 0.2.21
- Favor-Kisten: die Abgabe klappt jetzt auch, wenn der NPC die Kistenquest mit gelbem "!" anbietet (annehmen, abschließen, Belohnung). /profit diag zeigt unter crateAuto, was zuletzt passiert ist.

## 0.2.20
- Favor-Kisten geben sich beim Inventory Intake (Marcy Baker, Dokimi) von selbst ab: NPC anklicken genügt, Quest wählen, abschließen und Belohnung nehmen macht Profitdon. Shift beim Anklicken hält es an, Option unter Händler.

## 0.2.19
- Unter Händlerpreis: Gegenstände, die der Händler gar nicht annimmt, fallen raus (z. B. Blinding Powder, das Spiel nennt dafür 1s 25c). Lehnt ein Händler etwas ab, das der Profitdon-Knopf verkaufen wollte, merkt Profitdon sich das und zeigt es nicht mehr an.

## 0.2.18
- Ruckler bei Beute und beim Herstellen behoben: die Favor-Kisten werden mit einem Taschendurchlauf statt 15 gezählt, im Kampf gar nicht (einmal danach).
- Händlerfenster und Writ-Reiter lesen die Taschen einmal statt je Zeile. Der Minuten-Schnappschuss der Auswertung wartet im Kampf.

## 0.2.17
- Herstellen rechnet die eigene Zeit mit: ein Zwischenteil (z. B. Copper Modulator) wird gekauft, wenn Selbermachen je Stunde weniger spart, als dein bestes Rezept in "Für Händler" je Stunde bringt. Die Zeile nennt beides. Option "Zeit mitrechnen" unter "Was lohnt".
- Einkaufsliste: Favor-Kisten zeigen, was der Einkauf je Gunst kostet, in der Kistenzeile und in der Summe unten.

## 0.2.16
- Intern: Rucklersuche schreibt Aufrufe ab 8 ms mit. Keine sichtbare Änderung.

## 0.2.15
- Intern: langsame Aufrufe (ab 8 ms) werden für die Rucklersuche mitgeschrieben. Keine sichtbare Änderung.

## 0.2.14
- Shift+Linksklick in die Suche von Kaufen klappt jetzt auch aus Baganator und Blizzards Taschen (der Client nimmt einen neueren Weg für Links).

## 0.2.13

- Tooltip: Preise aus den mitgelieferten Scans gelten jetzt für den Realm, egal unter welchem Namen das Spiel ihn meldet (EU4 Realm 7, EU5 Realm 1 oder leer). Vorher fehlte dann jeder Preis.
- Tooltip: grüne Ausrüstung ohne bekannten Preis zeigt wieder "AH: keine Angebote bekannt".

## 0.2.12

- Fehler behoben: "GetAuraDataByIndex(): Auras cannot be accessed when secret while tainted by 'Profitdon'" aus Blizzards Questtracker (Szenario, Maw Buffs). Profitdon klappt Blizzards Rezeptliste nicht mehr zu, sondern macht sie nur unsichtbar.

## 0.2.11

- Daten vom 21.11.: Lehrerpreise, Rezepte, Writs und Preisbasis aus den Aufzeichnungen und AH-Scans weiterer Spieler.

## 0.2.10
- Kaufen im Auktionshaus: nach einem Kauf kam ein Lua-Fehler (AHPage.lua), die Meldung "Gekauft" steht jetzt wieder farbig.
- Kaufen: Shift+Linksklick auf einen Gegenstand (Taschen, Chatlink) sucht ihn direkt, solange Kaufen offen ist und keine Chatzeile.
- Entzaubern > Herstellen: Auswahl "Meine Rezepte", "Alle Berufe" oder ein Beruf, wie in Berufe gerechnet, vorn gelernt oder fehlt.

## 0.2.9
- Flüssiger: der Tooltip merkt sich Median, Tendenz, Entzauberwert und Taschenzahl, statt sie beim Zeigen auf
  Gegenstände mehrmals je Sekunde neu zu rechnen; die Preisgeschichte rollt am Tagesanfang in kleinen Schritten.

## 0.2.8
- Tooltip: der Hinweis "AH: keine Angebote bekannt" entfällt bei seelengebundenen Gegenständen und Questgegenständen,
  die nie ins AH kommen.

## 0.2.7
- Tooltip: hat ein Gegenstand gar keinen AH-Preis (kein Scan, keine Preisgeschichte, kein TSM), steht dort jetzt grau
  "AH: keine Angebote bekannt" statt nichts.

## 0.2.6
- Tooltip: graue Zeile "Median n Tage" mit Tendenz aus der Preisgeschichte, auch für Gegenstände, die im letzten Scan
  fehlen ("nicht im letzten Scan"). Nur zur Anzeige, keine Rechnung nimmt den Median als AH-Preis.

## 0.2.5
- Median und Tendenz: die mitgelieferte Preisgeschichte nimmt jetzt jeden Scan eines Tages aus den Preisgeschichten
  aller unserer Konten und PCs (vorher nur den letzten Vollscan je Einsammeln), 7383 Gegenstände, Stand 21.11.
- Leerer Realmname im Spiel: Scans, Preisgeschichte und Figurdaten landen weiter beim Realm (zuletzt bekannter Name);
  was schon unter leerem Realm gespeichert war, wird beim Laden zum Realm zusammengeführt.
- Lehrerdaten (Data/Learn.lua) aufgefrischt.

## 0.2.4
- Ausrüstung mit Zufallssuffix ("of the Bear", "of Healing"): der Tooltip zeigt jetzt die Werte genau dieser Variante,
  in Kaufen, Verkaufen, Entzaubern und den anderen Listen (vorher nur der Grundgegenstand ohne Werte).

## 0.2.3
- Rechtsklick auf eine Zeile (Berufe, Herstellen und andere Listen): "Im AH suchen" sucht den Gegenstand im Reiter Kaufen,
  "Rezept im AH suchen" das Rezept dazu.
- Kaufen: neue Spalte Skill, die Fertigkeitsstufe, die ein Rezept verlangt.

## 0.2.2
- Kaufen und Einkaufsliste: "Gekauft: Anzahl für Preis" bleibt stehen, bis das Auktionshaus schließt (Summe je Gegenstand).
- Kaufen: bei Einzelposten zählt das Mengenfeld mit jedem Kauf herunter; Knopf und Vorschau sagen klar "nur 1 Stück je Klick".

## 0.2.1
- Kaufen: Spalte Stufe, Kategorien bis zur dritten Ebene (z. B. Stäbe), Nur benutzbar prüft Klasse und Stufe,
  ohne Juwelierskunst, neuer Filter Nur unbekannte Rezepte.
- Kaufen: die eingegebene Menge wird gekauft, die Grenze je Kaufklick gilt dort nicht mehr (Bestätigung mit Gesamtpreis bleibt).
- Kaufen: Klick daneben, neue Suche oder andere Kategorie schließen die Angebotsliste.
- Kaufen: x im Suchfeld leert es und springt zurück auf Alle Kategorien.

## 0.2.0
- Erste Version auf CurseForge (ungelistet, nur über den Link).
- Einkaufsliste als eigener Reiter, eigene Listen mit Namen (Vorrat halten oder feste Menge je Eintrag, Rechtsklick
  "Auf Liste" in jedem Reiter, Herstellen statt Kaufen auch mit Rezepten anderer Chars).
- Neuer erster Reiter Kaufen statt Blizzards Auktionsfenster: Kategorien, Suche, Menge frei mit Preisvorschau,
  Median der letzten Tage und Tendenz (Startwerte aus den bisherigen Scans), Angebotsliste je Preisstufe (Klick setzt die
  Menge), Filter Stufe, Qualität, Nur benutzbar, Genauer Name und Kann ich tragen; Blizzards Fenster per Knopf.
- Verkaufen: Klick auf ein Angebot übernimmt dessen Preis je Stück.
