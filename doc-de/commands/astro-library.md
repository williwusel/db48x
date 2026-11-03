# Bibliothek für Astronomie und Astronautik

RPL-Bibliotheksfunktionen für Ephemeriden des Sonnensystems,
Koordinatentransformationen und den Entwurf interplanetarer Flugbahnen. Jede
Funktion ist ein Bibliothekselement (Präfix `Ⓛ`), das wie `PeriSel` bei Bedarf
geladen wird. Winkel werden in **Grad** angegeben; heliozentrische Größen
verwenden **Astronomische Einheiten und Tage** (`1 au/day = 1731.4568 km/s`,
`μ☉ = 2.9591220828559e-4 au³/day²`). Funktionen für Zentralkörper sind universell:
Das Argument für den Gravitationsparameter (`ⒸGM♁`, `ⒸGM☉`, `ⒸGM♂`, `ⒸGM☾`…)
wählt den Körper aus.

Es gibt zwei Eingabekonventionen, die nicht vermischt werden dürfen:

* **Elementfunktionen** `♁Φf`/`♂Φf`… liefern einen Vektor von Bahnelementen
  `[a e I L ϖ Ω]`. Sie werden von den *Distanz*funktionen (`DABf`, `T₀SDAToB`)
  verwendet.
* **Positionsfunktionen** `♁Pf`/`♂Pf`/`☾Hf` liefern eine heliozentrische Position
  `[x y z]`. Sie werden von den *Transfer*funktionen (`VΦf`, `TrCost`, `Min…`,
  `aTr`) verwendet.

Jede `##`-Überschrift ist der exakte Funktionsname, damit die Hilfe per langem
Tastendruck ihn findet. Zwei Einträge stehen für eine ganze Familie – die acht
Elementfunktionen der Planeten (`…Φf`) und die sechs
Koordinatentransformationen – und führen die übrigen Mitglieder im Text des
Eintrags auf.

## AstronomyLibrary

Der Bereich „Astronomy“ der Bibliothek: Ephemeriden der Planeten und des Mondes
sowie die Atmosphären dreier Planeten. Er hat drei Untermenüs:

* [Ephemeris Orbital Elements](#ephemeris-orbital-elementslibrary): Bahnelemente
  der Planeten und des Mondes zu einem gegebenen Datum;
* [Heliocentric Coords](#heliocentric-coordslibrary): heliozentrische Positionen
  und Geschwindigkeiten sowie die zugrunde liegenden
  Koordinatentransformationen;
* [Planet Atmospheres](#planet-atmosphereslibrary): Temperatur, Druck und Dichte
  in Abhängigkeit von der Höhe auf Erde, Mars und Venus.

## Ephemeris Orbital ElementsLibrary

Bahnelemente zu einem Julianischen Tag, als Vektoren `[a e I L ϖ Ω]`:

* die Planeten, `☿Φf` bis `♆Φf`, gemeinsam beschrieben unter [♁Φf](#♁Φf);
* der Mond: seine Elemente [☾Φf](#☾Φf), seine geozentrische Position
  [☾Pos](#☾pos) und seine heliozentrische Position [☾Hf](#☾hf);
* [PeriSel](#perisel): das Datum des Mondperigäums, das einem gegebenen Datum am
  nächsten liegt;
* [MSumS](#msums) und [MSumC](#msumc): interne Hilfsfunktionen von `☾Pos`.

## Heliocentric CoordsLibrary

Heliozentrische ekliptikale Koordinaten in Astronomischen Einheiten:

* [PosΦf](#posΦf): die Position `[x y z]` aus einem Bahnelementvektor, über
  sechs Transformationen: [EaΦf](#eaΦf), [νΦf](#νΦf), [rΦf](#rΦf),
  [uΦf](#uΦf), [λΦf](#λΦf) und [βΦf](#βΦf);
* Positionsfunktionen, von einem Datum zu einer Position: [♁Pf](#♁pf),
  [♂Pf](#♂pf) und [♀Pf](#♀pf);
* [VΦf](#vΦf): die Geschwindigkeit eines Körpers aus seiner Positionsfunktion.

## Planet AtmospheresLibrary

Atmosphärenprofile in Abhängigkeit von der geometrischen Höhe, in drei
Untermenüs: [Earth](#earthlibrary), [Mars](#marslibrary) und
[Venus](#venuslibrary).

## EarthLibrary

Die Normatmosphäre der Erde (U.S. Standard Atmosphere 1976, erweitert bis
1000 km): Temperatur [T♁StdAtm](#t♁stdatm), Druck [P♁StdAtm](#p♁stdatm),
Dichte [ρ♁StdAtm](#ρ♁stdatm) und Viskosität [μ♁StdAtm](#μ♁stdatm).

## MarsLibrary

Die Marsatmosphäre mit getrennten Modellen für Tag (Viking) und Nacht
(Pathfinder) unterhalb von 120 km: [T♂DayAtm](#t♂dayatm), [P♂DayAtm](#p♂dayatm),
[ρ♂DayAtm](#ρ♂dayatm), [T♂NightAtm](#t♂nightatm), [P♂NightAtm](#p♂nightatm)
und [ρ♂NightAtm](#ρ♂nightatm).

## VenusLibrary

Die Venusatmosphäre, ein einziges globales Modell: [T♀Atm](#t♀atm),
[P♀Atm](#p♀atm) und [ρ♀Atm](#ρ♀atm).

## AstronauticsLibrary

Der Bereich „Astronautics“ der Bibliothek: Abstände zwischen Himmelskörpern und
der Entwurf interplanetarer Flugbahnen. Er hat zwei Untermenüs:

* [Flight Parameters](#flight-parameterslibrary): Abstände, größte Annäherungen
  und Sternzeit;
* [Trajectory](#trajectorylibrary): Bahnübergänge, Lambert-Problem,
  Startfenster und Swing-by-Manöver.

## Flight ParametersLibrary

* Der Abstand zwischen zwei Körpern: [DABf](#dabf) aus ihren
  Elementfunktionen, [DAToB](#datob) aus zwei Positionen und
  [DEarthToA](#dearthtoa) von der Erde aus.
* Das Datum der größten Annäherung: [T₀SDAToB](#t₀sdatob) und
  [T₀SDEarthToA](#t₀sdearthtoa) von der Erde aus.
* [θs](#θs): die mittlere Sternzeit.

## TrajectoryLibrary

* Übergänge zwischen Kreisbahnen: [Hohmann](#hohmann) und
  [BiElliptic](#bielliptic); Einschuss in eine Umlaufbahn: [TrToOrbi](#trtoorbi).
* Lambert-Problem: [LambertU](#lambertu) mit den Hilfsfunktionen
  [StumpC](#stumpc), [StumpS](#stumps) und [LamUF](#lamuf); vom Zustandsvektor
  zu den Bahnelementen: [rv2coe](#rv2coe).
* Die Kosten eines interplanetaren Transfers, [TrCost](#trcost), und deren
  Optimierung: [MinTofDV](#mintofdv), [MinΔVTraj](#minΔvtraj),
  [aTr](#atr), [MinΔDTraj](#minΔdtraj) und [MinΔtTraj](#minΔttraj), deren
  Suchtiefe durch [AstronTXPrecision](#astrontxprecision) festgelegt wird.
* [GAssist](#gassist): ein Swing-by (Gravitationsumlenkung).

## AstroExamplesLibrary

Vier kurze Programme, die zeigen, wie man aus der Astronomiebibliothek ein
eigenes RPL-Programm baut. Jedes fragt nach einem Planeten (1 bis 7 eingeben,
`ENTER`, dann `=`), berechnet einen Wert für das heutige Datum, zeigt ihn an und
lässt ihn mit Tag auf dem Stack. Sie sind zum Lesen und Anpassen gedacht.

### LightTime

Die einfache Lichtlaufzeit (OWLT) und die Umlaufzeit hin und zurück (RTT) von
der Erde zu einem Planeten am heutigen Tag: der Abstand Erde–Planet aus
[DAToB](#datob), geteilt durch die Lichtgeschwindigkeit.

### Elongation

Die Elongation eines Planeten am heutigen Tag: der Winkel Sonne–Erde–Planet,
also wie weit der Planet am Himmel von der Sonne entfernt erscheint. Eine kleine
Elongation bedeutet, dass der Planet schwer zu sehen ist.

### ApparentSize

Der scheinbare Durchmesser eines Planeten am heutigen Tag in Bogensekunden: sein
Äquatorradius im Verhältnis zu seinem Abstand von der Erde.

### SkyCoords

Die geozentrischen äquatorialen Koordinaten eines Planeten am heutigen Tag:
Rektaszension in Stunden und Deklination in Grad.

---

## ♁Φf

Mittlere Bahnelemente eines Planeten zu einem Julianischen Tag (Standish/JPL),
geliefert als `[a e I L ϖ Ω]` (AE und Grad). Die ganze Familie verwendet dieses
Format: `☿Φf` `♀Φf` `♁Φf` `♂Φf` `♃Φf` `♄Φf` `⛢Φf` `♆Φf`.

`JD` → `[a e I L ϖ Ω]`

```rpl
2451545 Ⓛ♁Φf        @ Earth mean elements at J2000 → [ a e I L ϖ Ω ]
```

## ☾Φf

Mittlere Bahnelemente des Mondes (geozentrisch), gleiche Ausgabeform wie bei
einem Planeten.

`JD` → `[a e I L ϖ Ω]`

```rpl
2451545 Ⓛ☾Φf        @ Moon mean elements at J2000
```

## ☾Pos

Geozentrische ekliptikale Position des Mondes nach der Mondtheorie von Meeus
(Länge `λ`, Breite `β`, Abstand `Δ`), genau auf ≈ 1′. Summiert die periodischen
Terme mithilfe der Hilfsfunktionen `MSumS`/`MSumC`.

`JD` → `[ λ β Δ ]`   (Grad, Grad, km)

```rpl
2451545 Ⓛ☾Pos       @ Moon geocentric ecliptic longitude / latitude / distance
```

## ☾Hf

Heliozentrische ekliptikale Position des Mondes `[x y z]` in AE – der Mond als
**Positionsfunktion**, sodass er sich genau wie ein Planet in die
Transfer-Werkzeuge einfügt.

`JD` → `[x y z]`   (AE)

```rpl
2459050.5 Ⓛ☾Hf      @ Moon heliocentric position (au)
```

---

## PosΦf

Heliozentrische ekliptikale Position `[x y z]` (AE) aus einem Bahnelementvektor.
Löst die Kepler-Gleichung und verkettet die sechs Koordinatentransformationen.
Stellt den Winkelmodus sicher auf Grad. Die Transformationen lassen sich auch
einzeln aufrufen: `EaΦf` (exzentrische Anomalie, Lösung der Kepler-Gleichung),
`νΦf` (wahre Anomalie), `rΦf` (Radius), `uΦf` (Argument der Breite), `λΦf`
(ekliptikale Länge), `βΦf` (ekliptikale Breite).

`[a e I L ϖ Ω]` → `[x y z]`

```rpl
2459050.5 Ⓛ♁Φf ⓁPosΦf     @ Earth heliocentric position on that date (au)
```

## ♁Pf

Hülle für Positionsfunktionen: Elementfunktion verknüpft mit `PosΦf`, die ein
Datum direkt auf eine heliozentrische Position `[x y z]` abbildet. Bei Bedarf je
Körper eine definieren (`♂Pf`, …).
Feste Kontrolle: `2459050.5 Ⓛ♁Pf` → `[0.468733637 -0.901591683 0.000042104]`.

`JD` → `[x y z]`

```rpl
DateTime JDN Ⓛ♁Pf     @ Earth's heliocentric position right now (au); its norm ≈ 1 au
```

## VΦf

Heliozentrische Geschwindigkeit eines Körpers durch zentrale finite Differenz
einer **Positionsfunktion** (`h = 0.5 day`).

`JD  'Pf'` → `[vx vy vz]`   (AE/Tag)

```rpl
2459050.5 'Ⓛ♁Pf' ⓁVΦf     @ (= 29.307 km/s)
@ Expecting [ 0.01498 46942 23 7.87138 25698 8⁳⁻³ -3.62016 40016 7⁳⁻⁷ ]
```

---

## DABf

Abstand zwischen zwei Körpern zu einem Datum, aus ihren **Elementfunktionen**.

`JD  'Af'  'Bf'` → `distance`   (AE)

```rpl
2459050.5 'Ⓛ♁Φf' 'Ⓛ♂Φf' ⓁDABf     @ (Earth–Mars, 2020-07-20)
@ Expecting 0.70745 83398 38 au
```

## T₀SDAToB

Julianischer Tag der größten Annäherung zweier Körper innerhalb eines
Suchfensters (Datum des minimalen Abstands). `T₀SDEarthToA` ist die auf die Erde
bezogene Variante.

`'Af'  'Bf'  JD_lo  JD_hi` → `JD_min`

```rpl
'Ⓛ♁Φf' 'Ⓛ♂Φf' 2459120 2459140 ⓁT₀SDAToB     @ (2020-10-06)
@ Expecting 2 459 129.07195
```

## θs

Mittlere Sternzeit aus einem Julianischen Datum `JD` in **Weltzeit** (UT) und
einer Länge `Ⓛ`, nach dem IAU-Polynom für die Sternzeit: `θs = GMST(JD) + L`,
reduziert auf `[0, 360)°`. Mit `L = 0` ergibt sich die mittlere Greenwich-Sternzeit
(GMST); mit der Länge des Beobachters (Ost positiv, West negativ) die mittlere
Ortssternzeit. Die Sternzeit ist der Stundenwinkel des Frühlingspunkts.

`JD  L` → `θs` (°)

```rpl
2451545 0 Ⓛθs     @ (GMST at the J2000.0 epoch, 2000-01-01 12:00 UT)
@ Expecting 280.46061 837 °
```

⚠️ `θs` ein Julianisches Datum in **Weltzeit** übergeben. `JDN` von DB48x liefert
das Julianische Datum direkt (dieser Build enthält die Korrektur des halben Tages
in JDN). Die bürgerliche (lokale) Uhrzeit zuerst in UT umrechnen. Zum Beispiel
ergibt `20201006.120000_date JDN` (06.10.2020 12:00 UT) → `2459129`, was
`-73.58 θs` in eine mittlere Ortssternzeit umwandelt.

---

## Hohmann

Hohmann-Transfer mit zwei Impulsen zwischen zwei Kreisbahnen mit den Radien
`r₁`, `r₂` um einen Körper mit Gravitationsparameter `μ`.

`r₁  r₂  μ` → `{ ΔV₁  ΔV₂  ΔV_tot  tof }`

```rpl
6678_km 42164_km ⒸGM♁ ⓁHohmann     @ (LEO→GEO)
@ Expecting { 2 425.76890 112 m/s 1 466.83863 837 m/s 3 892.60753 949 m/s 18 990.05283 42 s }
```

## BiElliptic

Bielliptischer Transfer mit drei Impulsen über eine Zwischenapoapsis `r_b`.

`r₁  r₂  r_b  μ` → `{ ΔV₁  ΔV₂  ΔV₃  ΔV_tot  tof }`

```rpl
6678_km 42164_km 200000_km ⒸGM♁ ⓁBiElliptic
@ Expecting { 3 022.18246 923 m/s 474.20023 8827 m/s 876.93561 391 m/s 4 373.31832 197 m/s 374 954.39105 8 s }
```

## TrToOrbi

Einschuss in eine Umlaufbahn / Einfang aus einem hyperbolischen Anflug: Manöver
von der Ankunftshyperbel in eine Einfangbahn (`r_a = r_p` für einen Einfang in
eine Kreisbahn setzen).

`v∞  r_p  r_a  μ` → `{ ΔV_ins  v_hyp  v_cap }`

```rpl
2.5_km/s 3689_km 3689_km ⒸGM♂ ⓁTrToOrbi     @ (circular capture)
@ Expecting { 2 021.27352 7 m/s 5 428.58216 969 m/s 3 407.30864 269 m/s }
```

## LambertU

Lambert-Problem in der Formulierung mit **universellen Variablen**
(Stumpff-Funktionen), robust für elliptische, parabolische und hyperbolische
Transfers einschließlich Geometrien nahe 180°. Liefert zu zwei Ortsvektoren und
einer Flugzeit die Geschwindigkeitsvektoren an Anfang und Ende.

`[r₁]  [r₂]  tof  μ` → `{ [v₁]  [v₂] }`

```rpl
[ 5000 10000 2100 ] [ -14600 2500 7000 ] 3600 398600 ⓁLambertU
@ full result: { [ -5.99249 46396 7 1.92536 34152 8 3.24563 65284 9 ] [ -3.31246 03109 4 -4.19661 73079 3 -0.38528 76170 68 ] }
1 GET     @ departure velocity, the vector the test compares
@ Expecting [ -5.99249 46396 7 1.92536 34152 8 3.24563 65284 9 ]
@ (Curtis, Example 5.2)
```

Hilfsfunktionen: `StumpC` (`z` → C(z)), `StumpS` (`z` → S(z)), `LamUF`
(universelles Kepler-Residuum, das von der internen Nullstellensuche verwendet
wird).

## rv2coe

Zustandsvektor in klassische Bahnelemente.

`[r]  [v]  μ` → `{ a  e  i  Ω  ω  ν }`

```rpl
[ -6045 -3490 2500 ] [ -3.457 6.618 2.533 ] 398600 Ⓛrv2coe
@ Expecting { 8 788.09511 738 0.17121 23462 84 153.24922 8518 255.27928 5334 20.06831 66506 28.44562 83066 }
```

---

## TrCost

ΔV-Kosten eines ballistischen Transfers zwischen zwei Daten, mit
**Positionsfunktionen** für Abflug- und Ankunftskörper. Löst das Lambert-Problem
zwischen beiden Positionen und bildet die Differenz zur Geschwindigkeit jedes
Körpers. Das folgende Beispiel reproduziert den Flugabschnitt Erde→Mars der
NASA-Mission **Mars 2020 (Perseverance)** – Abflug im Fenster Ende Juli 2020,
~200 Tage Reisedauer.

`t₁  t₂  'Af'  'Bf'` → `{ ΔV_tot  ΔV_dep  ΔV_arr }`   (km/s)

```rpl
2459050.5 2459250.5 'Ⓛ♁Pf' 'Ⓛ♂Pf' ⓁTrCost     @ (Earth→Mars ~200 d — Mars 2020 / Perseverance)
@ Expecting { 6.37381 3392 3.64458 48380 2 2.72922 85539 7 }
```

Der Mond lässt sich genauso einsetzen:

```rpl
2459050.5 2459250.5 'Ⓛ☾Hf' 'Ⓛ♂Pf' ⓁTrCost     @ (Moon→Mars)
@ Expecting { 7.40385 78493 9 4.67123 39159 3 2.73262 39334 5 }
```

## MinTofDV

Für ein festes Abflugdatum die Flugzeit, die das ΔV von `TrCost` minimiert
(Suche mit dem Goldenen Schnitt).

`t₁  'Af'  'Bf'  tof_lo  tof_hi` → `{ ΔV  tof }`

```rpl
1 'AstronTXPrecision' STO
2459054 'Ⓛ♁Pf' 'Ⓛ♂Pf' 150 225 ⓁMinTofDV
@ Expecting { 6.32101 29203 3 205.69843 3969 }
```

## MinΔVTraj

Optimales Startfenster: minimiert ΔV über **sowohl** Abflugdatum als auch
Flugzeit (2-D-Suche mit dem Goldenen Schnitt über `TrCost`). Das Fenster
unterhalb des 180°-Grats halten. Das Beispiel durchsucht das tatsächliche
Startfenster von **Mars 2020 (Perseverance)** Ende Juli 2020.

`'Af'  'Bf'  t₁_lo  t₁_hi  tof_lo  tof_hi` → `{ ΔV  t₁  tof }`

```rpl
1 'AstronTXPrecision' STO
'Ⓛ♁Pf' 'Ⓛ♂Pf' 2459030 2459075 150 225 ⓁMinΔVTraj     @ (Mars 2020 = Perseverance window; level 1)
@ Expecting { 6.31702 96434 2 459 055.66964 205.69843 3969 }
```

Die Laufzeit wird durch die Variable `AstronTXPrecision` (siehe unten)
bestimmt: Mit den nativen Befehlen `PosPhifN` / `LambertUN` dieses Zweigs läuft
das Beispiel im Simulator auf Stufe 1 in ≈ 70 ms, auf Stufe 3 in ≈ 220 ms.
Stufe 3 schärft nur die Daten – das minimale ΔV ist auf allen Stufen nahezu
gleich (6,31703 auf Stufe 1 gegenüber 6,31693 auf Stufe 3, also 1e-4 km/s,
während sich t₁ um 0,03 d und tof um 0,38 d verschiebt).
Ohne die Variable wird Stufe 1 verwendet.

Die Suche mit dem Goldenen Schnitt behält in jedem Schritt einen Punkt und
berechnet einen neuen, wo die frühere ternäre Suche zwei berechnete, bei
mindestens ebenso kleiner Fehlerschranke: 81 Aufrufe von `TrCost` auf Stufe 1
statt 169. Gemessen an diesem Beispiel gegenüber Stufe 6: auf Stufe 1 liegt ΔV wie
bisher innerhalb von 1e-4 km/s bei doppelter Geschwindigkeit; auf Stufe 3
innerhalb von 3e-8 km/s statt 2e-6 bei dreifacher Geschwindigkeit.

## MinΔDTraj

Transfer mit minimaler Energie für ein Abflugdatum: die Flugzeit mit der
kleinsten großen Halbachse `a` (über `aTr`). Ein 1-D-Optimum aus der Geometrie.

`t₁  'Af'  'Bf'  tof_lo  tof_hi` → `{ a  tof }`

```rpl
1 'AstronTXPrecision' STO
2459054 'Ⓛ♁Pf' 'Ⓛ♂Pf' 180 270 ⓁMinΔDTraj
@ Expecting { 1.31742 87172 4 228.76543 2099 }
```

## aTr

Große Halbachse des Transfers zwischen zwei Daten (Vis-Viva-Gleichung auf die
Lösung von `LambertU` angewendet). Wird von `MinΔDTraj` verwendet.

`t₁  t₂  'Af'  'Bf'` → `a`   (AE)

```rpl
2459054 2459282 'Ⓛ♁Pf' 'Ⓛ♂Pf' ⓁaTr
@ Expecting 1.31742 78755 9
```

## MinΔtTraj

Schnellster Transfer innerhalb eines ΔV-Budgets: die kleinste Flugzeit, bei der
`TrCost` innerhalb von `budget` bleibt (Bisektion).

`t₁  'Af'  'Bf'  budget  tof_lo  tof_hi` → `{ tof  ΔV }`

```rpl
1 'AstronTXPrecision' STO
2459054 'Ⓛ♁Pf' 'Ⓛ♂Pf' 7 150 205 ⓁMinΔtTraj     @ (7 km/s budget)
@ Expecting { 173.63281 25 6.98966 53628 5 }
```

## AstronTXPrecision

Globale Variable, die die Iterationszahl der Fensteroptimierer steuert
(`MinTofDV`, `MinΔVTraj`, `MinΔtTraj`, `MinΔDTraj`): `1`/`2`/`3` → `6`/`9`/`12`
Iterationen. Die Suche ist zweidimensional, daher wachsen die Kosten mit dem
*Quadrat* der Iterationszahl: gemessene Simulatorlaufzeit für `MinΔVTraj`
≈ 70 / 130 / 220 ms mit den nativen Befehlen `PosPhifN` / `LambertUN` dieses
Zweigs (Hardware ≈ ×8). Auf dem reinen RPL-Pfad (Zweige ohne diese Befehle)
dauern dieselben drei Läufe ≈ 16 / 35 / 63 s.
Stufe 1 zum Erkunden, Stufe 3 zum Verfeinern verwenden. Die Variable vor dem
Aufruf eines Optimierers setzen (`1 'AstronTXPrecision' STO`); die Routinen lesen
sie, um ihre Suche zu dimensionieren, und haben keinen eingebauten Standardwert.

---

## GAssist

Swing-by (Gravitationsumlenkung) im Patched-Conic-Modell. Im Bezugssystem des
Planeten behält die hyperbolische Exzessgeschwindigkeit `v∞` ihren Betrag, wird
aber um `δ` umgelenkt, mit `sin(δ/2) = 1/e` und `e = 1 + r_p·v∞²/μ`. Die
kostenlose heliozentrische Geschwindigkeitsänderung ist `Δv = 2·v∞/e` und wird
nahe `v∞ ≈ √(μ/r_p)` maximal.

`v∞  r_p  μ` → `{ δ  Δv  e }`   (Grad, m/s, –)

```rpl
5_km/s 3500_km ⒸGM♂ ⓁGAssist     @ (Mars flyby, 3500 km periapsis)
@ Expecting { 38.36994 72818 ° 3 286.18963 813 m/s 3.04303 80170 3 }
```

---

## T♁StdAtm

Atmosphärenprofile der Erde in Abhängigkeit von der **geometrischen Höhe** `Z`
(eine Länge: `2000_m`, `60_km`…). U.S. Standard Atmosphere 1976 – analytisch und
exakt für `−5 km ≤ Z ≤ 86 km` – erweitert bis `1000 km` durch die technische
Näherung von R. Braeunig (≈4 signifikante Stellen oberhalb von 86 km). Die
Erd-Familie:

* `T♁StdAtm` → Temperatur (`K`)
* `P♁StdAtm` → Druck (`MPa`)
* `ρ♁StdAtm` → Dichte (`kg/m³`), aus `P/(R·T)` in der Homosphäre
* `μ♁StdAtm` → dynamische Viskosität (`Pa·s`), Sutherland-Gesetz, `−5 km ≤ Z ≤ 86 km`

Ein `Z` außerhalb des Bereichs löst einen Fehler aus.

`Z` → Wert mit Einheit

```rpl
2000_m ⓁT♁StdAtm     @ Expecting 275.154088844 K
60_km  ⓁP♁StdAtm     @ Expecting 2.195879E-5 MPa
2000_m Ⓛρ♁StdAtm     @ Expecting 1.00655 36966 7 kg/m↑3
60_km  Ⓛμ♁StdAtm     @ Expecting 1.58371 893⁳⁻⁵ Pa·s
```

## T♂DayAtm

Atmosphärenprofile des Mars in Abhängigkeit von der geometrischen Höhe `Z`,
gültig für `−8 km ≤ Z ≤ 300 km` (R. Braeunig, Tabellen 11–15). Zwei unabhängige
Tageszeitmodelle unterhalb von 120 km – Tagseite nach Viking 1&2, Nachtseite nach
Mars Pathfinder –, die oberhalb von 120 km das gemeinsame obere Modell aus
Tabelle 15 verwenden (dort tritt in den Nachtkurven eine kleine Stufe auf). Die
Mars-Familie:

* Tag:   `T♂DayAtm` (`K`) · `P♂DayAtm` (`Pa`) · `ρ♂DayAtm` (`kg/m³`)
* Nacht: `T♂NightAtm` (`K`) · `P♂NightAtm` (`Pa`) · `ρ♂NightAtm` (`kg/m³`)

Die Dichte unterhalb von 120 km ist `P/(R·TM)` mit `R = 191.181 J/(kg·K)`.

`Z` → Wert mit Einheit

```rpl
0_m    ⓁT♂DayAtm      @ Expecting 228.50 K
50_km  ⓁP♂DayAtm      @ Expecting 3.28196 Pa
0_m    ⓁT♂NightAtm    @ Expecting 198. K
50_km  Ⓛρ♂NightAtm    @ Expecting 9.19789 41696 2⁳⁻⁵ kg/m↑3
```

## T♀Atm

Atmosphärenprofile der Venus in Abhängigkeit von der geometrischen Höhe `Z`,
gültig für `−3 km ≤ Z ≤ 300 km` (R. Braeunig, Tabellen 16–20). Die Venus hat in
der unteren Atmosphäre einen vernachlässigbaren Tag-Nacht-Unterschied, daher gibt
es nur ein globales Funktionstrio (keine Tageszeitaufteilung):

* `T♀Atm` → Temperatur (`K`)
* `P♀Atm` → Druck (`Pa`)
* `ρ♀Atm` → Dichte (`kg/m³`), `P/(R·TM)` mit `R = 191.357 J/(kg·K)` unterhalb von 100 km

An der Grenze bei 100 km tritt eine kleine, dokumentierte Stufe auf (`TM`
darunter → kinetische Temperatur `T` darüber). Daten von Pioneer Venus unterhalb
von 100 km, darüber Bougher et al. 1986.

`Z` → Wert mit Einheit

```rpl
0_m    ⓁT♀Atm         @ Expecting 735.000 K
50_km  ⓁP♀Atm         @ Expecting 106176 Pa
87_km  Ⓛρ♀Atm         @ Expecting 2.39307 64108 9⁳⁻³ kg/m↑3
```


<!-- ========== Per-function reference fiches (added 2026-08-08) ========== -->

## P♂DayAtm

Druck auf der **Tagseite** des Mars (Viking) in Abhängigkeit von der geometrischen Höhe `Z`, Braeunig-Tabellen 13/15 (−8…300 km).

`Z` → Druck (`Pa`)

```rpl
0_m ⓁP♂DayAtm     @ Expecting 610.5 Pa
```

## ρ♂DayAtm

Dichte auf der **Tagseite** des Mars in Abhängigkeit von `Z`, `ρ=P/(R·T)` bis 120 km + Braeunig-Tabelle 15 (−8…300 km).

`Z` → Dichte (`kg/m³`)

```rpl
0_m Ⓛρ♂DayAtm     @ Expecting 0.01397 50939 1 kg/m↑3
```

## T♂NightAtm

Temperatur auf der **Nachtseite** des Mars (Pathfinder) in Abhängigkeit von `Z`, Braeunig-Tabellen 12/13.

`Z` → Temperatur (`K`)

```rpl
0_m ⓁT♂NightAtm     @ Expecting 198. K
```

## P♂NightAtm

Druck auf der **Nachtseite** des Mars (Pathfinder) in Abhängigkeit von `Z`, Braeunig-Tabelle 13.

`Z` → Druck (`Pa`)

```rpl
0_m ⓁP♂NightAtm     @ Expecting 610.5 Pa
```

## ρ♂NightAtm

Dichte auf der **Nachtseite** des Mars in Abhängigkeit von `Z`, `ρ=P/(R·T)` bis 120 km.

`Z` → Dichte (`kg/m³`)

```rpl
0_m Ⓛρ♂NightAtm     @ Expecting 1.61278 23022 9⁳⁻² kg/m↑3
```

## P♀Atm

Druck der Venus (ein globales Modell) in Abhängigkeit von `Z`, Braeunig-Tabellen 18/20 (−3…300 km).

`Z` → Druck (`Pa`)

```rpl
0_m ⓁP♀Atm     @ Expecting 9 332 000 Pa
```

## ρ♀Atm

Dichte der Venus in Abhängigkeit von `Z`, `ρ=P/(R·T)` bis 100 km + Braeunig-Tabelle 20 (−3…300 km).

`Z` → Dichte (`kg/m³`)

```rpl
0_m Ⓛρ♀Atm     @ Expecting 66.35032 23789 kg/m↑3
```

## P♁StdAtm

Druck der Erde in Abhängigkeit von der geometrischen Höhe `Z` – U.S. Standard Atmosphere 1976 (bis 86 km) + Braeunig-Näherung bis 1000 km. Teil der Erd-Familie (`T/P/ρ/μ♁StdAtm`).

`Z` → Druck (`MPa`)

```rpl
2000_m ⓁP♁StdAtm     @ Expecting 0.07950 14065 71 MPa
```

## ρ♁StdAtm

Dichte der Erde in Abhängigkeit von `Z`, `ρ=P/(R·T)` in der Homosphäre (USSA 1976). Erd-Familie (`T/P/ρ/μ♁StdAtm`).

`Z` → Dichte (`kg/m³`)

```rpl
2000_m Ⓛρ♁StdAtm     @ Expecting 1.00655 36966 7 kg/m↑3
```

## μ♁StdAtm

Dynamische Viskosität der Erde in Abhängigkeit von `Z` (Sutherland-Gesetz auf Basis der Temperatur nach USSA 1976), gültig für −5…86 km. Erd-Familie.

`Z` → Viskosität (`Pa·s`)

```rpl
2000_m Ⓛμ♁StdAtm     @ Expecting 1.72598 1622⁳⁻⁵ Pa·s
```

## ☿Φf

Mittlere Bahnelemente des Merkur zu einem Julianischen Tag (Standish/JPL), `[a e I L ϖ Ω]` (AE, Grad). Planetenfamilie: `☿♀♁♂♃♄⛢♆Φf`.

`JD` → `[a e I L ϖ Ω]`

```rpl
2459050.5 Ⓛ☿Φf     @ Expecting [ 0.38709 93460 31 0.20563 98466 28 7.00375 68739 30 967.29907 22 77.49077 25784 48.30500 97233 ]
```

## ♀Φf

Mittlere Bahnelemente der Venus zu einem Julianischen Tag (Standish/JPL), `[a e I L ϖ Ω]`.

`JD` → `[a e I L ϖ Ω]`

```rpl
2459050.5 Ⓛ♀Φf     @ Expecting [ 0.72333 64614 09 6.76828 05507 2⁳⁻³ 3.39451 39394 2 12 206.76933 6 131.60301 8568 76.62277 93421 ]
```

## ♂Φf

Mittlere Bahnelemente des Mars zu einem Julianischen Tag (Standish/JPL), `[a e I L ϖ Ω]`.

`JD` → `[a e I L ϖ Ω]`

```rpl
2459050.5 Ⓛ♂Φf     @ Expecting [ 1.52371 41353 9 9.34102 96673 8⁳⁻² 1.84802 05220 6 3 928.57570 696 -23.85230 7869 49.49941 81741 ]
```

## ♃Φf

Mittlere Bahnelemente des Jupiter zu einem Julianischen Tag (Standish/JPL), `[a e I L ϖ Ω]`.

`JD` → `[a e I L ϖ Ω]`

```rpl
2459050.5 Ⓛ♃Φf     @ Expecting [ 5.20286 31488 5 4.83590 06491⁳⁻² 1.30401 94372 2 658.00457 362 14.77215 1808 100.51597 0931 ]
```

## ♄Φf

Mittlere Bahnelemente des Saturn zu einem Julianischen Tag (Standish/JPL), `[a e I L ϖ Ω]`.

`JD` → `[a e I L ϖ Ω]`

```rpl
2459050.5 Ⓛ♄Φf     @ Expecting [ 9.53641 89549 7 0.05375 70089 05 2.48638 97159 5 301.16371 3908 92.51278 39761 113.60310 4226 ]
```

## ⛢Φf

Mittlere Bahnelemente des Uranus zu einem Julianischen Tag (Standish/JPL), `[a e I L ϖ Ω]`.

`JD` → `[a e I L ϖ Ω]`

```rpl
2459050.5 Ⓛ⛢Φf     @ Expecting [ 19.18876 15191 4.72484 04631 5⁳⁻² 0.77213 86161 29 401.28661 5394 171.03812 6823 74.02563 89905 ]
```

## ♆Φf

Mittlere Bahnelemente des Neptun zu einem Julianischen Tag (Standish/JPL), `[a e I L ϖ Ω]`.

`JD` → `[a e I L ϖ Ω]`

```rpl
2459050.5 Ⓛ♆Φf     @ Expecting [ 30.06997 67852 8.60097 02334⁳⁻³ 1.77011 61557 1 -10.22892 9721 44.89850 9482 131.78318 0489 ]
```

## ♂Pf

Heliozentrische ekliptikale Position des Mars zu einem Julianischen Tag (`♂Φf` verknüpft mit `PosΦf`). Gegenstück zu `♁Pf`.
Feste Kontrolle: `2459050.5 Ⓛ♂Pf` → `[1.159010882 -0.753079682 -0.044216374]`.

`JD` → `[x y z]` (AE)

```rpl
DateTime JDN Ⓛ♂Pf     @ Mars' heliocentric position right now (au); its norm ~ 1.5 au
```

## DAToB

Abstand zwischen zwei heliozentrischen Ortsvektoren, `|A−B|`, in AE. Grundfunktion für `DABf`/`T₀SD*`.
Kontrolle der Grundfunktion: `[1 0 0] [0 1 0] DAToB` → `1.41421356 au`.

`[A] [B]` → `d` (AE)

Das Live-Beispiel verkettet `♁Pf` und `♂Pf` zum heutigen Datum und liefert daher
den **aktuellen Abstand Erde–Mars** – der Wert ändert sich bei jeder Ausführung:

```rpl
DateTime JDN DUP Ⓛ♁Pf SWAP Ⓛ♂Pf ⓁDAToB   @ current Earth-Mars distance (au)
```

## DEarthToA

Abstand Erde–Körper zu einem Datum, mit **fest eingebauter Erde**: Datum und
Elementfunktion des Zielkörpers angeben (wie bei `DABf`, aber der erste Körper
ist immer die Erde). Genau das unterscheidet sie von `DAToB`, das zwei beliebige
Vektoren entgegennimmt. Feste Kontrolle: `2459050.5 'Ⓛ♂Φf' DEarthToA` →
`0.707458 au` (Erde–Mars).

`JD  'Af'` → `d` (AE)

```rpl
DateTime JDN 'Ⓛ♀Φf' ⓁDEarthToA   @ current Earth-Venus distance (au)
```

## T₀SDEarthToA

Julianischer Tag der größten Annäherung eines Körpers **an die Erde** im Bereich `[JD1 JD2]` (auf die Erde bezogenes `T₀SDAToB`; die Elementfunktion des Körpers als `'Ⓛ…'` übergeben).

`'Ⓛ♂Φf' JD1 JD2` → `JDmin`

```rpl
'Ⓛ♂Φf' 2459120 2459140 ⓁT₀SDEarthToA     @ (Mars, 2020-10-06)
@ Expecting 2 459 129.07195
```

## EaΦf

Exzentrische Anomalie `E` durch Lösen der Kepler-Gleichung (Root). Baustein von `PosΦf`.

`e M` → `E` (°)

```rpl
0.0167 5.0 ⓁEaΦf     @ Expecting EaLΦ=5.08480 48182 5 °
```

## νΦf

Wahre Anomalie `ν` aus Exzentrizität und exzentrischer Anomalie. Baustein von `PosΦf`.

`e E` → `ν` (°)

```rpl
0.0167 5.0848 ⓁνΦf     @ Expecting 5.17032 19838 5 °
```

## rΦf

Heliozentrischer Abstand `r` aus großer Halbachse, Exzentrizität und exzentrischer Anomalie. Baustein von `PosΦf`.

`a e E` → `r` (AE)

```rpl
1.0 0.0167 5.0848 ⓁrΦf     @ Expecting 0.98336 57209 61
```

## uΦf

Argument der Breite `u` aus Argument des Perihels und wahrer Anomalie. Baustein von `PosΦf`.

`ω ν` → `u` (°)

```rpl
30 60 ⓁuΦf     @ Expecting 90
```

## λΦf

Ekliptikale Länge `λ` aus Knoten, Bahnneigung und Argument der Breite. Baustein von `PosΦf`.

`Ω I u` → `λ` (°)

```rpl
100 7 50 ⓁλΦf     @ Expecting 149.78878 4155 °
```

## βΦf

Ekliptikale Breite `β` aus Bahnneigung und Argument der Breite. Baustein von `PosΦf`.

`I u` → `β` (°)

```rpl
7.0 50 ⓁβΦf     @ Expecting 5.35678 17402 6 °
```

## MSumC

Σ von `c·cos(row·av)` über eine Tabelle periodischer Terme nach Meeus. Interne Hilfsfunktion von `☾Pos` (Mond), selten einzeln aufgerufen; die Eingabe `tbl` ist eine Termmatrix.

`av tbl` → `Σ`

```
(internal — see Ⓛ☾Pos)
```

## MSumS

Σ von `c·sin(row·av)` über eine Tabelle periodischer Terme nach Meeus. Interne Hilfsfunktion von `☾Pos` (Mond).

`av tbl` → `Σ`

```
(internal — see Ⓛ☾Pos)
```

## StumpC

Stumpff-Funktion `C(z)` (drei numerische Bereiche). Baustein des Lambert-Lösers mit universellen Variablen.

`z` → `C(z)`

```rpl
1.539854 ⓁStumpC     @ Expecting 0.43904 36562 93
```

## StumpS

Stumpff-Funktion `S(z)` (drei numerische Bereiche). Baustein des Lambert-Lösers.

`z` → `S(z)`

```rpl
1.539854 ⓁStumpS     @ Expecting 0.15429 50940 11
```

## LamUF

Residuum `F(z)` der Flugzeit im Lambert-Verfahren mit universellen Variablen (Nullstelle wird von `LambertU` gesucht). Argumente `z r1 r2 A μ dt`.

`z r1 r2 A μ dt` → `F(z)`

```rpl
1.0 11375.85162 16383.22313 12372.27203 398600 3600 ⓁLamUF     @ Expecting -192 258.13236 1
```

## PeriSel

Zeitpunkt des Durchgangs des Mondes durch das Perigäum (Selene), der einem gegebenen Datum am nächsten liegt, nach Meeus' *Astronomical Algorithms* (2. Aufl., Kap. 50, vollständige Tabelle 50.A). Die Eingabe ist ein Julianischer Tag (oder ein Datumswert); das Ergebnis ist der Julianische Tag des Perigäums.

`JD` → `JDperigee`

```rpl
2464291.5 ⓁPeriSel     @ (lunar perigee 2034-Nov-25)
@ Expecting 2 464 292.42195
```
