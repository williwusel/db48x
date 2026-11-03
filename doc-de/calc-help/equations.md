# Gleichungsbibliothek

Der Rechner DB48X verfügt über eine Bibliothek von Gleichungen aus Mathematik,
Physik, Chemie und Informatik. Die eingebauten Gleichungen können mit der
Konfigurationsdatei `config/equations.csv` erweitert werden.


Jede Simulation der Bibliothek kann auch mit unsicheren Eingangsgrößen
ausgeführt werden: Der Befehl σROOT im Untermenü Functions des Bereichs Uncertainty
der Funktionsbibliothek liefert jede Unbekannte mit ihrer Standardunsicherheit.

## Columns and Beams

Die 21 Variablen im Abschnitt Columns and Beams sind:

* `ε`: Exzentrizität (Versatz) der Last (Dim.: Länge)
* `σcr`: Knickspannung (Dim.: Druck=Kraft/Fläche, in SI: Pascal, Pa)
* `σmax`: Maximale Spannung (Dim.: Druck=Kraft/Fläche, in SI: Pascal, Pa)
* `θ`: Neigung bei `x` (Dim.: Winkel)
* `A`: Querschnittsfläche
* `a`: Abstand zur Einzellast
* `ε`: Exzentrizität (Dim.: Länge)
* `c`: Abstand zur Randfaser ([Eccentric Columns](#Eccentric Columns)) oder Abstand zum angreifenden Moment ([Beams](#Beams))
* `E`: Elastizitätsmodul (Dim.: Druck=Kraft/Fläche, in SI: Pascal, Pa)
* `I`: Flächenträgheitsmoment (Dim.: Länge^4, in SI: m^4)
* `K`: Knicklängenbeiwert der Stütze
* `L`: Länge der Stütze oder des Balkens
* `M`: Angreifendes Moment (Dim.: Länge·Kraft, in SI: N·m)
* `Mx`: Inneres Biegemoment bei `x` (Dim.: Länge·Kraft, in SI: N·m)
* `P`: Last ([Eccentric Columns](#Eccentric Columns)) oder Einzellast ([beams](#Beams)) (Dim.: Kraft)
* `Pcr`: Knicklast (Dim.: Kraft)
* `r`: Trägheitsradius
* `V`: Querkraft bei `x`
* `w`: Streckenlast (Dim.: Kraft)
* `x`: Abstand entlang des Balkens
* `y`: Durchbiegung bei `x` (Dim.: Länge)

Bei Einfeldträgern und Kragträgern ([Simple Deflection](#Simple Deflection)) bis ([Cantilever Shear](#Cantilever Shear)) unterscheiden sich die Rechnungen je nach Lage von `x` relativ zu den Lasten.

* Angreifende Lasten sind nach unten positiv.
* Das angreifende Moment ist gegen den Uhrzeigersinn positiv.
* Die Durchbiegung ist nach oben positiv.
* Die Neigung ist gegen den Uhrzeigersinn positiv
* Das innere Biegemoment ist am linken Teil gegen den Uhrzeigersinn positiv.
* Die Querkraft ist am linken Teil nach unten positiv.

### Elastic Buckling

Diese Gleichungen gelten für eine schlanke Stütze (`K·L/r>100`) mit dem Knicklängenbeiwert `K`.

![Elastic Buckling](img/ElasticBuckling.bmp)

* Berechnung von `[Pcr_kN;σcr_kPa]` (Knicklast; Knickspannung) aus 6 bekannten Variablen:
```rpl
L=7.3152_m  r=4.1148_cm  E=199947961.502_kPa  A=53.0967_cm^2  K=0.7  I=8990598.7930_mm^4
@ Expecting [ Pcr=676.60192 6324 kN σcr=127 428.24437 8 kPa ]
'ROOT(ⒺElastic Buckling;[Pcr;σcr];[1_kN;1_kPa])'
```

### Eccentric Columns

Diese Gleichungen gelten für eine schlanke Stütze (`K·L/r>100`) mit dem Knicklängenbeiwert `K`.

![Eccentric Columns](img/EccentricColumns.bmp)

* Berechnung von `[σmax_kPa;I_mm^4]` (Maximale Spannung; Flächenträgheitsmoment) aus 8 bekannten Variablen:
```rpl
L=6.6542_m  A=187.9351_cm^2  r=8.4836_cm  E=206842718.795_kPa  K=1  P=1908.2571_kN  c=15.24_cm  ε=1.1806_cm
@ Expecting [ σmax=140 853.09700 6 kPa I=135 259 652.161 mm↑4 ]
'ROOT(ⒺEccentric Columns;[σmax;I];[1_kPa;1_mm^4])'
```

### Simple Deflection

![Simple Deflection](img/SimpleDeflection.bmp)

* Berechnung von `[y_in]` (Durchbiegung bei `x`) aus 9 bekannten Variablen:
```rpl
L=20_ft  E=29000000_psi  I=40_in^4  a=10_ft  P=674.427_lbf  c=17_ft  M=3687.81_ft*lbf  w=102.783_lbf/ft  x=9_ft
@ Expecting [ y=-0.60048 54094 96 in ]
'ROOT(ⒺSimple Deflection;[y];[1_in])'
```

### Simple Slope

![Simple Slope](img/SimpleSlope.bmp)

* Berechnung von `[Θ_°]` (Neigung bei `x`) aus 9 bekannten Variablen:
```rpl
L=20_ft  E=29000000_psi  I=40_in^4  a=10_ft  P=674.427_lbf  c=17_ft  M=3687.81_ft*lbf
 w=102.783_lbf/ft  x=9_ft
@ Expecting [ θ=-8.76317 82526 7⁳⁻² ° ]
'ROOT(ⒺSimple Slope;[θ];[0_°])'
```

### Simple Moment

![Simple Moment](img/SimpleMoment.bmp)

* Berechnung von `[Mx_ft*lbf]` (Inneres Biegemoment bei `x`) aus 7 bekannten Variablen:
```rpl
L=20_ft  a=10_ft  P=674.427_lbf  c=17_ft  M=3687.81_ft*lbf  w=102.783_lbf/ft  x=9_ft
@ Expecting [ Mx=9 782.1945 ft·lbf ]
'ROOT(ⒺSimple Moment;[Mx];[1_ft*lbf])'
```

### Simple Shear

![Simple Shear](img/SimpleShear.bmp)

* Berechnung von `[V_lbf]` (Querkraft bei `x`) aus 6 bekannten Variablen:
```rpl
L=20_ft  a=10_ft  P=674.427_lbf  M=3687.81_ft*lbf  w=102.783_lbf/ft  x=9_ft
@ Expecting [ V=624.387 lbf ]
'ROOT(ⒺSimple Shear;[V];[1_lbf])'
```

### Cantilever Deflection

![Cantilever Deflection](img/CantileverDeflection.bmp)

* Berechnung von `[y_in]` (Durchbiegung bei `x`) aus 9 bekannten Variablen:
```rpl
L=10_ft  E=29000000_psi  I=15_in^4  P=500_lbf  M=800_ft*lbf  a=3_ft  c=6_ft  w=100_lbf/ft  x=8_ft
@ Expecting [ y=-0.33163 03448 28 in ]
'ROOT(ⒺCantilever Deflection;[y];[0_in])'
```

### Cantilever Slope

![Cantilever Slope](img/CantileverSlope.bmp)

* Berechnung von `[Θ_°]` (Neigung bei `x`) aus 9 bekannten Variablen:
```rpl
L=10_ft  E=29000000_psi  I=15_in^4  P=500_lbf  M=800_ft*lbf  a=3_ft  c=6_ft  w=100_lbf/ft  x=8_ft
@ Expecting [ θ=-0.26522 01876 49 ° ]
'ROOT(ⒺCantilever Slope;[θ];[0_°])'
```

### Cantilever Moment

![Cantilever Moment](img/CantileverMoment.bmp)

* Berechnung von `[Mx_ft*lbf]` (Inneres Biegemoment bei `x`) aus 7 bekannten Variablen:
```rpl
L=10_ft  P=500_lbf  M=800_ft*lbf  a=3_ft  c=6_ft  w=100_lbf/ft  x=8_ft
@ Expecting [ Mx=-200 ft·lbf ]
'ROOT(ⒺCantilever Moment;[Mx];[1_ft*lbf])'
```

### Cantilever Shear

![Cantilever Shear](img/CantileverShear.bmp)

* Berechnung von `[V_lbf]` (Querkraft bei `x`) aus 5 bekannten Variablen:
```rpl
L=10_ft  P=500_lbf  a=3_ft  x=8_ft  w=100_lbf/ft
@ Expecting [ V=200 lbf ]
'ROOT(ⒺCantilever Shear;[V];[1_lbf])'
```


## Electricity

Die 78 Variablen im Abschnitt Electricity sind:

* `εr`: Relative Permittivität
* `μr`: Relative Permeabilität
* `ω`: Kreisfrequenz (Dim.: Winkel/Zeit)
* `ω₀`: Resonanz-Kreisfrequenz (Dim.: Winkel/Zeit)
* `φ`: Phasenwinkel
* `φp`: Phasenwinkel der Parallelschaltung
* `φs`: Phasenwinkel der Reihenschaltung
* `θ₁`: Erster Sichtwinkel bezogen auf das linke Ende des Drahts
* `θ₂`: Zweiter Sichtwinkel bezogen auf das rechte Ende des Drahts
* `ρ`: Spezifischer Widerstand (Dim.: Widerstand·Länge; in SI: Ohm·Meter, Ω·m) oder Raumladungsdichte ([Drift Speed & Current Density](#Drift Speed & Current Density)) (Dim.: Ladung/Volumen, in SI: C/m^3)
* `ρ0`: Spezifischer Widerstand bei der Bezugstemperatur `T0` (Dim.: Widerstand·Länge; in SI: Ohm·Meter, Ω·m)
* `ΔI`: Stromänderung (Dim.: Ladung/Zeit; in SI: Ampere, A)
* `Δt`: Zeitänderung
* `ΔV`: Spannungsänderung (Dim.: Energie/Ladung; in SI: Volt, V)
* `A`: Drahtquerschnitt ([Wire Resistance](#Wire Resistance)) oder Spulenquerschnitt ([Solenoid Inductance](#Solenoid Inductance)) oder Plattenfläche ([Plate Capacitor](#Plate Capacitor))
* `C`: Kapazität (Dim.: Ladung^2/Energie; in SI: Farad, F)
* `C1`: Erste Kapazität (Dim.: Ladung^2/Energie; in SI: Farad, F)
* `C2`: Zweite Kapazität (Dim.: Ladung^2/Energie; in SI: Farad, F)
* `Cp`: Parallelkapazität (Dim.: Ladung^2/Energie; in SI: Farad, F)
* `Cs`: Reihenkapazität (Dim.: Ladung^2/Energie; in SI: Farad, F)
* `d`: Plattenabstand (Dim.: Länge)
* `E`: Energie (Dim.: Ladung·Spannung, in SI: Joule, J)
* `Er`: Elektrisches Feld im Abstand `r` von der Quelle (Dim.: Kraft/Ladung; in SI: N/C = V/m)
* `Ep`: Elektrisches Feld über einer unendlichen Platte (Dim.: Kraft/Ladung; in SI: N/C = V/m)
* `Ein`: Elektrisches Feld in einem Plattenkondensator (Dim.: Kraft/Ladung; in SI: N/C = V/m)
* `F`: Kraft zwischen Ladungen
* `f`: Frequenz (Dim.: Zeit^-1)
* `f0`: Resonanzfrequenz (Dim.: Zeit^-1)
* `I`: Strom oder Gesamtstrom ([Current Divider](#Current Divider)) (Dim.: Ladung/Zeit; in SI: Ampere, A)
* `I1`: Strom in `R1` (Dim.: Ladung/Zeit; in SI: Ampere, A)
* `Imax`: Maximaler Strom (Dim.: Ladung/Zeit; in SI: Ampere, A)
* `L`: Induktivität (Dim.: Energie/Strom^2; in SI: Henry, H) oder Länge ([Wire Resistance](#Wire Resistance)), ([Cylindrical Capacitor](#Cylindrical Capacitor))
* `Lp`: Parallelinduktivität (Dim.: Energie/Strom^2; in SI: Henry, H)
* `Ls`: Reiheninduktivität (Dim.: Energie/Strom^2; in SI: Henry, H)
* `N`: Windungszahl
* `P`: Leistung (Dim.: Energie/Zeit)
* `q`: Ladung (in SI: Coulomb, C)
* `q1`: Erste Punktladung (in SI: Coulomb, C)
* `q2`: Zweite Punktladung (in SI: Coulomb, C)
* `qtest`: Probeladung (in SI: Coulomb, C)
* `Qp`: Güte der Parallelschaltung
* `Qs`: Güte der Reihenschaltung
* `r`: Ladungsabstand
* `R`: Widerstand (Dim.: Energie·Zeit/Ladung^2; in SI: Ohm, Ω)
* `R1`: Erster Widerstand (Dim.: Energie·Zeit/Ladung^2; in SI: Ohm, Ω)
* `R2`: Zweiter Widerstand (Dim.: Energie·Zeit/Ladung^2; in SI: Ohm, Ω)
* `ri`: Innenradius
* `ro`: Außenradius
* `Rp`: Parallelwiderstand (Dim.: Energie·Zeit/Ladung^2; in SI: Ohm, Ω)
* `Rs`: Reihenwiderstand (Dim.: Energie·Zeit/Ladung^2; in SI: Ohm, Ω)
* `t`: Zeit
* `ti`: Anfangszeit
* `tf`: Endzeit
* `V`: Spannung oder Gesamtspannung (Dim.: Energie/Ladung; in SI: Volt, V)
* `V1`: Spannung über `R1` (Dim.: Energie/Ladung; in SI: Volt, V)
* `Vi`: Anfangsspannung (Dim.: Energie/Ladung; in SI: Volt, V)
* `Vf`: Endspannung (Dim.: Energie/Ladung; in SI: Volt, V)
* `Vmax`: Maximale Spannung (Dim.: Energie/Ladung; in SI: Volt, V)
* `XC`: Blindwiderstand des Kondensators (Dim.: Energie·Zeit/Ladung^2; in SI: Ohm, Ω)
* `XL`: Blindwiderstand der Spule (Dim.: Energie·Zeit/Ladung^2; in SI: Ohm, Ω)
* `σ`: Leitfähigkeit (Dim.: (Widerstand·Länge)^-1; in SI: Siemens/Meter, S/m) oder Flächenladungsdichte ([E field infinite plate](#E field infinite plate)), ([Plate capacitor](#Plate capacitor)) (Dim.: Ladung/Fläche, in SI: C/m^2)
* `T`: Temperatur (in SI: K)
* `T0`: Feste Bezugstemperatur für die Messung des spezifischen Widerstands (in SI: K)
* `uE`: Volumendichte der elektrischen Energie (Dim.: Energie/Volumen)
* `αT`: Temperaturkoeffizient des spezifischen Widerstands (Dim.: Temperatur^-1, in SI: K^-1)
* `λ`: Linienladungsdichte (Dim.: Ladung/Länge, in SI: C/m)
* `J`: Stromdichte (Dim.: Strom/Fläche, in SI: A/m^2)
* `Je`: Elektronenstromdichte (Dim.: Strom/Fläche, in SI: A/m^2)
* `Jh`: Löcherstromdichte (Dim.: Strom/Fläche, in SI: A/m^2)
* `vd`: Driftgeschwindigkeit
* `n`: Ladungsträgerdichte (Dim.: Volumen^-1)
* `ne`: Elektronendichte (Dim.: Volumen^-1)
* `nh`: Löcherdichte (Dim.: Volumen^-1)
* `μe`: Elektronenbeweglichkeit (Dim.: Geschwindigkeit/(elektrisches Feld), in SI: m^2/(V·s))
* `μh`: Löcherbeweglichkeit (Dim.: Geschwindigkeit/(elektrisches Feld), in SI: m^2/(V·s))
* `τc`: Mittlere freie Zeit zwischen Stößen
* `meeff`: Effektive Masse der Elektronen
* `mheff`: Effektive Masse der Löcher

### Coulomb’s Law & E Field

Diese Gleichungen beschreiben die elektrostatische Kraft zwischen zwei geladenen Punktteilchen und das elektrische Feld am Ort einer Probeladung, die eine der beiden Ladungen `q1` oder `q2` im Ausdruck der elektrischen Kraft ersetzt. Ein endlicher Körper mit einer Nettoladung `q1` kann als Punktladung betrachtet werden, wenn der Abstand zum Ort der Punktladung `q2` viel größer ist als die Abmessung des Körpers; siehe Beispiel 2 für die Näherungsrechnung der elektrischen Kraft und des elektrischen Felds weit entfernt von einer geladenen Platte.

* **Beispiel 1**. Berechnung von `[F_N;Er_N/C]` (Elektrische Kraft; Elektrisches Feld am Ort `r`) aus 5 bekannten Variablen:
```rpl
q1=1.6E-19_C  q2=1.6E-19_C  r=4.00E-13_cm  εr=1  qtest=1.6E-19_C
@ Expecting [ F=14.38008 28579 N Er=8.98755 17861 7⁳¹⁹ N/C ]
'ROOT(ⒺCoulomb’s Law & E Field;[F;Er];[1_N;1_N/C])'
```

* **Beispiel 2**. Eine quadratische Metallplatte mit der Seitenlänge `L = 8_cm` trägt eine Ladung von `q1 = 6_μC`. Näherungswerte der elektrischen Kraft und des elektrischen Felds für eine Punktladung `q2 = 1_μC` im Abstand `r = 3_m` lassen sich mit dem Coulombschen Gesetz berechnen, wenn der Abstand viel größer ist als die Abmessung der Platte, `r >> L`. Die ganze Platte wird tatsächlich als Punktladung betrachtet, sofern `r > 10 · L`. Daher Berechnung von `[F_N;Er_N/C]`:
```rpl
L=8_cm r=3_m q1=6E-6_C  q2=1E-6_C  r=3_m  εr=1  qtest=1E-6_C
@ Expecting [ F=5.99170 11907 8⁳⁻³ N Er=5 991.70119 078 N/C ]
if 'r > 10*L' then
 'ROOT(ⒺCoulomb’s Law & E Field;[F;Er];[1_N;1_N/C])'
end
```

### E Field Infinite Line

Der Ausdruck für das radiale elektrische Feld im Abstand `r` gilt näherungsweise, wenn dieser Abstand `r << L` erfüllt, und ist daher auch auf einen Draht endlicher Länge `L` anwendbar.

* Berechnung von `[λ_C/m;Er_N/C]` (Linienladungsdichte; Elektrisches Feld am Ort `r`) aus 4 bekannten Variablen:
```rpl
Q=5E-6_C  L=3_m  r=0.05_m  εr=1
@ Expecting [ λ=1.66666 66666 7⁳⁻⁶ C/m Er=599 170.11907 8 N/C ]
'ROOT(ⒺE Field Infinite Line;[λ;Er];[1_C/m;1_N/C])'
@ Keep
```
Der folgende Code speichert den Referenzwert zum Vergleich mit Beispiel 2 in [E Field Finite Line](#E Field Finite Line):
```rpl
@ Save the reference value for comparison below
Er0=Er
```

### E Field Finite Line

Der Ausdruck des radialen elektrischen Felds im Abstand `r` hängt von den Sichtwinkeln `θ₁` und `θ₂` bezogen auf die Enden des Drahts endlicher Länge `L` ab.

![E field finite line](img/E_Field_Finite_Line.bmp)

* **Beispiel 1.** Berechnung von `[λ_C/m;Er_N/C]` (Linienladungsdichte; Elektrisches Feld am Ort `r`) aus 6 bekannten Variablen sowie mit dem Abstand `r=(L/2)/tanθ₁` und dem Winkel `θ₂=360°-θ₁` (siehe Abbildung):
```rpl
r='(3_m)/(2*tan 30_°)' θ₂='360_°-30_°'
Q=5E-6_C  L=3_m  r=2.5981_m  εr=1  θ₁=30_°
@ Expecting [ λ=1.66666 66666 7⁳⁻⁶ C/m Er=5 765.46436 894 N/C ]
'ROOT(ⒺE Field Finite Line;[λ;Er];[1_C/m;1_N/C])'
@ Keep
```

* **Beispiel 2.** Um zu zeigen, dass die unendliche Linie des vorigen Abschnitts den endlichen Fall annähern kann (wenn `r << L`, erfüllt bei `r < L/10`), berechnen wir `[λ_C/m;Er_N/C]` (Linienladungsdichte; Elektrisches Feld am Ort `r`) mit den Winkeln `θ₁=ATAN((L/2)/r)` und `θ₂=360°-θ₁` (siehe Abbildung):
```rpl
Q=5E-6_C  L=3_m  r=5_cm  εr=1  θ₁='atan(L/2/r)' θ₂='360_°-θ₁'
if 'r < L/10' then
@ Expecting [ λ=1.66666 66666 7⁳⁻⁶ C/m Er=598 837.52392 7 N/C ]
'ROOT(ⒺE Field Finite Line;[λ;Er];[1_C/m;1_N/C])'
end
@ Keep
```
Relative Differenz unter der Bedingung `5_cm << 3_m` mit dem Beispiel aus [E Field Infinite Line](#E Field Infinite Line) prüfen
```rpl
Er0 Er %Ch
@ Expecting -0.05550 93020 85
@ % of relative difference
```

### E Field Infinite Plate

Der Ausdruck des senkrechten elektrischen Felds ist über einer unendlichen Platte konstant und kann das Feld im Abstand `d` von einer endlichen Platte annähern, wenn dieser im Vergleich zu den Abmessungen (Länge oder Breite `L`) der Platte sehr klein ist. Ist dagegen `d >> L`, lässt sich `Ep` annähern, indem man die ganze Platte als Punktladung mit `q = σ·A` betrachtet (wobei `σ` die Flächenladungsdichte ist); siehe Beispiel 2 von [Coulomb’s Law & E Field](#Coulomb’s Law & E Field).

* Berechnung von `[Ep_N/C;σ_C/m^2]` (Elektrisches Feld; Linienladungsdichte) am Ort `[d=5_mm]` über einer quadratischen Platte der Breite `[L=8_cm]` und der Fläche `A=L^2`, wobei `d << L` erfüllt ist, wenn `d < L/10`:
```rpl
L=8_cm A='L^2' d=5_mm Q=6E-6_C  A=64_cm^2  εr=1
@ Expecting [ σ=0.00000 00937 5 C/cm↑2 Ep=52 941 049.9972 N/C ]
if 'd < L/10' then
 'ROOT(ⒺE Field Infinite Plate;[σ;Ep];[1_C/cm^2;1_N/C])'
end
```

### Ohm’s Law & Power

* Berechnung von `[R_Ω;P_W]` (Widerstand; Leistung) aus 2 bekannten Variablen:
```rpl
V=24_V  I=16_A
@ Expecting [ R=1.5 Ω P=384 W ]
'ROOT(ⒺOhm’s Law & Power;[R;P];[1_Ω;1_W])'
```

### Volt Divider

* Berechnung von `[V1_V]` (Spannung) aus 3 bekannten Variablen:
```rpl
R1=40_Ω  R2=10_Ω  V=100_V
@ Expecting [ V1=80. V ]
'ROOT(ⒺVolt Divider;[V1];[1_V])'
```

### Current Divider

* Berechnung von `[I1_A]` (Strom) aus 3 bekannten Variablen:
```rpl
R1=10_Ω  R2=6_Ω  I=15_A
@ Expecting [ I1=5.625 A ]
'ROOT(ⒺCurrent Divider;[I1];[1_A])'
```

### Wire Resistance

* Berechnung von `[R_Ω]` (Widerstand) aus 3 bekannten Variablen:
```rpl
ρ=0.0035_Ω*cm  L=50_cm  A=1_cm^2
@ Expecting [ R=0.175 Ω ]
'ROOT(ⒺWire Resistance;[R];[1_Ω])'
```

### Resistivity & Conductivity

Der spezifische elektrische Widerstand `ρ` der meisten Werkstoffe ändert sich mit der Temperatur. Schwankt die Temperatur `T` nicht zu stark, kann um den Bezugspunkt (`ρ0`; `T0`) eine lineare Näherung verwendet werden.

* Berechnung von `[ρ_(Ω*m);σ_(S/m)]` (Spezifischer Widerstand; Leitfähigkeit) aus 4 bekannten Variablen:
```rpl
ρ0=1.68E-8_Ω*m  αT=4.04E-3_K^-1  T0=293,15_K  T=373,15_K
@ Expecting [ ρ=2.22297 6⁳⁻⁸ Ω·m σ=44 984 741.1758 S/m ]
'ROOT(ⒺResistivity & Conductivity;[ρ;σ];[1_(Ω*m);1_(S/m)])'
```

### Series & Parallel R

![Series & Parallel R](img/SeriesAndParallelR.bmp)

* Berechnung von `[Rs_Ω;Rp_Ω]` (Reihen- und Parallelwiderstand) aus 2 bekannten Variablen:
```rpl
R1=2_Ω  R2=3_Ω
@ Expecting [ Rs=5 Ω Rp=1.2 Ω ]
'ROOT(ⒺSeries & Parallel R;[Rs;Rp];[1_Ω;1_Ω])'
```

### Series & Parallel C

![Series & Parallel C](img/SeriesAndParallelC.bmp)

* Berechnung von `[Cs_μF;Cp_μF]` (Reihen- und Parallelkapazität) aus 2 bekannten Variablen:
```rpl
C1=2_μF  C2=3_μF
@ Expecting [ Cs=1.2 μF Cp=5 μF ]
'ROOT(ⒺSeries & Parallel C;[Cs;Cp];[1_μF;1_μF])'
```

### Series & Parallel L

![Series & Parallel L](img/SeriesAndParallelL.bmp)

* Berechnung von `[Ls_mH;Lp_mH]` (Reihen- und Parallelinduktivität) aus 2 bekannten Variablen:
```rpl
L1=17_mH  L2=16.5_mH
@ Expecting [ Ls=33.5 mH Lp=8.37313 43283 6 mH ]
'ROOT(ⒺSeries & Parallel L;[Ls;Lp];[1_mH;1_mH])'
```

### Capacitive Energy

* Berechnung von `[V_V;q_μC]` (Potential; Ladung) aus 2 bekannten Variablen:
```rpl
E=0.025_J  C=20_μF
@ Expecting [ V=50. V q=1 000. μC ]
'ROOT(ⒺCapacitive Energy;[V;q];[1_V;1_μC])'
```

### Volumic Density Electric Energy

* Berechnung von `[uE_(J/m^3)]` (Volumendichte der elektrischen Energie) aus 2 bekannten Variablen:
```rpl
E=5_V/m  εr=1
@ Expecting [ uE=1.10677 34773 5⁳⁻¹⁰ J/m↑3 ]
'ROOT(ⒺVolumic Density Electric Energy;[uE];[1_(J/m^3)])'
```

### Inductive Energy

* Berechnung von `[I_A]` (Strom) aus 2 bekannten Variablen:
```rpl
E=4_J L=15_mH
@ Expecting [ I=23.09401 07676 A ]
'ROOT(ⒺInductive Energy;[I];[1_A])'
```

### RLC Current Delay

![RLC Current Delay](img/RLCCurrentDelay.bmp)

* Berechnung von `[ω_r/s;φs_°;φp_°;XC_Ω;XL_Ω]` (Phasenwinkel der Reihen- und der Parallelschaltung; Blindwiderstände von Kondensator und Spule) aus 4 bekannten Variablen:
```rpl
f=107_Hz  C=80_μF  L=20_mH  R=5_Ω
@ Expecting [ ω=672.30082 7868 r/s φs=-45.82915 71488 ° φp=-5.87715 65317 1 ° XC=18.59286 71836 Ω XL=13.44601 65574 Ω ]
'ROOT(ⒺRLC Current Delay;[ω;φs;φp;XC;XL];[1_r/s;1_°;1_°;1_Ω;1_Ω])'
```

### DC Capacitor Current

Diese Gleichungen nähern den Gleichstrom an, der nötig ist, um die Spannung an einem Kondensator in einem bestimmten Zeitintervall aufzubauen.

* Berechnung von `[ΔV_V;Δt_s;tf_s]` (Spannungsdifferenz; Zeitdifferenz; Endzeit) aus 5 bekannten Variablen:
```rpl
C=15_μF  Vi=2.3_V  Vf=3.2_V  I=10_A  ti=0_μs
@ Expecting [ ΔV=0.9 V Δt=1.35 μs tf=1.35 μs ]
'ROOT(ⒺDC Capacitor Current;[ΔV;Δt;tf];[1_V;1_μs;1_μs])'
```

### Capacitor Charge

* Berechnung von `[q_C]` (Spannungsdifferenz; Zeitdifferenz; Endzeit) aus 2 bekannten Variablen:
```rpl
C=20_μF  V=100_V
@ Expecting [ q=0.002 C ]
'ROOT(ⒺCapacitor Charge;[q];[1_C])'
```

### DC Inductor Voltage

Diese Gleichungen nähern die Gleichspannung an, die durch eine Stromänderung in einem bestimmten Zeitintervall in einer Spule induziert wird.

* Berechnung von `[ΔIL_A;ILf_A;tf_μs]` (Stromdifferenz; Endstrom; Endzeit) aus 5 bekannten Variablen:
```rpl
L=100_mH  V=52_V  Δt=32_μs  ILi=23_A  ti=0_μs
@ Expecting [ ΔIL=-1.664⁳⁻² A ILf=22.98336 A tf=32 μs ]
'ROOT(ⒺDC Inductor Voltage;[ΔIL;ILf;tf];[1_A;1_A;1_μs])'
```

### RC Transient

![RC Transient](img/RCTransient.bmp)

* Berechnung von `[V_V]` (Spannung) aus 5 bekannten Variablen:
```rpl
Vi=0_V  C=50_μF  Vf=10_V  R=100_Ω  t=2_ms
@ Expecting [ V=3.29679 95396 4 V ]
'ROOT(ⒺRC Transient;[V];[1_V])'
```

### RL Transient

![RL Transient](img/RLTransient.bmp)

* Berechnung von `[I_A]` (Strom) aus 5 bekannten Variablen:
```rpl
Vi=0_V  Vf=5_V  R=50_Ω  L=50_mH  t=75_μs
@ Expecting [ I=7.22565 13671 4⁳⁻³ A ]
'ROOT(ⒺRL Transient;[I];[1_A])'
```

### Resonant Frequency

* Berechnung von `[ω₀;Qs;Qp;f0]` (Resonanz-Kreisfrequenz; Güte der Parallel- und der Reihenschaltung; Resonanzfrequenz) aus 3 bekannten Variablen:
```rpl
L=500_mH  C=8_μF  R=10_Ω
@ Expecting [ ω₀=500. r/s Qs=25. Qp=0.04 f0=79.57747 15459 Hz ]
'ROOT(ⒺResonant Frequency;[ω₀;Qs;Qp;f0];[1_r/s;1;1;1_Hz])'
```

### Plate Capacitor

![Plate Capacitor](img/PlateCapacitor.bmp)

* Berechnung von `[d_cm;ΔV_V;Ein_(N/C);σ_(μC/m^2)]` (Entfernung; Spannung; Inneres elektrisches Feld; Flächenladungsdichte) aus 4 bekannten Variablen:
```rpl
C=25_μF  εr=2.26  A=1_cm^2  Q=75_μC
@ Expecting [ d=80.04185 7882 pm σ=750 000. μC/m↑2 Ein=3.74803 89378 6⁳¹⁰ N/C ΔV=3. V ]
'ROOT(ⒺPlate Capacitor;[d;σ;Ein;ΔV];[1_pm;1_(μC/m^2);1_(N/C);1_V])'
```

### Cylindrical Capacitor

![Cylindrical Capacitor](img/CylindricalCapacitor.bmp)

* Berechnung von `[C_μF;ΔV_V]` (Kapazität; Spannung) aus 5 bekannten Variablen:
```rpl
εr=1  Q=75_μC  ro=1_cm  ri=.999_cm  L=10_cm
@ Expecting [ C=5 560.46819 203 pF ΔV=13 488.07284 02 V ]
'ROOT(ⒺCylindrical Capacitor;[C;ΔV];[1_pF;1_V])'
```

### Solenoid Inductance

![Solenoid Inductance](img/SolenoidInductance.bmp)

* Berechnung von `[L_mH]` (Induktivität) aus 4 bekannten Variablen:
```rpl
μr=2.5  n=40_1/cm  A=0.2_cm^2  h=3_cm
@ Expecting [ L=0.03015 92894 7 mH ]
'ROOT(ⒺSolenoid Inductance;[L];[1_mH])'
```

### Toroid Inductance

![Toroid Inductance](img/ToroidInductance.bmp)

* Berechnung von `[L_mH]` (Induktivität) aus 4 bekannten Variablen:
```rpl
μr=1  N=5000  h=2_cm  ri=2_cm  ro=4_cm
@ Expecting [ L=69.31471 80468 mH ]
'ROOT(ⒺToroid Inductance;[L];[1_mH])'
```

### Sinusoidal Voltage

* Berechnung von `[ω_r/s;V_V]` (Winkelgeschwindigkeit; Spannung) aus 4 bekannten Variablen:
```rpl
Vmax=110_V  t=30_μs  f=60_Hz  φ=15_°
@ Expecting [ ω=376.99111 8431 r/s V=29.66992 85671 V ]
'ROOT(ⒺSinusoidal Voltage;[ω;V];[1_r/s;1_V])'
```

### Sinusoidal Current

* Berechnung von `[I_A;f_Hz]` (Strom; Frequenz) aus 4 bekannten Variablen:
```rpl
t=3.2_s  Imax=10_A  ω=636_r/s  φ=30_°
@ Expecting [ f=101.22254 3806 Hz I=-0.28436 91656 8 A ]
'ROOT(ⒺSinusoidal Current;[f;I];[1_Hz;1_A])'
```

### Drift Speed & Current Density

* Berechnung von `[vd_m/s;J_(A/m^2);E_(V/m)]` (Driftgeschwindigkeit; Stromdichte; Elektrisches Feld) aus 5 bekannten Variablen:
```rpl
I=1_A  n=8.5e28_(m^-3)  r=0.1_cm  A='Ⓒπ*(r_cm)^2'  ρ='Ⓒqe*n' σ='CONVERT(→NUM(Ⓒqe*(n_(m^-3))*40_(cm^2/(V*s)));1_S/m)'
@ Expect [ vd=2.33733 41683 6⁳⁻⁵ m/s J=31.83098 86184 A/cm↑2 E=5.84333 54209⁳⁻³ V/m ]
'ROOT(ⒺDrift Speed & Current Density;[vd;J;E];[1_m/s;1_(A/cm^2);1_(V/m)])'
```

### Electron & Hole Mobilities

Nach dem mikroskopischen Ohmschen Gesetz ist die Stromdichte proportional zum elektrischen Feld. Löcher und Elektronen bewegen sich daher während der mittleren freien Zeit zwischen Stößen mit ihren mittleren Driftgeschwindigkeiten. Solange die elektrischen Felder nicht sehr hoch sind, sind die Beweglichkeiten von Löchern und Elektronen konstant.

* Berechnung von `[μe_(cm^2/(V*s));μe_(cm^2/(V*s));J_(A/m^2);Je_(A/m^2);Jh_(A/m^2);σ_(S/m)]` (Beweglichkeiten von Elektronen und Löchern; Stromdichten; Leitfähigkeit) aus 5 bekannten Variablen:
```rpl
τc=4.09365 36801 40e-15_s meeff=1.09312 60456 68e-31 kg mheff=4.55469 18569 5e-31 kg nh=6.0e18_(m^-3) ne=1.04e19_(m^-3) E=6.0e-9_V/m
@ Expecting [ μe=60. cm↑2/(V·s) μh=14.4 cm↑2/(V·s) Je=5.99854 93177⁳⁻¹¹ A/m↑2 Jh=8.30568 36706 6⁳⁻¹² A/m↑2 J=6.82911 76847 6⁳⁻¹¹ A/m↑2 σ=0.01138 18628 08 S/m ]
'ROOT(ⒺElectron & Hole Mobilities;[μe;μh;Je;Jh;J;σ];[1_(cm^2/(V*s));1_(cm^2/(V*s));1_(A/m^2);1_(A/m^2);1_(A/m^2);1_(S/m)])'
```

## Fluids

Die 30 Variablen im Abschnitt Fluids sind:

* `ε`: Rauheit (Dim.: Länge)
* `μ`: Dynamische Viskosität (Dim.: Kraft·Zeit/Volumen, in SI: N·s/m^3)
* `ρ`: Dichte (Dim.: Masse/Volumen, in SI: kg/m^3)
* `ΔP`: Druckänderung (Dim.: Kraft/Fläche, in SI: Pascal, Pa)
* `Δy`: Höhenänderung
* `ΣK`: Summe der Formstück-Verlustbeiwerte
* `A`: Querschnittsfläche
* `A1`: Anfangsquerschnittsfläche
* `A2`: Endquerschnittsfläche
* `D`: Durchmesser
* `D1`: Anfangsdurchmesser
* `D2`: Enddurchmesser
* `f`: Fanning-Reibungsbeiwert
* `h`: Tiefe relativ zur Bezugstiefe von P0
* `hL`: Verlusthöhe (Dim.: Fläche/Zeit^2, in SI: m^2/s^2)
* `L`: Länge
* `M`: Massenstrom (Dim.: Masse/Zeit, in SI: kg/s)
* `n`: Kinematische Viskosität (Dim.: Kraft·Zeit/Volumen, in SI: N·s/m^3)
* `P`: Druck bei `h` (Dim.: Kraft/Fläche, in SI: Pascal, Pa)
* `P0`: Bezugsdruck (Dim.: Kraft/Fläche, in SI: Pascal, Pa)
* `P1`: Anfangsdruck (Dim.: Kraft/Fläche, in SI: Pascal, Pa)
* `P2`: Enddruck (Dim.: Kraft/Fläche, in SI: Pascal, Pa)
* `Q`: Volumenstrom (Dim.: Volumen/Zeit, in SI: m^3/s)
* `Reynolds`: Reynolds-Zahl
* `v1`: Anfangsgeschwindigkeit
* `v2`: Endgeschwindigkeit
* `vavg`: Mittlere Geschwindigkeit
* `W`: Zugeführte Leistung (Dim.: Energie/Zeit, in SI: Watt, W)
* `y1`: Anfangshöhe
* `y2`: Endhöhe

### Pressure At Depth

Diese Gleichung beschreibt den hydrostatischen Druck eines inkompressiblen Fluids. Die Tiefe `h` ist vom Bezugsniveau aus nach unten positiv.

![Pressure At Depth](img/PressureAtDepth.bmp)

* Berechnung von `[P_kPa]` (Druck) aus 3 bekannten Variablen:
```rpl
h=100_m  ρ=1025.1817_kg/m^3  P0=1_atm
@ Expecting [ P=1 106.68481 183 kPa ]
'ROOT(ⒺPressure at Depth;[P];[1_kPa])'
```

### Bernoulli Equation

Diese Gleichungen beschreiben die stationäre Strömung eines inkompressiblen Fluids.

![Bernoulli Equation](img/BernoulliEquation.bmp)

* Berechnung von `[A1_in^2;ΔP_psi;Δy_ft;Q_ft^3/min;M_lb/min;v2_ft/s;A2_in^2;D2_in]` (Anfangsquerschnittsfläche; Druckänderung; Höhenänderung; Volumen- und Massenstrom; Endgeschwindigkeit; Endquerschnittsfläche; Enddurchmesser) aus 7 bekannten Variablen:
```rpl
P2=25_psi  P1=75_psi  y2=35_ft  y1=0_ft  D1=18_in  ρ=64_lb/ft^3  v1=100_ft/s
@ Expect [ A1=254.46900 4941 in↑2 ΔP=-50. psi Δy=35. ft Q=10 602.87520 59 ft↑3/min M=678 584.01317 5 lb/min v2=122.42131 1569 ft/s A2=207.86332 19 in↑2 D2=16.26836 81217 in ]
'ROOT(ⒺBernoulli Equation;[A1;ΔP;Δy;Q;M;v2;A2;D2];[1_in^2;1_psi;1_ft;1_ft^3/min;1_lb/min;1_ft/s;1_in^2;1_in])'
```

### Flow with Losses

Diese Gleichungen erweitern die Bernoulli-Gleichung um zugeführte (oder abgegebene) Leistung und Verlusthöhe.

![Flow with Losses](img/FlowwithLosses.bmp)

* Berechnung von `[A1_in^2;ΔP_psi;Δy_ft;Q_ft^3/min;M_lb/min;v2_ft/s;A2_in^2;D2_in]` (Anfangsquerschnittsfläche; Druckänderung; Höhenänderung; Volumen- und Massenstrom; Endgeschwindigkeit; Endquerschnittsfläche; Enddurchmesser) aus 9 bekannten Variablen:
```rpl
P2=30_psi  P1=65_psi  y2=100_ft  y1=0_ft  ρ=64_lb/ft^3  D1=24_in  hL=2.0_(ft/s)^2  W=25_hp  v1=100_ft/s
@ Expecting [ A1=452.38934 2117 in↑2 ΔP=-35 psi Δy=100 ft Q=18 849.55592 15 ft↑3/min M=1 206 371.57898 lb/min v2=93.12684 14502 ft/s A2=485.77760 7264 in↑2 D2=24.86988 66004 in ]
'ROOT(ⒺFlow with Losses;[A1;ΔP;Δy;Q;M;v2;A2;D2];[1_in^2;1_psi;1_ft;1_ft^3/min;1_lb/min;1_ft/s;1_in^2;1_in])'
```

### Flow In Full Pipes

Diese Gleichungen passen die Bernoulli-Gleichung an die Strömung in einem runden, voll durchströmten Rohr an, einschließlich zugeführter (oder abgegebener) Leistung und Reibungsverlusten (mit dem Fanning-Reibungsbeiwert `f`).

![Flow In Full Pipes](img/FlowInFullPipes.bmp)

* Berechnung von `[ΔP_Psi;Δy_ft;A_in^2;n_ft^2/s;Q_ft^3/min;M_lb/min;Reynolds;f;W_hp]` (Druck- und Höhenänderung; Querschnittsfläche; Kinematische Viskosität; Volumen- und Massenstrom; Reynolds-Zahl; Fanning-Reibungsbeiwert; Zugeführte Leistung) aus 11 bekannten Variablen:
```rpl
ρ=62.4_lb/ft^3  D=12_in  vavg=8_ft/s  P2=15_psi  P1=20_psi  y2=40_ft  y1=0_ft  μ=0.00002_lbf*s/ft^2  ΣK=2.25  ϵ=0.02_in  L=250_ft
@ Expect [ ΔP=-5. psi Δy=40. ft A=113.09733 5529 in↑2 n=1.03121 95050 1⁳⁻⁵ ft↑2/s Q=376.99111 8431 ft↑3/min M=23 524.24579 01 lb/min Reynolds=775 780.51628 2 f=4.32637 07915 4⁳⁻³ W=24.95162 12864 hp ]
'ROOT(ⒺFlow In Full Pipes;[ΔP;Δy;A;n;Q;M;Reynolds;f;W];[1_psi;1_ft;1_in^2;1_ft^2/s;1_ft^3/min;1_lb/min;1;1;1_hp])'
```
'Reynolds='(D_m)*(vavg_(m/s))*(ρ_(kg/m^3))/(μ_(kg/(m*s)))'  Reynolds=775 780.51628 23186 30725 06
## Forces and Energy

Die 37 Variablen im Abschnitt Force and Energy sind:

* `α`: Winkelbeschleunigung (Dim.: Winkel/Zeit^2, in SI: r/s^2)
* `ω`: Winkelgeschwindigkeit (Dim.: Winkel/Zeit, in SI: r/s))
* `ωi`: Anfangswinkelgeschwindigkeit (Dim.: Winkel/Zeit, in SI: r/s)
* `ωf`: Endwinkelgeschwindigkeit (Dim.: Winkel/Zeit, in SI: r/s)
* `ρ`: Dichte des Fluids (Dim.: Masse/Volumen, in SI: kg/m^3)
* `τ`: Drehmoment (Dim.: Kraft·Länge, in SI: N·m)
* `θ`: Winkelverschiebung (Dim.: Winkel, in SI: r)
* `A`: Projizierte Fläche relativ zur Strömung
* `ar`: Zentripetalbeschleunigung bei `r`
* `at`: Tangentialbeschleunigung bei `r`
* `Cd`: Widerstandsbeiwert
* `E`: Energie (Dim.: Kraft·Länge, in SI: Joule, J)
* `F`: Kraft bei `r` oder `x`, oder Federkraft ([Hooke’s Law](#Hooke’s Law)), oder Anziehungskraft ([Law of Gravitation](#Law of Gravitation)), oder Widerstandskraft ([Drag force](#Drag force))
* `I`: Trägheitsmoment (Dim.: Masse·Länge^2, in SI: kg·m^2)
* `k`: Federkonstante (Dim.: Kraft/Länge, in SI: N/m)
* `Ki`: Anfängliche kinetische Energie (Dim.: Kraft·Länge, in SI: Joule, J)
* `Kf`: Kinetische Endenergie (Dim.: Kraft·Länge, in SI: Joule, J)
* `m`: Masse
* `m1`: Erste Masse
* `m2`: Zweite Masse
* `N`: Drehzahl (Dim.: Umdrehung/Zeit, in SI: rpm)
* `Ni`: Anfangsdrehzahl (Dim.: Umdrehung/Zeit, in SI: rpm)
* `Nf`: Enddrehzahl (Dim.: Umdrehung/Zeit, in SI: rpm)
* `P`: Momentanleistung (Dim.: Energie/Zeit, in SI: Watt, W)
* `Pavg`: Mittlere Leistung (Dim.: Energie/Zeit, in SI: Watt, W)
* `r`: Radius von der Drehachse oder Abstand ([Law of Gravitation](#Law of Gravitation))
* `t`: Zeit
* `v`: Geschwindigkeit
* `vf`: Endgeschwindigkeit
* `v1f`: Erste Endgeschwindigkeit
* `v2f`: Zweite Endgeschwindigkeit
* `vi`: Anfangsgeschwindigkeit
* `v1i`: Anfangsgeschwindigkeit der Masse `m1`
* `W`: Arbeit (Dim.: Kraft·Länge, in SI: Joule, J)
* `x`: Verschiebung
* `UGi`: Anfängliche potentielle Energie der Gravitation (Dim.: Kraft·Länge, in SI: Joule, J)
* `UGf`: Potentielle Endenergie der Gravitation (Dim.: Kraft·Länge, in SI: Joule, J)

### Linear Mechanics

* Berechnung von `[F_lbf;Ki_ft*lbf;vf_ft/s;Kf_ft*lbf;W_ft*lbf;x_ft;Pavg_hp]` (Kraft bei `x`; Anfängliche kinetische Energie; Endgeschwindigkeit; Kinetische Endenergie; Arbeit; Mittlere Leistung) aus 4 bekannten Variablen:
```rpl
t=10_s  m=50_lb  a=12.5_ft/s^2  vi=0_ft/s
@ Expecting [ F=19.42559 38572 lbf Ki=0. ft·lbf vf=125. ft/s Kf=12 140.99616 08 ft·lbf W=12 140.99616 08 ft·lbf x=625. ft Pavg=2.20745 38474 1 hp ]
@ Note Ki is approximately 0
'ROOT(ⒺLinear Mechanics;[F;Ki;vf;Kf;W;x;Pavg];[1_lbf;1_ft*lbf;1_ft/s;1_ft*lbf;1_ft*lbf;1_ft;1_hp])'
```

### Angular Mechanics

* Berechnung von `[τ_ft*lbf;Ki_ft*lbf;W_ft*lbf;Kf_ft*lbf;at_ft/s^2;Ni_rpm;ωf_r/min;t_min;Nf_rpm;Pavg_hp]` (Drehmoment; Anfängliche kinetische Energie; Arbeit; Kinetische Endenergie; Tangentialbeschleunigung; Anfangsdrehzahl; Endwinkelgeschwindigkeit; Zeit; Enddrehzahl; Mittlere Leistung) aus 5 bekannten Variablen:
```rpl
I=1750_lb*in^2  θ=360_°  r=3.5_in  α=10.5_r/min^2  ωi=0_r/s
@ Expecting [ τ=1.10168 29849 6⁳⁻³ ft·lbf Ki=0. ft·lbf W=6.92207 83442 6⁳⁻³ ft·lbf Kf=6.92207 83442 6⁳⁻³ ft·lbf at=8.50694 44444 4⁳⁻⁴ ft/s↑2 Ni=0. rpm ωf=11.48681 38076 r/min t=1.09398 22673 9 min Nf=0.29096 43928 17 rpm Pavg=1.91739 80792 8⁳⁻⁷ hp ]
'ROOT(ⒺAngular Mechanics;[τ;Ki;W;Kf;at;Ni;ωf;t;Nf;Pavg];[1_ft*lbf;1_ft*lbf;1_ft*lbf;1_ft*lbf;1_ft/s^2;1_rpm;1_r/min;1_min;1_rpm;1_hp])'
```

### Centripetal Force

* Berechnung von `[ω_r/s;F_N;v_m/s;ar_m/s]` (Winkelgeschwindigkeit; Kraft; Geschwindigkeit; Zentripetalbeschleunigung bei `r`) aus 3 bekannten Variablen:
```rpl
m=1_kg  r=5_cm  N=2000_Hz
@ Expecting [ ω=12 566.37061 44 r/s F=7 895 683.52087 N v=628.31853 0718 m/s ar=7 895 683.52087 m/s↑2 ]
'ROOT(ⒺCentripetal Force;[ω;F;v;ar];[1_r/s;1_N;1_m/s;1_m/s^2])'
```

### Hooke’s Law

Die Kraft ist die von der Feder ausgeübte.

![Hooke’s Law](img/HookesLaw.bmp)

* Berechnung von `[F_lbf;W_ft*lbf]` (Kraft; Arbeit) aus 2 bekannten Variablen:
```rpl
k=1725_lbf/in  x=1.25_in
@ Expecting [ F=-2 156.25 lbf W=-112.30468 75 ft·lbf ]
'ROOT(ⒺHooke’s Law;[F;W];[1_lbf;1_ft*lbf])'
```

### 1D Elastic Collisions

![1D Elastic Collisions](img/1DElasticCollisions.bmp)

* Berechnung von `[v1f_m/s;v2f_m/s]` (Endgeschwindigkeiten der Massen `m1` und `m2`) aus 3 bekannten Variablen:
```rpl
m1=10_kg  m2=25_kg  v1i=100_m/s
@ Expecting [ v1f=-42.85714 28571 m/s v2f=57.14285 71429 m/s ]
'ROOT(Ⓔ1D Elastic Collisions;[v1f;v2f];[1_m/s;1_m/s])'
```

### Drag Force

* Berechnung von `[F_N]` (Widerstandskraft) aus 4 bekannten Variablen:
```rpl
Cd=0.05  ρ=1000_kg/m^3  A=7.5E6_cm^2  v=35_m/s
@ Expecting [ F=22 968 750. N ]
'ROOT(ⒺDrag Force;[F];[1_N])'
```

### Gravitation Law

* Berechnung von `[F_N;UGf_J;UGi_J;W_J]` (Gravitationskraft; Arbeit; Potentielle End- und Anfangsenergie) aus 5 bekannten Variablen:
```rpl
m1=2E15_kg  m2=2E18_kg  r=1000000_km  ri=1000000_km  rf=5000000_km
@ Expecting [ F=266 972. N UGf=-5.33944⁳¹³ J UGi=-2.66972⁳¹⁴ J W=2.13577 6⁳¹⁴ J ]
'ROOT(ⒺGravitation Law;[F;UGf;UGi;W];[1_N;1_J;1_J;1_J])'
```

### RelativityMassEnergy

### Relativity Mass Energy

* Berechnung von `[E_J]` (Relativistische Energie) aus 1 bekannter Variable:
```rpl
m=9.1E-31_kg
@ Expecting [ E=8.17867 21265 1⁳⁻¹⁴ J ]
'ROOT(ⒺRelativity Mass Energy;[E];[1_J])'
```

## Gases

Die 38 Variablen im Abschnitt Gases sind:

* `λ`: Mittlere freie Weglänge (Dim.: Länge)
* `ρ`: Strömungsdichte (Dim.: Masse/Volumen, in SI: kg/m^3)
* `ρr`: Reduzierter Zustandsfaktor
* `ρri`: Anfänglicher reduzierter Zustandsfaktor
* `ρrf`: Reduzierter Endzustandsfaktor
* `ρ0`: Ruhedichte (Dim.: Masse/Volumen, in SI: kg/m^3)
* `A`: Strömungsquerschnitt
* `At`: Engster Querschnitt
* `d`: Moleküldurchmesser
* `k`: Isentropenexponent
* `M`: Mach-Zahl
* `m`: Masse
* `MW`: Molmasse (Dim.: Masse/Mol, in SI: g/gmol)
* `n`: Stoffmenge oder Polytropenkonstante ([Polytropic Processes](#Polytropic Processes))
* `P`: Druck oder Strömungsdruck ([Isentropic Flow](#Isentropic Flow)) (Dim.: Kraft/Fläche, in SI: Pascal, Pa)
* `P0`: Ruhedruck (Dim.: Kraft/Fläche, in SI: Pascal, Pa)
* `Pc`: Pseudokritischer Druck (Dim.: Kraft/Fläche, in SI: Pascal, Pa)
* `Pin`: Anfangsdruck (Dim.: Kraft/Fläche, in SI: Pascal, Pa)
* `Pf`: Enddruck (Dim.: Kraft/Fläche, in SI: Pascal, Pa)
* `Pr`: Reduzierter Druck
* `Pri`: Anfänglicher reduzierter Druck
* `Prf`: Reduzierter Enddruck
* `T`: Temperatur oder Strömungstemperatur ([Isentropic Flow](#Isentropic Flow))
* `T0`: Ruhetemperatur
* `Tc`: Pseudokritische Temperatur
* `Tr`: Reduzierte Temperatur
* `Tri`: Anfängliche reduzierte Temperatur
* `trf`: Reduzierte Endtemperatur
* `Ti`: Anfangstemperatur
* `Tf`: Endtemperatur
* `V`: Volumen
* `Vi`: Anfangsvolumen
* `Vf`: Endvolumen
* `vrms`: Effektivwert der Geschwindigkeit (rms)
* `W`: Arbeit (Dim.: Kraft·Länge, in SI: Joule, J)
* `Z`: Realgasfaktor (Kompressibilitätsfaktor)
* `Zi`: Anfänglicher Realgasfaktor
* `Zf`: Realgasfaktor am Ende

### IdealGas

### Ideal Gas

* Berechnung von `[n_mol;m_kg]` (Stoffmenge; Masse) aus 4 bekannten Variablen:
```rpl
T=16.85_°C  P=1_atm  V=25_l  MW=36_g/mol
@ Expecting [ n=1.05056 86529 9 mol m=3.78204 71507 7⁳⁻² kg ]
'ROOT(ⒺIdeal Gas;[n;m];[1_mol;1_kg])'
```

### Ideal Gas Law Change

* Berechnung von `[Vf_l]` (Endvolumen) aus 5 bekannten Variablen:
```rpl
Pin=1.5_kPa  Pf=1.5_kPa  Vi=2_l  Ti=100_°C  Tf=373.15_K
@ Expecting [ Vf=2. l ]
'ROOT(ⒺIdeal Gas Law Change;[Vf];[1_l])'
```

### Isothermal Expansion

Diese Gleichungen gelten für ein ideales Gas.

* Berechnung von `[m_kg;W_J]` (Masse; Arbeit) aus 5 bekannten Variablen:
```rpl
Vi=2_l  Vf=125_l  T=300_°C  n=0.25_mol  MW=64_g/mol
@ Expecting [ m=0.016 kg W=4 926.46608 432 J ]
'ROOT(ⒺIsothermal Expansion;[m;W];[1_kg;1_J])'
```

### Polytropic Processes

Diese Gleichungen beschreiben eine reversible Druck-Volumen-Änderung eines idealen Gases, bei der `P·Vn` konstant ist. Sonderfälle sind isotherme Prozesse (`n = 1`), isentrope Prozesse (`n = k`, der Isentropenexponent) und isobare Prozesse (`n = 0`).

* Berechnung von `[n_1;Tf_°F]` (Polytropenexponent; Endtemperatur) aus 5 bekannten Variablen:
```rpl
Pin=15_psi  Pf=35_psi  Vi=1_ft^3  Vf=0.50_ft^3  Ti=75_°F
@ Expecting [ n=1.22239 24213 4 Tf=346.54537 037 K ]
'ROOT(ⒺPolytropic Processes;[n;Tf];[1;1_K])'
```

### Isentropic Flow

![Isentropic Flow](img/IsentropicFlow.bmp)

Die Rechnung unterscheidet sich für Geschwindigkeiten unterhalb und oberhalb von Mach 1. Die Mach-Zahl bezieht sich auf die Schallgeschwindigkeit im kompressiblen Fluid.

* Berechnung von `[P_kPa;ρ_kg/m^3;At_cm^2]` (Strömungsdruck; Strömungsdichte; Engster Querschnitt) aus 7 bekannten Variablen:
```rpl
k=2  M=0.9  T0=26.85_°C  T=373.15_K  ρ0=100_kg/m^3  P0=100_kPa  A=1_cm^2
@ Expecting [ P=154.71213 6111 kPa ρ=124.38333 3333 kg/m↑3 At=0.99280 71853 34 cm↑2 ]
'ROOT(ⒺIsentropic Flow;[P;ρ;At];[1_kPa;1_kg/m^3;1_cm^2])'
```

### Real Gas Law

Diese Gleichungen passen das ideale Gasgesetz an, um das Verhalten realer Gase nachzubilden.

* Berechnung von `[Z_1;n_mol;m_kg]` (Realgasfaktor (Kompressibilitätsfaktor); Stoffmenge; Masse) aus 7 bekannten Variablen:
```rpl
Pc=48_atm  Tc=298_K  P=5_kPa  V=10_l  MW=64_g/mol  T=348.15_K
@ Expecting [ Z=0.99977 57972 69 n=1.72769 39032 1⁳⁻² mol m=1.10572 40980 5⁳⁻³ kg ]
'ROOT(ⒺReal Gas Law;[Z;n;m];[1;1_mol;1_kg])'
```

### Real Gas State Change

Diese Gleichung passt die Zustandsgleichung des idealen Gases an, um das Verhalten realer Gase nachzubilden.

* Berechnung von `[Zi_1;Zf_1;Vf_l]` (Anfänglicher und endgültiger Realgasfaktor; Endvolumen) aus 7 bekannten Variablen:
```rpl
Pc=48_atm  Pin=100_kPa  Pf=50_kPa  Ti=348.15_K  Tc=298_K  Vi=10_l  Tf=523.15_K
@ Expecting [ Zi=0.99550 62096 36 Zf=0.99938 68303 14 Vf=30.17028 92973 l ]
'ROOT(ⒺReal Gas State Change;[Zi;Zf;Vf];[1;1;1_l])'
```

### Kinetic Theory

Diese Gleichungen beschreiben Eigenschaften eines idealen Gases.

* Berechnung von `[vrms_m/s;n_mol;m_kg;λ_nm]` (Effektivwert der Geschwindigkeit; Stoffmenge; Mittlere freie Weglänge) aus 7 bekannten Variablen:
```rpl
P=100_kPa  V=2_l  T=300_K  MW=18_g/mol  d=2.5_nm
@ Expecting [ vrms=644.76595 0487 m/s n=8.01815 70028 5⁳⁻² mol m=1.44326 82605 1⁳⁻³ kg λ=1.49162 49859 nm ]
'ROOT(ⒺKinetic Theory;[vrms;n;m;λ];[1_m/s;1_mol;1_kg;1_nm])'
```


## Heat transfer

Die 31 Variablen im Abschnitt Heat Transfer sind:

* `α`: Ausdehnungskoeffizient (Dim.: 1/Temperatur, in SI: K^-1)
* `δ`: Längenänderung (Dim.: Länge)
* `λ1`: Untere Wellenlängengrenze (Dim.: Länge)
* `λ2`: Obere Wellenlängengrenze (Dim.: Länge)
* `λmax`: Wellenlänge maximaler Ausstrahlung (Dim.: Länge)
* `ΔT`: Temperaturdifferenz
* `A`: Fläche
* `c`: Spezifische Wärmekapazität (Dim.: Energie/(Masse·Temperatur), in SI: J/(kg·K))
* `eb12`: Ausstrahlung im Bereich λ1 bis λ2 (Dim.: Leistung/Fläche, in SI: W/m^2)
* `eb`: Gesamte Ausstrahlung (Dim.: Leistung/Fläche, in SI: W/m^2)
* `f`: Anteil der Ausstrahlung im Bereich λ1 bis λ2
* `h`: Wärmeübergangskoeffizient (Konvektion) (Dim.: Leistung/(Fläche·Temperatur) in SI: W/(m^2·K))
* `h1`: Wärmeübergangskoeffizient (Konvektion) (Dim.: Leistung/(Fläche·Temperatur) in SI: W/(m^2·K))
* `h3`: Wärmeübergangskoeffizient (Konvektion) (Dim.: Leistung/(Fläche·Temperatur) in SI: W/(m^2·K))
* `k`: Wärmeleitfähigkeit (Dim.: Leistung/(Länge·Temperatur) in SI: W/(m·K))
* `k1`: Wärmeleitfähigkeit (Dim.: Leistung/(Länge·Temperatur) in SI: W/(m·K))
* `k2`: Wärmeleitfähigkeit (Dim.: Leistung/(Länge·Temperatur) in SI: W/(m·K))
* `k3`: Wärmeleitfähigkeit (Dim.: Leistung/(Länge·Temperatur) in SI: W/(m·K))
* `L`: Länge
* `L1`: Länge
* `L2`: Länge
* `L3`: Länge
* `m`: Masse
* `Q`: Wärmekapazität (Dim.: Kraft·Länge, in SI: Joule, J)
* `qr`: Wärmestrom (Dim.: Leistung=Energie/Zeit, in SI: Watt, W)
* `T`: Temperatur
* `Tc`: Temperatur der kalten Oberfläche ([Conduction^](#Conduction)) oder Temperatur des kalten Fluids ([Convection](#Convection))
* `Th`: Temperatur der heißen Oberfläche oder Temperatur des heißen Fluids ([Conduction + Convection](#Conduction + Convection))
* `Ti`: Anfangstemperatur
* `Tf`: Endtemperatur
* `U`: Wärmedurchgangskoeffizient (Dim.: Leistung/(Fläche·Temperatur) in SI: W/(m^2·K))

### Heat Capacity

* Berechnung von `[Tf_°C;c_kJ/(kg*K)]` (Endtemperatur; Spezifische Wärmekapazität) aus 4 bekannten Variablen:
```rpl
ΔT=15_°C  Ti=0_°C  m=10_kg  Q=25_kJ
@ Expecting [ Tf=15 °C c=0.16666 66666 67 kJ/(kg·K) ]
'ROOT(ⒺHeat Capacity;[Tf;c];[1_°C;1_kJ/(kg*K)])'
```

### Thermal Expansion

![Thermal Expansion](img/ThermalExpansion.bmp)

* Berechnung von `[α_K^-1;Ti_°C]` (Ausdehnungskoeffizient; Anfangstemperatur) aus 4 bekannten Variablen:
```rpl
ΔT=15_°C  L=10_m  Tf=25_°C  δ=1_cm
@ Expecting [ α=6.66666 66666 7⁳⁻⁵ K⁻¹ Ti=10 °C ]
'ROOT(ⒺThermal Expansion;[α;Ti];[1_K^-1;1_°C])'
```

### Conduction

![Conduction](img/Conduction.bmp)

* Berechnung von `[qr_W;ΔT_°C]` (Wärmestrom; Temperaturdifferenz) aus 5 bekannten Variablen:
```rpl
Tc=25_°C  Th=75_°C  A=12.5_m^2  L=1.5_cm  k=0.12_W/(m*K)
@ Expecting [ qr=5 000. W ΔT=50 °C ]
'ROOT(ⒺConduction;[qr;ΔT];[1_W;1_°C])'
```

### Convection

![Convection](img/Convection.bmp)

* Berechnung von `[Th_°C;ΔT_°C]` (Temperatur der heißen Oberfläche; Temperaturdifferenz) aus 4 bekannten Variablen:
```rpl
Tc=26.85_°C  A=200_m^2  h=0.005_W/(m^2*K)  qr=10_W
@ Expecting [ Th=36.85 °C ΔT=10. °C ]
'ROOT(ⒺConvection;[Th;ΔT];[1_°C;1_°C])'
```

### Conduction & Convection

Bei weniger als drei Schichten den überzähligen Schichten die Dicke null und eine beliebige von null verschiedene Leitfähigkeit geben. Die beiden Temperaturen sind Fluidtemperaturen – ist stattdessen eine Oberflächentemperatur bekannt, den entsprechenden Wärmeübergangskoeffizienten auf 10^999999 setzen.

![Conduction + Convection](img/Conduction+Convection.bmp)

* Berechnung von `[Tc_°C;qr_W;U_W/(m^2*K)]` (Temperatur der kalten Oberfläche; Wärmestrom; Wärmedurchgangskoeffizient) aus 11 bekannten Variablen:
```rpl
ΔT=35_°C  Th=55_°C  A=10_m^2  h1=0.05_W/(m^2*K)  h3=0.05_W/(m^2*K)  L1=3_cm  L2=5_cm  L3=3_cm  k1=0.1_W/(m*K)  k2=.5_W/(m*K)  k3=0.1_W/(m*K)
@ Expecting [ qr=8.59950 85995 1 W Tc=20 °C U=0.02457 00245 7 W/(m↑2·K) ]
'ROOT(ⒺConduction & Convection;[qr;Tc;U];[1_W;1_°C;1_W/(m^2*K)])'
```

### Black Body Radiation

F0λ(λ_m, T_K) ist die Ausstrahlungsfunktion des schwarzen Körpers, die den Anteil der gesamten Ausstrahlung eines schwarzen Körpers bei der Temperatur `T_K` zwischen den Wellenlängen 0 und `λ_m` liefert. Sie ist das Integral der Planckschen Verteilung.

![Black Body Radiation](img/BlackBodyRadiation.bmp)

* Berechnung von `[λmax_nm;eb_W/m^2;f_1;eb12_W/m^2;q_W]` (Wellenlänge maximaler Ausstrahlung; Gesamte Ausstrahlung; Anteil der Ausstrahlung zwischen λ1 und λ2; Ausstrahlung zwischen λ1 und λ2; Wärmestrom) aus 4 bekannten Variablen:
```rpl
T=1273,15_K  Tmax=1273,15_K  λ1=1000_nm  λ2=600_nm  A=1_cm^2
@ Expecting [ λmax=2 276.06484 325 nm eb=148 980.70811 W/m↑2 f=3.60911 40468 1⁳⁻³ eb12=537.68836 6343 W/m↑2 q=14.89807 0811 W ]
'ROOT(ⒺBlack Body Radiation;[λmax;eb;f;eb12;q];[1_nm;1_W/m^2;1;1_W/m^2;1_W])'
```


## Magnetism

Die 28 Variablen im Abschnitt Magnetism sind:

* `α1`: Innerer linker Sichtwinkel bezogen auf die oberen Enden der Spule
* `α2`: Innerer rechter Sichtwinkel bezogen auf die oberen Enden der Spule
* `θ₁`: Linker Sichtwinkel bezogen auf die oberen Enden der Spule
* `θ₂`: Rechter Sichtwinkel bezogen auf die Enden des Drahts
* `θ`: Winkel zwischen der Magnetfeldlinie und der Geschwindigkeit der bewegten Ladung
* `μr`: Relative Permeabilität
* `B`: Magnetfeld (Dim.: Masse/(Zeit^2·Strom), in SI: Tesla, T)
* `d`: Abstand
* `Dpitch`: Ganghöhe der Schraubenbewegung (Dim.: Länge)
* `Fba`: Kraft
* `fc`: Zyklotronfrequenz (Dim.: Zeit^-1, in SI: Hertz, Hz)
* `I`: Strom (Dim.: Ladung/Zeit, in SI: Ampere, A)
* `Ia`: Strom (Dim.: Ladung/Zeit, in SI: Ampere, A)
* `Ib`: Strom (Dim.: Ladung/Zeit, in SI: Ampere, A)
* `L`: Länge
* `m`: Masse
* `N`: Gesamtwindungszahl
* `nl`: Windungszahl je Längeneinheit (Dim.: Länge^-1)
* `q`: Ladung der bewegten Ladung (Dim.: Ladung, in SI: Coulomb, C)
* `r`: Abstand von der Drahtmitte
* `Rc`: Radius des kreisförmigen Teils der Bewegung
* `ri`: Innenradius des Toroids
* `ro`: Außenradius des Toroids
* `rw`: Drahtradius
* `uB`: Volumendichte der magnetischen Energie (Dim.: Energie/Volumen, in SI: J/m^3)
* `v`: Geschwindigkeit der bewegten Ladung
* `T`: Periode (Dim.: Zeit)
* `VH`: Hall-Spannung (Dim.: Energie/Ladung, in SI: Volt, V)

#### Straight Wire Infinite

Der Ausdruck des Magnetfelds unterscheidet sich je nachdem, ob der Punkt bei `r` innerhalb oder außerhalb des Drahts mit dem Radius `rw` liegt, und die Rechnungen werden entsprechend durchgeführt. Der Ausdruck für das Magnetfeld im Abstand `r` gilt näherungsweise, wenn `r << L`, und ist daher auch auf einen Draht endlicher Länge `L` anwendbar, sofern `r < L/10` (siehe das folgende Beispiel 2 im Vergleich zu Beispiel 2 von „Straight Wire Finite“). Fließt ein elektrischer Strom durch einen geraden Draht, bestimmt man die Richtung des Felds `B` mit folgender Rechte-Hand-Regel: Zeigt der Daumen in die technische Stromrichtung (von Plus nach Minus), zeigen die gekrümmten Finger in die Richtung des Magnetfelds (siehe Abb.).


![Straight Wire Infinite](img/StraightWire.bmp)

* **Beispiel 1.** Innerhalb des Drahts: Berechnung von `[B_T]` (Magnetfeld) aus 4 bekannten Variablen:
```rpl
μr=1  rw=0.25_cm  r=0.2_cm  I=25_A
@ Expecting [ B=1.59999 99997 9⁳⁻³ T ]
'ROOT(ⒺStraight Wire Infinite;[B];[1_T])'
```

* **Beispiel 2.** Außerhalb des Drahts: Berechnung von `[B_T]` (Magnetfeld) aus 4 bekannten Variablen:
```rpl
μr=1  rw=0.25_cm  r=5_cm  I=25_A
@ Expecting [ B=9.99999 99986 8⁳⁻⁵ T ]
'ROOT(ⒺStraight Wire Infinite;[B];[1_T])'
@ Save B for later
```

Der folgende Code speichert den Referenzwert zum Vergleich mit Beispiel 2 in [B Field Finite Wire](#B Field Finite Wire):
```rpl
@ Save the reference value for comparison below
B0=B
```

#### Straight Wire Finite

Der Ausdruck für das Magnetfeld im Abstand `r` hängt von den Sichtwinkeln `θ₁` und `θ₂` bezogen auf die Enden des Drahts endlicher Länge `L` ab. Der Ausdruck des Magnetfelds unterscheidet sich je nachdem, ob der Punkt bei `r` innerhalb oder außerhalb des Drahts mit dem Radius `rw` liegt, und die Rechnungen werden entsprechend durchgeführt.

![B Field From Finite Wire](img/B_Field_From_Finite_Wire.bmp)

* **Beispiel 1.** Berechnung von `[B_T]` (Magnetfeld) aus 6 bekannten Variablen:
```rpl
μr=1_1  rw=0.25_cm  r=5_cm  I=25_A  θ₁=30_°  θ₂=150_°
@ Expecting [ B=8.66025 40367⁳⁻⁵ T ]
'ROOT(ⒺStraight Wire Finite;[B];[1_T])'
@ Save for test below
```

* **Beispiel 2.** Wenn 'r << L', also 'r < L/10', lässt sich prüfen, dass der Wert von B für einen unendlichen Draht den exakten Wert für einen endlichen Draht der Länge 'L' annähert.
```rpl
L=3_m  μr=1  rw=0.25_cm  r=5_cm  I=25_A  θ₁='atan(r/L/2)'  θ₂='180_°-θ₁'
if 'r < L/10' then
@ Expecting [ B=9.99965 27945 4⁳⁻⁵ T ]
'ROOT(ⒺStraight Wire Finite;[B];[1_T])'
end
@ Save for test below
```
Relative Differenz unter der Bedingung `5_cm << 3_m` mit Beispiel 2 aus [Straight Wire Infinite](#Straight Wire Infinite) prüfen
```rpl
B0 B %Ch
@ Expecting -3.47204 13877 8⁳⁻³
@ % of relative difference
```

#### Force Between Wires

Die Kraft zwischen Drähten ist bei Anziehung (bei Strömen gleichen Vorzeichens) positiv und andernfalls negativ, was einer Abstoßung entspricht.

![Force Between Wires](img/ForceBetweenWires.bmp)

* Berechnung von `[Fba_N]` (Magnetische Kraft) aus 4 bekannten Variablen:
```rpl
Ia=10_A  Ib=20_A  μr=1  L=50_cm  d=1_cm
@ Expecting [ Fba=1.99999 99997 4⁳⁻³ N ]
'ROOT(ⒺForce Between Wires;[Fba];[1_N])'
```

#### B Field In Infinite Solenoid

Der Ausdruck für das Magnetfeld in der Mitte gilt näherungsweise, wenn der Radius der Spule < `L` ist, und ist daher auch im Inneren einer Spule endlicher Länge `L` anwendbar. Auch hier gilt die Rechte-Hand-Regel: Umschließen die Finger die Spule im Sinne des Stroms, zeigt der Daumen in die Richtung des Magnetfelds (siehe Abb.).

![B Field In Infinite Solenoid](img/MagneticFieldInSolenoid.bmp)

* Berechnung von `[B_T]` (Magnetfeld) aus 3 bekannten Variablen:
```rpl
μr=10  nl=5000_m^-1  I=1.25_A
@ Expecting [ B=0.07853 98163 29 T ]
'ROOT(ⒺB Field In Infinite Solenoid;[B];[1_T])'
@ Save B for later use
```
Der folgende Code speichert den Referenzwert zum Vergleich mit Beispiel 2 in [B Field Finite Solenoid](#B Field Finite Solenoid):
```rpl
@ Save the reference value for comparison below
B0=B
@ Save B0 for later use
```

#### B Field In Finite Solenoid

Der Ausdruck für das Magnetfeld in der Mitte hängt von den inneren Sichtwinkeln `α1` und `α2` bezogen auf die oberen Enden der Spule endlicher Länge `L` ab.

![B Field In Finite Solenoid](img/B_Field_In_Finite_Solenoid.bmp)

* **Beispiel 1.** Innerhalb des Drahts: Berechnung von `[B_T]` (Magnetfeld) aus 5 bekannten Variablen:
```rpl
μr=10  nl=5_mm^-1  I=1.25_A  α1=150_°  α2=30_°
@ Expecting [ B=0.06801 74761 5 T ]
'ROOT(ⒺB Field In Finite Solenoid;[B];[1_T])'
@ Save variables for later use
```

* **Beispiel 2.** Wenn `r << L`, also `r < L/10`, lässt sich prüfen, dass der Wert von `B` für eine unendliche Spule den exakten Wert für eine endliche Spule der Länge `L` annähert.
```rpl
L=3_m  μr=10  r=10_cm  nl=5000_m^-1  I=1.25_A  α2='atan(r/L/2)'  α1='180_°-α2'
if 'r < L/10' then
@ Expecting [ B=0.07852 89102 94 T ]
'ROOT(ⒺB Field In Finite Solenoid;[B];[1_T])'
end
@ Save variables for later use
```
Relative Differenz unter der Bedingung 10_cm << 3_m mit dem Beispiel aus [B Field In Infinite Solenoid](#B Field In Infinite Solenoid) prüfen
```rpl
B0 B %Ch
@ Expecting -0.01388 59960 4
@ % of relative difference
```

#### B Field In Toroid

Das Magnetfeld `B` wird in der Mitte des Toroids berechnet. Auch hier gilt die Rechte-Hand-Regel: Umschließen die Finger den äußeren Kreis des Toroids im Sinne des Stroms, zeigt der Daumen in die Richtung des zentralen Magnetfelds (siehe Abb.).

![B Field In Toroid](img/MagneticFieldInToroid.bmp)

* Berechnung von `[B_T]` (Magnetfeld) aus 5 bekannten Variablen:
```rpl
μr=10  N=50  ri=5_cm  ro=7_cm  I=10_A
@ Expecting [ B=1.66666 66664 5⁳⁻² T ]
'ROOT(ⒺB Field In Toroid;[B];[1_T])'
```

#### Hall Effect

Wird ein stromdurchflossener Leiter (Strom nach rechts) plötzlich in ein senkrechtes Magnetfeld (nach unten gerichtet) gebracht, werden die freien Elektronen (nach oben) abgelenkt, was die Verteilung der elektrischen Ladungen aus dem Gleichgewicht bringt. Diese Ladungsverschiebung von oben nach unten erzeugt eine elektrische Kraft, die ihrerseits die magnetische Kraft ausgleicht. Und genau das Auftreten dieses neuen elektrischen Felds zeigt sich in der Hall-Spannung `VH`, die zwischen Ober- und Unterseite des Leiters gemessen wird (kleines Multimeter rechts).

![Hall Effect](img/HallEffectVH.bmp)

* Berechnung von `[VH_V]` (Hall-Spannung) aus 5 bekannten Variablen:
```rpl
n=5e28_(1/m^3)  B=0.641_T  q=1.60217 6634e-19_C  L=2_mm  I=10_A
@ Expecting [ VH=4.00080 73167 3⁳⁻⁷ V ]
'ROOT(ⒺHall Effect;[VH];[1_V])'
```

#### Cyclotron Motion

Im senkrechten Magnetfeld beschreibt die bewegte Ladung eine Kreisbahn und umläuft sie mit der Zyklotronfrequenz und der Umlaufperiode `T`.

![Cyclotron Motion](img/CyclotronBW.bmp)

* Berechnung von `[Rc_m;fc_Hz;T_s]` (Radius der Kreisbahn; Zyklotronfrequenz; Periode) aus 4 bekannten Variablen:
```rpl
m=1.67262 19259 5e-27_kg  B=0.8_T  q=1.60217 6634e-19_C  v=4.6e7_m/s
@ Expecting [ Rc=0.60028 18834 15 m fc=12 196 149.1501 Hz T=8.19930 93696 5⁳⁻⁸ s ]
'ROOT(ⒺCyclotron Motion;[Rc;fc;T];[1_m;1_Hz;1_s])'
```

#### Helicoidal Motion

Entlang der Magnetfeldlinien (unter dem Winkel `θ` zum Geschwindigkeitsvektor) beschreibt die bewegte Ladung eine Schraubenbahn mit der Ganghöhe `Dpitch`, dem Radius `Rc` und der Periode `T`.

![Helicoidal Motion](img/HelicoidalMotionBW.bmp)

* Berechnung von `[Rc_m;T_s;Dpitch_m]` (Radius der Kreisbahn; Periode, Ganghöhe der Schraubenbewegung) aus 4 bekannten Variablen:
```rpl
m=1.67262 19259 5e-27_kg  B=0.8_T  q=1.60217 6634e-19_C  v=4.6e7_m/s  θ=30_°
@ Expecting [ Rc=0.30014 09417 08 m T=8.19930 93696 5⁳⁻⁸ s Dpitch=3.26637 26955 m ]
'ROOT(ⒺHelicoidal Motion;[Rc;T;Dpitch];[1_m;1_s;1_m])'
```

#### Volumic Density Magnetic Energy

* Berechnung von `[uB_(J/m^3)]` (Volumendichte der magnetischen Energie) aus 2 bekannten Variablen:
```rpl
μr=3.0  B=0.8_T
@ Expecting [ uB=84 882.63632 69 J/m↑3 ]
'ROOT(ⒺVolumic Density Magnetic Energy;[uB];[1_(J/m^3)])'
```


## Motion

Die 38 Variablen im Abschnitt Motion sind:

* `α`: Winkelbeschleunigung (Dim.: Winkel/Zeit^2, in SI: r/s^2)
* `ω`: Winkelgeschwindigkeit ([Circular Motion](#Circular Motion)) oder Winkelgeschwindigkeit bei `t` ([Angular Motion](#Angular Motion)) (Dim.: Winkel/Zeit, in SI: r/s)
* `ω₀`: Anfangswinkelgeschwindigkeit (Dim.: Winkel/Zeit, in SI: r/s)
* `ρ`: Dichte des Fluids (Dim.: Masse/Volumen, in SI: kg/m^3)
* `θ`: Winkellage bei `t` (Dim.: Winkel)
* `θ0`: Anfangswinkellage ([Angular Motion](#Angular Motion)) oder anfänglicher Höhenwinkel ([Projectile Motion](#Projectile Motion))
* `φ`: Geografische Breite (Dim.: Winkel)
* `a`: Beschleunigung
* `Ah`: Projizierte waagerechte Fläche
* `ar`: Zentripetalbeschleunigung bei `r`
* `Cd`: Widerstandsbeiwert
* `fr`: Anteil der Endgeschwindigkeit `vt`
* `gloc`: Örtliche Fallbeschleunigung eines Planeten oder Sterns (Dim.: Länge/Zeit^2)
* `gearth`: Örtliche Fallbeschleunigung auf der Erde (Dim.: Länge/Zeit^2)
* `h`: Höhe (Dim.: Länge)
* `hmax`: Maximale Höhe der Wurfbewegung
* `m`: Masse
* `Mp`: Masse des Planeten oder Sterns
* `N`: Drehzahl (Dim.: Zeit^-1, in SI: Hertz, Hz)
* `R`: Wurfweite ([Projectile Motion](#Projectile Motion)) oder Radius des Planeten oder Sterns ([Object in Free Fall](#Object in Free Fall)) & ([Escape and Orbital Velocities](#Escape and Orbital Velocities))
* `r`: Radius
* `rc`: Radius der Kreisbewegung
* `t`: Zeit
* `tf`: Flugzeit eines Projektils
* `tfr`: Zeit bis zum Erreichen des Anteils `fr` der Endgeschwindigkeit
* `v`: Geschwindigkeit bei `t` ([linear Motion](#linear Motion)) oder Bahngeschwindigkeit bei `r` ([Circular Motion](#Circular Motion)) oder Fallgeschwindigkeit zum Zeitpunkt `t` ([Terminal Velocity](#Terminal Velocity)) & ([Buoyancy & Terminal Velocity](#Buoyancy & Terminal Velocity))
* `v0`: Anfangsgeschwindigkeit
* `ve`: Fluchtgeschwindigkeit in einem Gravitationsfeld
* `vcx`: Waagerechte Komponente (x) der Geschwindigkeit bei `t`
* `vcy`: Senkrechte Komponente (y) der Geschwindigkeit bei `t`
* `vo`: Bahngeschwindigkeit in einem Gravitationsfeld
* `Vol`: Volumen des bewegten Körpers
* `vt`: Im senkrechten Fall erreichte Endgeschwindigkeit
* `x`: Waagerechte Position bei `t`
* `x0`: Waagerechte Anfangsposition
* `xfr`: Weg während `tfr`
* `y`: Senkrechte Position bei `t`
* `y0`: Senkrechte Anfangsposition

#### Linear Motion

* Berechnung von `[a_m/s^2;v_m/s]` (Beschleunigung; Geschwindigkeit zum Zeitpunkt `t`) aus 4 bekannten Variablen:
```rpl
x0=0_m  x=100_m  t=10_s  v0=1_m/s
@ Expecting [ a=1.8 m/s↑2 v=19. m/s ]
'ROOT(ⒺLinear Motion;[a;v];[1_m/s^2;1_m/s])'
```

#### Object In Free Fall

Definitionsgemäß erfährt ein Körper im freien Fall nur die örtliche Fallbeschleunigung `gloc`. Diese hängt von der Masse des Sterns oder Planeten und vom Mittelpunktsabstand `r` ab (wobei wir annehmen, dass die Position außerhalb des Radius der Masse liegt). Für die Erde lässt sich ein Näherungswert `gearth` der Fallbeschleunigung als Funktion der geografischen Breite `φ` und für eine im Vergleich zum Erdradius geringe Höhe `h` berechnen (typischerweise einige tausend Meter, gültig in der Verkehrsluftfahrt).

* Berechnung von `[t_s;v_ft/s;r_m;gearth_m/s^2]` (Zeit; Geschwindigkeit zum Zeitpunkt `t`; Radius; Fallbeschleunigung auf der Breite `φ` und in der Höhe `h`) aus 7 bekannten Variablen:
```rpl
y0=1000_ft  y=0_ft  v0=0_ft/s  gloc=9.80665_m/s↑2  φ=45_°  h=1000_m  Mp=5.9722e24_kg
@ Expecting [ t=7.88428 18533 5 s v=-253.66926 7182 ft/s r=6 375 433.14029 m gearth=9.80321 00310 8 m/s↑2 ]
'ROOT(ⒺObject In Free Fall;[t;v;r;gearth];[1_s;1_ft/s;1_m;1_m/s^2])'
```

#### Projectile Motion

Während der Flugzeit `tf` folgt die Bewegung eines Projektils einer symmetrischen Parabel mit der Wurfweite `R` und der maximalen Höhe `hmax`.

![Projectile Motion](img/ProjectileMotion.bmp)

* Berechnung von `[R_ft;vcx_ft/s;vcy_ft/s;x_ft;y_ft;hmax_ft;tf_s]` (Wurfweite, Komponenten `x` und `y` der Geschwindigkeit zum Zeitpunkt `t`; Positionen `x` und `y` zum Zeitpunkt `t`; Maximale Höhe; Flugzeit) aus 5 bekannten Variablen:
```rpl
x0=0_ft  y0=0_ft  θ0=45_°  v0=200_ft/s  t=10_s
@ Expecting [ R=1 243.23800 686 ft vcx=141.42135 6237 ft/s vcy=-180.31912 9327 ft/s x=1 414.21356 237 ft y=-194.48886 5448 ft hmax=310.80950 1716 ft tf=8.79102 02528 1 s ]
'ROOT(ⒺProjectile Motion;[R;vcx;vcy;x;y;hmax;tf];[1_ft;1_ft/s;1_ft/s;1_ft;1_ft;1_ft;1_s])'
```

#### Angular Motion

* Berechnung von `[ω_r/min;Θ_°]` (Winkelgeschwindigkeit zum Zeitpunkt `t`; Winkellage zum Zeitpunkt `t`) aus 4 bekannten Variablen:
```rpl
θ0=0_°  ω₀=0_r/min  α=1.5_r/min^2  t=30_s
@ Expecting [ ω=0.75 r/min θ=10.74295 86587 ° ]
'ROOT(ⒺAngular Motion;[ω;θ];[1_r/min;1_°])'
```

#### Uniform Circular Motion

* Berechnung von `[ω_r/min;ar_ft/s^2;N_rpm]` (Winkelgeschwindigkeit; Zentripetalbeschleunigung bei `r`; Drehzahl) aus 2 bekannten Variablen:
```rpl
rc=25_in  v=2500_ft/s
@ Expecting [ ω=72 000. r/min ar=3 000 000. ft/s↑2 N=11 459.15590 26 rpm ]
'ROOT(ⒺUniform Circular Motion;[ω;ar;N];[1_r/min;1_ft/s^2;1_rpm])'
```

#### Terminal Velocity

Die Endgeschwindigkeit ist die maximale Geschwindigkeit, die ein Körper beim Fallen durch ein Fluid, etwa Luft, erreichen kann. Sie wird erreicht, wenn die zunehmende Widerstandskraft gleich der nach unten wirkenden Gewichtskraft des Körpers ist (unter Vernachlässigung des Auftriebs), was bei der resultierenden Endgeschwindigkeit eine resultierende Kraft von null ergibt.

* **Beispiel 1**. Für eine fallende große Masse: Berechnung von `[vt_ft/s;v_ft/s;tfr_s;xfr_ft]` (Endgeschwindigkeit; Geschwindigkeit zum Zeitpunkt `t`; Zeit bis zum Erreichen des Anteils `fr` von `vt`; Weg während `tfr`) aus 6 bekannten Variablen:
```rpl
Cd=0.15  ρ=0.025_lb/ft^3  Ah=100000_in^2  m=1250_lb  t=5_s  fr=0.95
@ Expecting [ vt=175.74722 3631 ft/s v=127.18655 2185 ft/s tfr=10.00590 25332 s xfr=1 117.39339 247 ft ]
'ROOT(ⒺTerminal Velocity;[vt;v;tfr;xfr];[1_ft/s;1_ft/s;1_s;1_ft])'
```

* **Beispiel 2**. Für einen kopfüber fallenden Fallschirmspringer: Berechnung von `[vt_m/s;v_m/s;tfr_s;xfr_m]` (Endgeschwindigkeit; Geschwindigkeit zum Zeitpunkt `t`; Zeit bis zum Erreichen des Anteils `fr` von `vt`; Weg während `tfr`) aus 6 bekannten Variablen:
```rpl
Cd=0.7  ρ=1.29_kg/m^3  Ah=0.18_m^2  m=75_kg  t=5_s  fr=0.95
@ Expecting [ vt=312.11229 4878 ft/s v=147.99138 9715 ft/s tfr=17.76964 17471 s xfr=3 524.12177 429 ft ]
'ROOT(ⒺTerminal Velocity;[vt;v;tfr;xfr];[1_ft/s;1_ft/s;1_s;1_ft])'
```

#### Buoyancy & Terminal Velocity

Die Endgeschwindigkeit ist die maximale Geschwindigkeit, die ein Körper beim Fallen durch ein Fluid, etwa Luft, erreichen kann. Sie wird erreicht, wenn die zunehmende Widerstandskraft plus der Auftrieb gleich der nach unten wirkenden Gewichtskraft des Körpers ist, was bei der resultierenden Endgeschwindigkeit eine resultierende Kraft von null ergibt. Ist die Endgeschwindigkeit negativ, verläuft die Bewegung nach oben, weil der Auftrieb die Schwerkraft überwiegt (siehe Beispiel 2).

* **Beispiel 1**. Für einen in Wasser fallenden Golfball: Berechnung von `[vt_m/s;v_m/s;tfr_s;xfr_m]` (Endgeschwindigkeit; Geschwindigkeit zum Zeitpunkt `t`; Zeit bis zum Erreichen des Anteils `fr` von `vt`; Weg während `tfr`) aus 8 bekannten Variablen:
```rpl
Cd=0.5  ρ=1077,5_(kg/m^3)  ρf=1000_(kg/m^3)  d=4.282_cm  Ah=14.40068 68745_cm↑2  Vol=41.10916 07978_cm↑3  t=3e-2_s  fr=0.95
@ Expecting [ vt=0.29459 06011 51 m/s v=0.22419 40616 41 m/s tfr=0.05502 64783 43 s xfr=1.03003 49562 7⁳⁻² m ]
'ROOT(ⒺBuoyancy & Terminal Velocity;[vt;v;tfr;xfr];[1_m/s;1_m/s;1_s;1_m])'
```

* **Beispiel 2**. Für eine CO2-Blase in einem Glas Champagner: Berechnung von `[vt_m/s;v_m/s;tfr_s;xfr_m]` (Endgeschwindigkeit; Geschwindigkeit zum Zeitpunkt `t`; Zeit bis zum Erreichen des Anteils `fr` von `vt`; Weg während `tfr`) aus 8 bekannten Variablen:
```rpl
Cd=0.01  ρ=1.98_(kg/m^3)  ρf=998_(kg/m^3)  d=0.1_cm  Ah=7.85398 16339 7e-3_cm↑2  Vol=5.23598 77559 8e-4_cm↑3  t=0.1_s  fr=0.95
@ Expecting [ vt=-1.14234 81034 5 m/s v=-0.79446 37698 68 m/s tfr=0.21337 88142 9 s xfr=-0.15488 56277 51 m ]
'ROOT(ⒺBuoyancy & Terminal Velocity;[vt;v;tfr;xfr];[1_m/s;1_m/s;1_s;1_m])'
```

#### Escape & Orbital Velocity

#### Escape and Orbital Velocities

Die Fluchtgeschwindigkeit ist die Geschwindigkeit, die nötig ist, um sich vollständig aus dem Gravitationsfeld eines Sterns, Planeten usw. zu befreien. Sie ist definiert als die Anfangsgeschwindigkeit, mit der man sich bis ins Unendliche entfernen kann. Die Bahngeschwindigkeit ist die Geschwindigkeit, die nötig ist, um in einem Gravitationsfeld eine stabile Kreisbahn beizubehalten.

* Berechnung von `[ve_m/s;vo_m/s]` (Fluchtgeschwindigkeit; Bahngeschwindigkeit) aus 2 bekannten Variablen:
```rpl
Mp=1.5E23_lb  R=5000_mi
@ Expecting [ ve=3 485.55509 628 ft/s vo=2 464.65964 478 ft/s ]
'ROOT(ⒺEscape & Orbital Velocity;[ve;vo];[1_ft/s;1_ft/s])'
```


## Optics

Die 40 Variablen im Abschnitt Optics sind:

* `Δα`: Phasendifferenz zwischen oberem und unterem Lichtstrahl an einem Einzelspalt (Dim.: Winkel, in SI: r)
* `Δφ`: Phasendifferenz zwischen zwei um den Winkel θ getrennten Lichtstrahlen (Dim.: Winkel, in SI: r)
* `Δyint`: Abstand zwischen hellen Streifen auf dem Interferenzschirm
* `Δydiff`: Breite des zentralen Beugungsmaximums
* `λ`: Wellenlänge des Lichts
* `θ`: Winkel zwischen der ursprünglichen Polarisationsrichtung des Lichts und der Durchlassachse des Polarisators ([Malus Law](#Malus Law)) oder Winkel, den zwei im Abstand y auf dem Schirm liegende Punkte mit der Mitte eines Spalts einschließen ([2 Slits Young Interference](#2 Slits Young Interference)), oder zweier Spalte ([One Slit Diffraction](#One Slit Diffraction))
* `θ0`: Akzeptanzwinkel für den Eintritt in einen Lichtwellenleiter im äußeren Medium mit der Brechzahl `n0f`
* `θ₁`: Einfallswinkel im Medium mit der Brechzahl n1
* `θ₂`: Brechungswinkel im Medium mit der Brechzahl n2
* `θB`: Brewster-Winkel
* `θc`: Grenzwinkel
* `θr`: Grenzwinkel nach dem Rayleigh-Kriterium
* `a`: Breite eines Beugungsspalts
* `d`: Abstand zwischen zwei Interferenzspalten
* `E₀`: Elektrisches Feld des einfallenden Lichts
* `f`: Brennweite
* `fx₀`: Frequenz der einfallenden Röntgenstrahlung (Dim.: Zeit^-1, in SI: Hertz, Hz)
* `fx`: Frequenz der durchgelassenen Röntgenstrahlung (Dim.: Zeit^-1, in SI: Hertz, Hz)
* `I`: Durchgelassene Bestrahlungsstärke oder Strahlungsfluss des polarisierten Lichts (Dim.: Leistung/Fläche, in SI: W/m^2)
* `I₀`: Einfallende Bestrahlungsstärke oder Strahlungsfluss des polarisierten Lichts (Dim.: Leistung/Fläche, in SI: W/m^2)
* `Ix`: Durchgelassene Bestrahlungsstärke oder Strahlungsfluss der polarisierten Röntgenstrahlung (Dim.: Leistung/Fläche, in SI: W/m^2)
* `I₀x`: Einfallende Bestrahlungsstärke oder Strahlungsfluss der polarisierten Röntgenstrahlung (Dim.: Leistung/Fläche, in SI: W/m^2)
* `m`: Vergrößerung
* `n`: Brechzahl
* `n1`: Brechzahl des Mediums 1
* `n2`: Brechzahl des Mediums 2
* `nf0`: Brechzahl des äußeren Mediums am Eingang eines Lichtwellenleiters
* `nf1`: Brechzahl des Kerns eines Lichtwellenleiters
* `nf2`: Brechzahl des Mantels eines Lichtwellenleiters
* `r`: Krümmungsradius
* `r1`: Krümmungsradius
* `r2`: Krümmungsradius
* `u`: Gegenstandsweite
* `v`: Bildweite
* `v1`: Lichtgeschwindigkeit im Medium mit der Brechzahl n1
* `v2`: Lichtgeschwindigkeit im Medium mit der Brechzahl n2
* `vn`: Lichtgeschwindigkeit im Medium mit der Brechzahl n
* `L`: Abstand zum Beobachtungsschirm oder zum Lichtdetektor
* `NA`: Numerische Apertur des Lichtwellenleiters
* `y`: Abstand zwischen zwei Bildpunkten auf dem Beobachtungsschirm (senkrecht zur optischen Achse) oder Abstand zwischen zwei Punktquellen

Bei Reflexions- und Brechungsaufgaben sind Brennweite und Krümmungsradius in Richtung des austretenden (reflektierten oder gebrochenen) Lichts positiv. Die Gegenstandsweite ist vor der Fläche positiv. Die Bildweite ist in Richtung des austretenden (reflektierten oder gebrochenen) Lichts positiv. Die Vergrößerung ist bei einem aufrechten Bild positiv.

#### Refraction Law

![Refraction Law](img/LawOfRefraction.bmp)

* Berechnung von `[θ₂_°;v1_m/s;v2_m/s]` (Brechungswinkel; Lichtgeschwindigkeit in den Medien mit den Brechzahlen `n1` und `n2`) aus 3 bekannten Variablen:
```rpl
n1=1  n2=1.333  θ₁=45_°
@ Expecting [ θ₂=32.03672 30399 ° v1=299 792 458 m/s v2=224 900 568.642 m/s ]
'ROOT(ⒺRefraction Law;[θ₂;v1;v2];[1_°;1_m/s;1_m/s])'
```

#### Critical Angle

![Critical Angle](img/CriticalAngle.bmp)

* Berechnung von `[θc_°;v1_m/s;v2_m/s]` (Grenzwinkel; Lichtgeschwindigkeit in den Medien mit den Brechzahlen `n1` und `n2`) aus 2 bekannten Variablen:
```rpl
n1=1  n2=1.5
@ Expecting [ θc=41.81031 48958 ° v1=299 792 458 m/s v2=199 861 638.667 m/s ]
'ROOT(ⒺCritical Angle;[θc;v1;v2];[1_°;1_m/s;1_m/s])'
```

#### Fiber Optic

![Fiber Optic](img/FiberOpticBW.bmp)

* Berechnung von `[vf0_m/s;vf1_m/s;vf2_m/s;NA;θ0_°]` (Lichtgeschwindigkeit in den Medien mit den Brechzahlen `n1f` und `n2f`; Numerische Apertur; Akzeptanzwinkel) aus 3 bekannten Variablen:
```rpl
nf0=1.2  nf1=1.5  nf2=1.45
@ Expecting [ vf0=249 827 048.333 m/s vf1=199 861 638.667 m/s vf2=206 753 419.31 m/s NA=0.32004 77394 95 θ0=18.66581 19909 ° ]
'ROOT(ⒺFiber Optic;[vf0;vf1;vf2;NA;θ0];[1_m/s;1_m/s;1_m/s;1;1_°])'
```

#### Brewster’s Law

Der Brewster-Winkel ist der Einfallswinkel, bei dem die reflektierte Welle vollständig polarisiert ist.

![Brewster’s Law](img/BrewstersLaw.bmp)

* Berechnung von `[θB_°;θ₂_°;v1_m/s;v2_m/s]` (Brewster-Einfallswinkel; Brechungswinkel; Lichtgeschwindigkeit in den Medien mit den Brechzahlen `n1` und `n2`) aus 2 bekannten Variablen:
```rpl
n1=1  n2=1.5
@ Expecting [ v1=299 792 458 m/s v2=199 861 638.667 m/s θB=56.30993 2474 ° θ₂=33.69006 7526 ° ]
'ROOT(ⒺBrewster’s Law;[v1;v2;θB;θ₂];[1_m/s;1_m/s;1_°;1_°])'
```

#### Spherical Reflection

![Spherical Reflection](img/SphericalReflection.bmp)

* Berechnung von `[m;f_cm]` (Vergrößerung; Brennweite) aus 3 bekannten Variablen:
```rpl
u=10_cm  v=300_cm  r=19.35_cm
@ Expecting [ m=-30 f=9.67741 93548 4 cm ]
'ROOT(ⒺSpherical Reflection;[m;f];[1;1_cm])'
```

#### Spherical Refraction

![Spherical Refraction](img/SphericalRefraction.bmp)

* Berechnung von `[n2;v1_m/s;v2_m/s]` (Brechzahl im Medium 2, Lichtgeschwindigkeit in den Medien mit den Brechzahlen `n1`, `n2`) aus 4 bekannten Variablen:
```rpl
u=8_cm  v=12_cm  r=2_cm  n1=1
@ Expecting [ n2=1.5 v1=299 792 458 m/s v2=199 861 638.667 m/s ]
'ROOT(ⒺSpherical Refraction;[n2;v1;v2];[1;1_m/s;1_m/s])'
```

#### Thin Lens

![Thin Lens](img/ThinLens.bmp)

* Berechnung von `[f_cm;v_cm;m;vn_m/s]` (Brennweite, Bildweite, Vergrößerung, Lichtgeschwindigkeit im Medium mit der Brechzahl `n`) aus 4 bekannten Variablen:
```rpl
r1=5_cm  r2=20_cm  n=1.5  u=50_cm
@ Expecting [ f=13.33333 33333 cm v=18.18181 81818 cm m=-0.36363 63636 36 vn=199 861 638.667 m/s ]
'ROOT(ⒺThin Lens;[f;v;m;vn];[1_cm;1_cm;1;1_m/s])'
```

#### Rayleigh’s Criterion

![Rayleigh’s Criterion](img/RayleighsCriterionBW.bmp)

* Berechnung von `[θr_°;y_m]` (Grenzwinkel nach dem Rayleigh-Kriterium; Abstand zwischen zwei Punktquellen) aus 3 bekannten Variablen:
```rpl
λ=550_nm  d=9_mm  L=18.7_km
@ Expecting [ θr=4.27056 28265⁳⁻³ ° y=1.39381 16503 9 m ]
'ROOT(ⒺRayleigh’s Criterion;[θr;y];[1_°;1_m])'
```

#### Malus Law

Fällt linear polarisiertes Licht auf einen idealen linearen Polarisator, ist das durchgelassene Licht die Komponente unter dem Winkel `θ` zwischen der Polarisationsrichtung des Lichts und der Durchlassachse des Polarisators. Das Gesetz von Malus wird mit Bestrahlungsstärken formuliert. Für Röntgenstrahlung und energiereichere elektromagnetische Strahlung gilt eine relativistische Fassung der Gesetze (mit Verlusten von bis zu 10 % der Bestrahlungsstärke). Die Abnahme der Frequenz (`fx < fx₀`) und damit der Energie (`h·fx`) eines durchgelassenen Photons rührt von der Bewegung des wechselwirkenden Elektrons des Polarisators her (Compton-Streuung).

![Malus Law](img/MalusLawBW.bmp)

* Berechnung von `[I_(W/m^2);Ix_(W/m^2),E₀_V/m]` (Strahlungsfluss des polarisierten Lichts; Strahlungsfluss der ausgesandten polarisierten Röntgenstrahlung; Elektrisches Feld) aus 5 bekannten Variablen:
```rpl
θ=30_°  I₀=10_(W/m^2)  fx₀=3e17_Hz  fx=2.7e17_Hz  I₀x=0.1_(W/m^2)
@ Expecting [ I=7.5 W/m↑2 Ix=0.06751 63889 32 W/m↑2 E₀=86.80210 98145 V/m ]
'ROOT(ⒺMalus Law;[I;Ix;E₀];[1_(W/m^2);1_(W/m^2);1_V/m])'
```

#### 2 Slits Young Interference

* Berechnung von `[Δφ_r;I_(W/m^2);y_m;Δyint_m]` (Phasendifferenz zwischen zwei um den Winkel θ getrennten Lichtstrahlen; Bestrahlungsstärke des ausgesandten Lichts; Abstand zwischen zwei Bildpunkten auf dem Beobachtungsschirm, Abstand zwischen hellen Streifen) aus 5 bekannten Variablen:
```rpl
L=2_m  d=800._μm  λ=600_nm  θ='ASIN(0.6*(λ_nm)/(d_μm))'  Imax=10_(W/m^2)
@ Expecting [ Δφ=3.76991 11843 1 r I=6.54508 49718 7 W/m↑2 y=9.00000 09112 5⁳⁻⁴ m Δyint=0.0015 m ]
'ROOT(Ⓔ2 Slits Young Interference;[Δφ;I;y;Δyint];[1_r;1_(W/m^2);1_m;1_m])'
```

#### One Slit Diffraction

* Berechnung von `[Δα_r;I_(W/m^2);y_m;Δydiff_m]` (Phasendifferenz zwischen oberem und unterem Lichtstrahl; Bestrahlungsstärke des ausgesandten Lichts; Abstand zwischen zwei Bildpunkten auf dem Beobachtungsschirm; Breite des zentralen Maximums) aus 5 bekannten Variablen:
```rpl
L=3_m  a=1000._μm  λ=600_nm  θ='ASIN(0.3*(λ_nm)/(a_μm))'  Imax=10_(W/m^2)
@ Expecting [ Δα=1.88495 55921 5 r I=7.36839 72932 2 W/m↑2 y=5.40000 00874 8⁳⁻⁴ m Δydiff=0.0036 m ]
'ROOT(ⒺOne Slit Diffraction;[Δα;I;y;Δydiff];[1_r;1_(W/m^2);1_m;1_m])'
```


## Oscillations

Die 25 Variablen im Abschnitt Oscillations sind:

* `ω`: Kreisfrequenz (Dim.: Winkel/Zeit, in SI: r!s)
* `ω₀`: Eigenkreisfrequenz (Dim.: Winkel#Zeit, in SI: r!s)
* `ωu`: Kreisfrequenz bei unterkritischer Dämpfung (Dim.: Winkel/Zeit, in SI: r!s)
* `γ`: Reduzierter Dämpfungskoeffizient (Dim.: Winkel/Zeit, in SI: r/s)
* `φ`: Phasenwinkel
* `θ`: Kegelwinkel
* `a`: Beschleunigung bei `t`
* `E`: Gesamtenergie (kinetische plus potentielle) (Dim.: Kraft·Länge, in SI: Joule, J)
* `f`: Frequenz (Dim.: Zeit^-1; in SI: Hertz, Hz)
* `G`: Schubmodul (Dim.: Druck, in SI: Pascal, Pa)
* `h`: Kegelhöhe
* `I`: Trägheitsmoment (Dim.: Masse·Fläche, in SI: kg·m^2)
* `J`: Polares Trägheitsmoment (Dim.: Länge^4; in SI: m^4)
* `k`: Federkonstante (Dim.: Kraft/Länge, in SI: N/m)
* `L`: Pendellänge
* `m`: Masse
* `Q`: Güte
* `t`: Zeit
* `T`: Periode oder Periode bei kleiner Amplitude ([Simple Pendulum](#Simple Pendulum))
* `Treal`: Reale Periode bei großer Amplitude ([Simple Pendulum](#Simple Pendulum))
* `v`: Geschwindigkeit bei `t`
* `x`: Auslenkung bei `t`
* `xm`: Amplitude der Auslenkung
* `xh`: Amplitude der Auslenkung der harmonischen Schwingung
* `xp`: Resultierende Amplitude der Auslenkung erzwungener gedämpfter Schwingungen

#### Mass‐Spring System

#### Mass-Spring System

![Mass-Spring System](img/MassSpringSystem.bmp)

* Berechnung von `[ω_(r/s);T_s;f_Hz]` (Kreisfrequenz; Schwingungsdauer; Frequenz) aus 2 bekannten Variablen:
```rpl
k=20_N/m  m=5_kg
@ Expecting [ ω=2. r/s T=3.14159 26535 9 s f=0.31830 98861 84 Hz ]
'ROOT(ⒺMass‐Spring System;[ω;T;f];[1_(r/s);1_s;1_Hz])'
```

#### Simple Pendulum

![Simple Pendulum](img/SimplePendulum.bmp)

* Berechnung von `[ω_(r/s);Treal_s;T_s;f_Hz]` (Kreisfrequenz; Reale Periode bei großer Amplitude; Periode bei kleiner Amplitude; Frequenz) aus 2 bekannten Variablen:
```rpl
L=15_cm  θmax=80_°
@ Expecting [ ω=8.08564 57173 6 r/s  Treal=0.88361 42622 96 s   T=0.77707 89775 87 s  f=1.28687 04840 1 Hz ]
'ROOT(ⒺSimple Pendulum;[ω;Treal;T;f];[1_(r/s);1_s;1_s;1_Hz])'
```
```rpl
@ Without Treal, MSOLVER works fine for the remaining 3 unknowns:
L=15_cm  θmax=80_°
@ Expecting [ ω=8.08564 57173 6 r/s T=0.77707 89775 87 s f=1.28687 04840 1 Hz ]
'ROOT(ⒺSimple Pendulum;[ω;T;f];[1_(r/s);1_s;1_Hz])'
```

#### Conical Pendulum

![Conical Pendulum](img/ConicalPendulum.bmp)

* Berechnung von `[θ_°;ω_r/s;T_s;f_Hz]` (Kegelwinkel; Kreisfrequenz; Schwingungsdauer; Frequenz) aus 2 bekannten Variablen:
```rpl
L=25_cm  h=20_cm
@ Expecting [ θ=36.86989 76458 ° ω=7.00237 45972 3 r/s T=0.89729 35137 83 s f=1.11446 25305 3 Hz ]
'ROOT(ⒺConical Pendulum;[θ;ω;T;f];[1_°;1_r/s;1_s;1_Hz])'
```

#### Torsional Pendulum

![Torsional Pendulum](img/TorsionalPendulum.bmp)

* Berechnung von `[ω_r/s;T_s;f_Hz]` (Kreisfrequenz; Schwingungsdauer; Frequenz) aus 4 bekannten Variablen:
```rpl
G=1000_kPa  J=17_mm^4  L=26_cm  I=50_kg*m^2
@ Expecting [ ω=1.14354 37497 9⁳⁻³ r/s T=5 494.48616 051 s f=1.82000 64042 2⁳⁻⁴ Hz ]
'ROOT(ⒺTorsional Pendulum;[ω;T;f];[1_r/s;1_s;1_Hz])'
```

#### Simple Harmonic

* Berechnung von `[x_cm;v_cm/s;a_m/s^2;m_kg;E_J]` (Verschiebung; Geschwindigkeit und Beschleunigung bei `t`; Masse; Gesamtenergie) aus 5 bekannten Variablen:
```rpl
xm=10_cm  ω₀=15_r/s  φ=25_°  t=25_μs  k=10_N/m
@ Expecting [ x=9.06149 24146 7 cm v=-63.44371 46156 cm/s a=-20.38835 7933 m/s↑2 m=4.44444 44444 4⁳⁻² kg E=0.05 J ]
'ROOT(ⒺSimple Harmonic;[x;v;a;m;E];[1_cm;1_cm/s;1_m/s^2;1_kg;1_J])'
```

#### Underdamped Oscillations

Betrachtet wird hier ein gedämpfter Feder-Masse-Schwinger mit der Eigenkreisfrequenz `ω₀`. Die zugehörige Differentialgleichung `−k*x − b*dx/dt = m*d^2x/dt^2` beschreibt die unterkritisch gedämpften Schwingungen.

* Berechnung von `[m_kg;γ_(r/s);ωu_(r/s);x_cm;v_cm/s;a_m/s^2;E_J;Q]` (Masse; Reduzierter Dämpfungskoeffizient; Kreisfrequenz bei unterkritischer Dämpfung; Verschiebung; Geschwindigkeit und Beschleunigung bei `t`; Masse; Gesamtenergie bei `t`; Güte) aus 6 bekannten Variablen:
```rpl
xm=10_cm  ω₀=15_r/s  φ=25_°  t=25_μs  k=10_N/m  b=0.2_(kg/s)
@ Expecting [ m=4.44444 44444 4⁳⁻² kg γ=4.5 r/s ωu=14.83028 995 r/s x=9.06100 06640 3 cm v=-83.10906 53488 cm/s a=-16.64734 35534 m/s↑2 E=5.64000 14834 9⁳⁻² J Q=3.33333 33333 3 ]
'ROOT(ⒺUnderdamped Oscillations;[m;γ;ωu;x;v;a;E;Q];[1_kg;1_(r/s);1_(r/s);1_cm;1_cm/s;1_m/s^2;1_J;1])'
@ Save E for later use
```

Der folgende Code speichert den Referenzwert zum Vergleich mit dem Beispiel in [Driven Damped Oscillations](#Driven Damped Oscillations):
```rpl
@ Save the reference value for comparison below
E₀=E
@ Save E₀ for later
```

#### Driven Damped Oscillations

Betrachtet wird hier ein gedämpfter Feder-Masse-Schwinger, auf den eine äußere Erregerkraft der Form `Fdriving = Fd*cos(ω*t)` mit der Kreisfrequenz `ω` wirkt. Die zugehörige Differentialgleichung `−k*x − b*dx/dt + Fd*cos(ω*t) = m*d^2x/dt^2` beschreibt die erzwungenen gedämpften Schwingungen. Kommt die Erregerfrequenz `ω` der Eigenfrequenz `ω₀` nahe, setzt Resonanz ein: Die Amplitude wächst, und die Gesamtenergie sammelt sich bis zu einer möglichen Katastrophe an, wenn die Struktur versagt (siehe Abb.)

![Driven Damped Oscillations](img/DrivenDampedOscillations2BW.bmp)

* Berechnung von `[m_kg;γ_(r/s);ωu_(r/s);φ_°;xp_m;x_cm;v_cm/s;a_m/s^2;E_J;Q]` (Masse; reduzierter Dämpfungskoeffizient; Kreisfrequenz bei unterkritischer Dämpfung; Phasenwinkel; resultierende Amplitude; Auslenkung; Geschwindigkeit und Beschleunigung bei `t`; Gesamtenergie bei `t`; Güte) aus 9 bekannten Variablen, die den Werten des vorigen Abschnitts entsprechen:
```rpl
ω=14.99_r/s  ω₀=15_r/s  θ=25_°  t=500_s  k=10_N/m  b=0.2_(kg/s)  xh=10_cm  Fd=0.9_N
@ Expecting [ m=4.44444 44444 4⁳⁻² kg γ=4.5 r/s ωu=14.83028 995 r/s φ=-89.74526 88301 ° xp=0.30019 71665 48 m x=-22.26611 11734 cm v=301.81823 6224 cm/s a=50.03197 40728 m/s↑2 E=0.45032 15149 87 J Q=3.33333 33333 3 ]
'ROOT(ⒺDriven Damped Oscillations;[m;γ;ωu;φ;xp;x;v;a;E;Q];[1_kg;1_(r/s);1_(r/s);1_°;1_m;1_cm;1_cm/s;1_m/s^2;1_J;1])'
@ Save E for comparison
```

Relative Differenz zur Gesamtenergie des Falls [Underdamped Oscillations](#Underdamped Oscillations) prüfen
```rpl
E₀ E %Ch
@ Expecting 698.44219 2445
@ % of relative augmentation which illustrates the huge energy gain due to the driving force acting very near the resonance frequency.
```


## Plane Geometry

Die 21 Variablen im Abschnitt Plane Geometry sind:

* `β`: Mittelpunktswinkel des Vielecks
* `θ`: Innenwinkel des Vielecks
* `A`: Fläche
* `b`: Grundseitenlänge ([Rectangle](#Rectangle)) & ([Triangle](#Triangle)) oder Länge der Halbachse in x-Richtung ([Ellipse](#Ellipse))
* `C`: Umfang
* `d`: Abstand zur Drehachse in y-Richtung
* `h`: Höhe (Rectangle, Triangle) oder Länge der Halbachse in y-Richtung (Ellipse)
* `I`: Flächenträgheitsmoment um die x-Achse (Dim.: Masse·Fläche, in SI: kg·m^2)
* `Ix`: Flächenträgheitsmoment um die x-Achse (Dim.: Masse·Fläche, in SI: kg·m^2)
* `Id`: Flächenträgheitsmoment in x-Richtung im Abstand `d` (Dim.: Masse·Fläche, in SI: kg·m^2)
* `Iy`: Flächenträgheitsmoment um die y-Achse (Dim.: Masse·Fläche, in SI: kg·m^2)
* `J`: Polares Flächenträgheitsmoment im Schwerpunkt (Dim.: Masse·Fläche, in SI: kg·m^2)
* `L`: Seitenlänge des Vielecks
* `n`: Anzahl der Seiten
* `P`: Umfang
* `r`: Radius
* `ri`: Innenradius
* `ro`: Außenradius
* `rs`: Abstand zur Seite des Vielecks
* `rv`: Abstand zur Ecke des Vielecks
* `v`: Waagerechter Abstand zur Ecke

#### Circle

![Circle](img/Circle.bmp)

* Berechnung von `[C_cm;A_cm^2;I_mm^4;J_mm^4;Id_mm^4]` (Umfang; Fläche; Trägheitsmoment um die `x`-Achse; Polares Flächenträgheitsmoment im Schwerpunkt; Trägheitsmoment in `x`-Richtung im Abstand `d`) aus 2 bekannten Variablen:
```rpl
r=5_cm  d=1.5_cm
@ Expecting [ C=31.41592 65359 cm A=78.53981 63397 cm↑2 I=4 908 738.52123 mm↑4 J=9 817 477.04247 mm↑4 Id=6 675 884.38888 mm↑4 ]
'ROOT(ⒺCircle;[C;A;I;J;Id];[1_cm;1_cm^2;1_mm^4;1_mm^4;1_mm^4])'
```

#### Ellipse

![Ellipse](img/Ellipse.bmp)

* Berechnung von `[C_cm;A_cm^2;I_mm^4;J_mm^4;Id_mm^4]` (Umfang; Fläche; Trägheitsmoment um die `x`-Achse; Polares Flächenträgheitsmoment im Schwerpunkt; Trägheitsmoment in `x`-Richtung im Abstand `d`) aus 3 bekannten Variablen:
```rpl
b=17.85_μm  h=78.9725_μin  d=.00000012_ft
@ Expecting [ C=7.98046 33593 6⁳⁻³ cm A=1.12485 79868⁳⁻⁶ cm↑2 I=1.13150 61302 6⁳⁻¹⁰ mm↑4 J=9.07327 72104 7⁳⁻⁹ mm↑4 Id=1.13301 09695 2⁳⁻¹⁰ mm↑4 ]
'ROOT(ⒺEllipse;[C;A;I;J;Id];[1_cm;1_cm^2;1_mm^4;1_mm^4;1_mm^4])'
```

#### Rectangle

![Rectangle](img/Rectangle.bmp)

* Berechnung von `[C_cm;A_cm^2;I_km^4;J_km^4;Id_km^4]` (Umfang; Fläche; Trägheitsmoment um die `x`-Achse; Polares Flächenträgheitsmoment im Schwerpunkt; Trägheitsmoment in `x`-Richtung im Abstand `d`) aus 3 bekannten Variablen:
```rpl
b=4_chain  h=7_rd  d=39.26_in
@ Expecting [ P=23 134.32 cm A=28 327 994.9568 cm↑2 I=2.92569 11916 2⁳⁻⁷ km↑4 J=1.82109 34968 2⁳⁻⁶ km↑4 Id=2.95386 09978 8⁳⁻⁷ km↑4 ]
'ROOT(ⒺRectangle;[P;A;I;J;Id];[1_cm;1_cm^2;1_km^4;1_km^4;1_km^4])'
```

#### Regular Polygon

![Regular Polygon](img/RegularPolygon.bmp)

* Berechnung von `[P_cm;A_cm^2;rs_cm;rv_cm;θ_°;β_°]` (Umfang; Fläche; Abstand zur Seite; Abstand zur Ecke des Vielecks; Innen- und Mittelpunktswinkel des Vielecks) aus 2 bekannten Variablen:
```rpl
n=8  L=0.5_yd
@ Expecting [ P=365.76 cm A=10 092.95006 19 cm↑2 rs=55.18892 20358 cm rv=59.73605 87541 cm θ=135. ° β=45 ° ]
'ROOT(ⒺRegular Polygon;[P;A;rs;rv;θ;β];[1_cm;1_cm^2;1_cm;1_cm;1_°;1_°])'
```

#### Circular Ring

![Circular Ring](img/CircularRing.bmp)

* Berechnung von `[A_cm^2;I_mm^4;J_mm^4;Id_mm^4]` (Fläche; Trägheitsmoment um die `x`-Achse; Polares Flächenträgheitsmoment im Schwerpunkt; Trägheitsmoment in `x`-Richtung im Abstand `d`) aus 3 bekannten Variablen:
```rpl
ro=4_μm  ri=25_Å  d=0.1_mil
@ Expecting [ A=5.02654 62822 5⁳⁻⁷ cm↑2 I=2.01061 92983⁳⁻¹⁰ mm↑4 J=4.02123 85965 9⁳⁻¹⁰ mm↑4 Id=5.25354 58977 5⁳⁻¹⁰ mm↑4 ]
@ Note these answers are OK, the manual HP50g_AUR (p.5-46) is definitively in error (as calculated  directly)
'ROOT(ⒺCircular Ring;[A;I;J;Id];[1_cm^2;1_mm^4;1_mm^4;1_mm^4])'
```

#### Triangle

![Triangle](img/Triangle.bmp)

* Berechnung von `[b_in;A_in^2;Ix_in^4;Iy_in^4;J_in^4;Id_in^4]` (Grundseitenlänge; Fläche; Trägheitsmoment um die `x`- und die `y`-Achse; Polares Flächenträgheitsmoment im Schwerpunkt; Trägheitsmoment in `x`-Richtung im Abstand `d`) aus 4 bekannten Variablen:
```rpl
h=4.33012781892_in  v=2.5_in  P=15_in  d=2_in
@ Expecting [ b=4.99999 90762 4 in A=10.82531 75473 in↑2 Ix=11.27637 66118 in↑4 Iy=11.27636 82785 in↑4 J=22.55274 48902 in↑4 Id=54.57764 6801 in↑4 ]
'ROOT(ⒺTriangle;[b;A;Ix;Iy;J;Id];[1_in;1_in^2;1_in^4;1_in^4;1_in^4;1_in^4])'
```


## Solid geometry
Die 12 Variablen im Abschnitt Solid Geometry sind:

* `A`: Gesamtoberfläche
* `b`: Grundseitenlänge
* `d`: Abstand zur Drehachse in z-Richtung
* `h`: Höhe in z-Richtung ([Cone](#Cone)) & ([Cylinder](#Cylinder)) oder Höhe in y-Richtung ([Parallelepiped](#Parallelepiped))
* `I`: Trägheitsmoment um die x-Achse (Dim.: Masse·Fläche, in SI: kg·m^2)
* `Ixx`: Trägheitsmoment um die x-Achse (Dim.: Masse·Fläche, in SI: kg·m^2)
* `Id`: Trägheitsmoment in x-Richtung im Abstand `d` (Dim.: Masse·Fläche, in SI: kg·m^2)
* `Izz`: Trägheitsmoment um die z-Achse (Dim.: Masse·Fläche, in SI: kg·m^2)
* `m`: Masse
* `r`: Radius
* `t`: Dicke in z-Richtung (Dim.: Länge)
* `V`: Volumen

#### Cone

![Cone](img/Cone.bmp)

* Berechnung von `[V_cm^3;A_cm^2;Ixx_kg*m^2;Izz_kg*m^2;Id_kg*m^2]` (Volumen; Fläche; Trägheitsmoment um die `x`- und die `z`-Achse; Trägheitsmoment in `x`-Richtung im Abstand `d`) aus 4 bekannten Variablen:
```rpl
r=7_cm  h=12.5_cm  m=12.25_kg  d=3.5_cm
@ Expecting [ V=641.40850 0108 cm↑3 A=468.99530 2857 cm↑2 Ixx=0.01618 14843 75 kg·m↑2 Izz=0.01800 75 kg·m↑2 Id=0.03118 77343 75 kg·m↑2 ]
'ROOT(ⒺCone;[V;A;Ixx;Izz;Id];[1_cm^3;1_cm^2;1_kg*m^2;1_kg*m^2;1_kg*m^2])'
```

#### Cylinder

![Cylinder](img/Cylinder.bmp)

* Berechnung von `[V_in^3;A_in^2;Ixx_lb*in^2;Izz_lb*in^2;Id_lb*in^2]` (Volumen; Fläche; Trägheitsmoment um die `x`- und die `z`-Achse; Trägheitsmoment in `x`-Richtung im Abstand `d`) aus 4 bekannten Variablen:
```rpl
r=8.5_in  h=65_in  m=12000_lb  d=2.5_in
@ Expecting [ V=14 753.70449 94 in↑3 A=3 925.42002 066 in↑2 Ixx=4 441 750. lb·in↑2 Izz=433 500. lb·in↑2 Id=4 516 750. lb·in↑2 ]
'ROOT(ⒺCylinder;[V;A;Ixx;Izz;Id];[1_in^3;1_in^2;1_lb*in^2;1_lb*in^2;1_lb*in^2])'
```

#### Parallelepiped

![Parallelepiped](img/Parallelepiped.bmp)

* Berechnung von `[V_in^3;A_in^2;I_lb*in^2;Id_lb*in^2]` (Volumen; Fläche; Trägheitsmoment um die `x`-Achse; Trägheitsmoment in `x`-Richtung im Abstand `d`) aus 4 bekannten Variablen:
```rpl
b=36_in  h=12_in  t=72_in  m=83_lb  d=7_in
@ Expecting [ V=31 104 in↑3 A=7 776 in↑2 I=36 852. lb·in↑2 Id=40 919. lb·in↑2 ]
'ROOT(ⒺParallelepiped;[V;A;I;Id];[1_in^3;1_in^2;1_lb*in^2;1_lb*in^2])'
```

#### Sphere

![Sphere](img/Sphere.bmp)

* Berechnung von `[I_kg*m^2;r_cm;V_cm^3;A_cm^2]` (Trägheitsmoment um die `x`-Achse; Radius; Volumen; Fläche) aus 3 bekannten Variablen:
```rpl
d=14_cm  m=3.75_kg  Id=486.5_lb*in^2
@ Expecting [ I=0.06886 91913 93 kg·m↑2 r=21.42727 10027 cm V=41 208.72679 31 cm↑3 A=5 769.57188 64 cm↑2 ]
'ROOT(ⒺSphere;[I;r;V;A];[1_kg*m^2;1_cm;1_cm^3;1_cm^2])'
```


## Solid State Device

## Solid State Devices
Die 54 Variablen im Abschnitt Solid State Devices sind:

* `αF`: Stromverstärkung in Basisschaltung, vorwärts
* `αR`: Stromverstärkung in Basisschaltung, rückwärts
* `γ`: Substratsteuerfaktor (Body-Faktor) (Dim.: (Energie/Ladung)^0.5, in SI: V^0.5)
* `λ`: Kanallängenmodulationsparameter (Dim.: Ladung/Energie, in SI: V^-1)
* `μn`: Elektronenbeweglichkeit (Dim.: Geschwindigkeit/(elektrisches Feld), in SI: m^2/(V·s))
* `φp`: Fermi-Potential (Dim.: Energie/Ladung, in SI: Volt, V)
* `ΔL`: Längenkorrektur ([PN Step Junctions](#PN Step Junctions)) oder Kanaleinschnürung ([NMOS Transistors](#NMOS Transistors)) (Dim.: Länge)
* `ΔW`: Breitenkorrektur ([PN Step Junctions](#PN Step Junctions)) oder Breitenverringerung ([NMOS Transistors](#NMOS Transistors))
* `a`: Kanaldicke
* `Aj`: Effektive Übergangsfläche
* `BV`: Durchbruchspannung (Dim.: Energie/Ladung, in SI: Volt, V)
* `Cj`: Sperrschichtkapazität je Flächeneinheit (Dim.: Ladung^2/(Energie·Fläche); in SI: F/m^2)
* `Cox`: Kapazität des Siliziumdioxids je Flächeneinheit (Dim.: Ladung^2/(Energie·Fläche); in SI: F/m^2)
* `E1`: Feldfaktor der Durchbruchspannung (Dim.: Kraft/Ladung, in SI: N/C=V/m)
* `Emax`: Maximale elektrische Feldstärke (Dim.: Kraft/Ladung, in SI: N/C=V/m)
* `G0`: Kanalleitwert (Dim.: Widerstand^-1, in SI: Siemens, S)
* `gds`: Ausgangsleitwert (Dim.: Widerstand^-1, in SI: Siemens, S)
* `gm`: Steilheit (Transkonduktanz) (Dim.: Widerstand^-1, in SI: Siemens, S)
* `I`: Diodenstrom (Dim.: Ladung/Zeit, in SI: Ampere, A)
* `IB`: Gesamter Basisstrom (Dim.: Ladung/Zeit, in SI: Ampere, A)
* `IC`: Gesamter Kollektorstrom (Dim.: Ladung/Zeit, in SI: Ampere, A)
* `ICEO`: Kollektorstrom (Kollektor-Basis offen) (Dim.: Ladung/Zeit, in SI: Ampere, A)
* `ICO`: Kollektorstrom (Emitter-Basis offen) (Dim.: Ladung/Zeit, in SI: Ampere, A)
* `ICS`: Kollektor-Basis-Sättigungsstrom (Dim.: Ladung/Zeit, in SI: Ampere, A)
* `ID`: Drainstrom (Dim.: Ladung/Zeit, in SI: Ampere, A)
* `IDS`: Drain-Source-Strom (Dim.: Ladung/Zeit, in SI: Ampere, A)
* `IE`: Gesamter Emitterstrom (Dim.: Ladung/Zeit, in SI: Ampere, A)
* `IES`: Emitter-Basis-Sättigungsstrom (Dim.: Ladung/Zeit, in SI: Ampere, A)
* `IS`: Sättigungsstrom des Transistors (Dim.: Ladung/Zeit, in SI: Ampere, A)
* `J`: Stromdichte (Dim.: Strom/Fläche, in SI: A/m^2)
* `Js`: Sättigungsstromdichte (Dim.: Strom/Fläche, in SI: A/m^2)
* `L`: Gezeichnete Maskenlänge ([PN Step Junctions](#PN Step Junctions)) oder gezeichnete Gatelänge ([NMOS Transistors](#NMOS Transistors)) oder Kanallänge ([JFETs](#JFETs))
* `Le`: Effektive Gatelänge
* `NA`: Dotierung der P-Seite ([PN Step Junctions](#PN Step Junctions)) oder Substratdotierung ([NMOS Transistors](#NMOS Transistors)) (Dim.: 1/Volumen, in SI: m^-3)
* `ND`: Dotierung der N-Seite ([PN Step Junctions](#PN Step Junctions)) oder Dotierung des N-Kanals ([JFETs](#JFETs)) (Dim.: 1/Volumen, in SI: m^-3)
* `ni`: Dichte von Silizium (Dim.: 1/Volumen, in SI: m^-3)
* `T`: Temperatur
* `tox`: Dicke des Gate-Siliziumdioxids
* `Va`: Angelegte Spannung (Dim.: Energie/Ladung, in SI: Volt, V)
* `VBC`: Basis-Kollektor-Spannung (Dim.: Energie/Ladung, in SI: Volt, V)
* `VBE`: Basis-Emitter-Spannung (Dim.: Energie/Ladung, in SI: Volt, V)
* `Vbi`: Diffusionsspannung (Dim.: Energie/Ladung, in SI: Volt, V)
* `VBS`: Substratspannung (Dim.: Energie/Ladung, in SI: Volt, V)
* `VCEsat`: Kollektor-Emitter-Sättigungsspannung (Dim.: Energie/Ladung, in SI: Volt, V)
* `VDS`: Angelegte Drainspannung (Dim.: Energie/Ladung, in SI: Volt, V)
* `VDsat`: Sättigungsspannung (Dim.: Energie/Ladung, in SI: Volt, V)
* `VGS`: Angelegte Gatespannung (Dim.: Energie/Ladung, in SI: Volt, V)
* `Vt`: Schwellenspannung (Dim.: Energie/Ladung, in SI: Volt, V)
* `Vt0`: Schwellenspannung (bei Substratspannung null) (Dim.: Energie/Ladung, in SI: Volt, V)
* `W`: Gezeichnete Maskenbreite ([PN Step Junctions](#PN Step Junctions)) oder gezeichnete Breite ([NMOS Transistors](#NMOS Transistors)) oder Kanalbreite ([JFETs](#JFETs))
* `We`: Effektive Breite
* `xd`: Breite der Raumladungszone
* `xdmax`: Breite der Verarmungsschicht
* `xj`: Übergangstiefe

#### PN Step Junctions

Diese Gleichungen für eine Silizium-PN-Diode verwenden ein Modell des „zweiseitigen abrupten Übergangs“ – die Dotierungsdichte ändert sich am Übergang sprunghaft. Die Gleichungen nehmen an, dass die Stromdichte durch die über die Raumladungszone injizierten Minoritätsträger bestimmt wird und der PN-Übergang im Layout rechteckig ist. Die Temperatur sollte zwischen 77 und 500 K liegen.

![PN Step Junctions](img/PNStepJunction.bmp)

* Berechnung von `[ni_m^-3;Vbi_V;xd_μ;Cj_pF/cm^2;Emax_V/cm;BV_V;J_A/cm^2;Aj_cm^2;I_mA]` (Dichte von Silizium; Diffusionsspannung; Breite der Raumladungszone; Sperrschichtkapazität je Flächeneinheit; Maximale elektrische Feldstärke; Durchbruchspannung; Stromdichte; Effektive Übergangsfläche; Diodenstrom) aus 11 bekannten Variablen:
```rpl
ND=1E22_cm^-3  NA=1E15_cm^-3  T=300_K  Js=1e-6_μA/cm^2  Va=-20_V  E1=3.3E5_V/cm  W=10_μ  ΔW=1_μ  L=10_μ  ΔL=1_μ  xj=2_μ
@ Expecting [ ni=9.64987 39813 5⁳⁹ (cm↑3)⁻¹ Vbi=1.01379 20414 3 V xd=5.25726 51776 7 μ Cj=2 004.17577 358 pF/cm↑2 Emax=79 941.91402 29 V/cm BV=358.08260 5881 V J=-1.⁳⁻¹² A/cm↑2 Aj=2.57097 33552 9⁳⁻⁶ cm↑2 I=-2.57097 33552 9⁳⁻¹⁵ mA ]
'ROOT(ⒺPN Step Junctions;[ni;Vbi;xd;Cj;Emax;BV;J;Aj;I];[1_cm^-3;1_V;1_μ;1_pF/cm^2;1_V/cm;1_V;1_A/cm^2;1_cm^2;1_mA])'
```

#### NMOS Transistor

Diese Gleichungen für einen Silizium-NMOS-Transistor verwenden ein Zweitormodell. Sie umfassen lineare und nichtlineare Bereiche der Bauteilkennlinien und beruhen auf der Gradual-Channel-Näherung (die elektrischen Felder in Stromflussrichtung sind klein gegenüber denen senkrecht dazu). Die Rechnungen für Drainstrom und Steilheit unterscheiden sich je nachdem, ob sich der Transistor im linearen Bereich, im Sättigungsbereich oder im Sperrbereich befindet. Die Gleichungen nehmen an, dass die physische Geometrie des Bauteils ein Rechteck ist, Längenparametereffekte zweiter Ordnung vernachlässigbar sind, Kurzkanal-, Heißladungsträger- und Geschwindigkeitssättigungseffekte vernachlässigbar sind und Unterschwellströme vernachlässigbar sind.

![NMOS Transistor](img/NMOSTransistor.bmp)

* Berechnung von `[ni_(cm^-3);We_μ;Le_μ;Cox_pF/cm^2;γ_V^.5;φp_V;Vt_V;VDsat_V;IDS_mA;gds_S;gm_mA/V]` (Dichte von Silizium; Effektive Breite; Effektive Gatelänge; Kapazität des Siliziumdioxids je Flächeneinheit; Substratsteuerfaktor (Body-Faktor); Fermi-Potential; Schwellenspannung; Sättigungsspannung; Drainstrom; Ausgangsleitwert; Steilheit (Transkonduktanz)) aus 13 bekannten Variablen:
```rpl
tox=700_Å  NA=1e15_1/cm^3  μn=600_(cm^2)/(V*s)  T=26.85_°C  Vt0=0.75_V  VGS=5_V  VBS=0_V  VDS=5_V  W=25_μ  ΔW=1_μ  L=4_μ  ΔL=0.75_μ  λ=0.05_1/V
@ Expecting [ ni=9.64987 39813 5⁳⁹ (cm↑3)⁻¹ We=23 μ Le=2.5 μ Cox=49 330.47499 05 pF/cm↑2 γ=0.37247 98153 1 V↑(¹/₂) φp=-0.29855 35180 52 V Vt=0.75 V VDsat=4.25 V IDS=2.97832 74275 5 mA gds=1.48916 37137 7⁳⁻⁴ S gm=1.42391 28597 5 mA/V ]
'ROOT(ⒺNMOS Transistor;[ni;We;Le;Cox;γ;φp;Vt;VDsat;IDS;gds;gm];[1_cm^-3;1_μ;1_μ;1_pF/cm^2;1_V^(1/2);1_V;1_V;1_V;1_mA;1_S;1_mA/V])'
```

#### Bipolar Transistors

Diese Gleichungen für einen NPN-Silizium-Bipolartransistor beruhen auf den Großsignalmodellen von J. J. Ebers und J. L. Moll. Die Berechnung der Offsetspannung unterscheidet sich je nachdem, ob der Transistor gesättigt ist oder nicht. Die Gleichungen umfassen auch die Sonderfälle eines offenen Emitter-Basis- oder Kollektor-Basis-Übergangs, die für die Messung von Transistorparametern praktisch sind.

![Bipolar Transistors](img/BipolarTransistor.bmp)

* Berechnung von `[VBE_V;IS_nA;ICO_nA;ICEO_nA;IE_mA;IC_mA;IB_mA;VCEsat_V]` (Basis-Emitter-Spannung; Sättigungsstrom des Transistors; Kollektorstrom (Emitter-Basis offen); Kollektorstrom (Kollektor-Basis offen); Gesamter Emitterstrom; Gesamter Kollektorstrom; Gesamter Basisstrom; Kollektor-Emitter-Sättigungsspannung) aus 7 bekannten Variablen:
```rpl
IES=1e-5_nA  ICS=2e-5_nA  T=26.85_°C  αF=0.98  αR=0.49  IC=1_mA  VBC=-10_V
@ Expecting [ VBE=0.63739 37622 77 V IS=0.00000 98 nA ICO=0.00001 0396 nA ICEO=0.00051 98 nA IE=-0.51020 40816 27 mA IB=-0.48979 59183 73 mA VCEsat=-5.95264 29332 3 V ]
'ROOT(ⒺBipolar Transistors;[VBE;IS;ICO;ICEO;IE;IB;VCEsat];[1_V;1_nA;1_nA;1_nA;1_mA;1_mA;1_V])'
```

#### JFETs

Diese Gleichungen für einen Silizium-Sperrschicht-Feldeffekttransistor mit N-Kanal (JFET) beruhen auf der Näherung des einseitigen abrupten Übergangs, die annimmt, dass die Gates im Vergleich zur Kanaldotierung stark dotiert sind. Die Berechnung des Drainstroms unterscheidet sich je nachdem, ob die Dicke der Verarmungsschicht des Gate-Übergangs kleiner oder größer als die Kanaldicke ist. Die Gleichungen nehmen an, dass der Kanal gleichmäßig dotiert ist und Randeffekte (wie Kontakt-, Drain- und Source-Widerstände) vernachlässigbar sind.

![JFETs](img/JFETs.bmp)

* Berechnung von `[ni_(cm^-3);Vbi_V;xdmax_μ;G0_S;ID_mA;VDsat_V;Vt_V;gm_mA/V]` (Dichte von Silizium; Diffusionsspannung; Breite der Verarmungsschicht; Kanalleitwert; Drainstrom; Sättigungsspannung; Schwellenspannung; Steilheit (Transkonduktanz)) aus 8 bekannten Variablen:
```rpl
ND=1e16_1/cm^3  W=6_μ  a=1_μ  L=2_μ  μn=1248_cm^2/(V*s)  VGS=-4_V  VDS=4_V  T=26.85_°C
@ Expecting [ ni=9.64987 39813 5⁳⁹ (cm↑3)⁻¹ Vbi=0.35807 99473 84 V xdmax=1.04848 18266 6 μ G0=5.99854 93177⁳⁻⁴ S ID=0.21443 71687 23 mA VDsat=3.24491 50809 6 V Vt=-7.24491 50809 6 V gm=0.14570 26745 73 mA/V ]
'ROOT(ⒺJFETs;[ni;Vbi;xdmax;G0;ID;VDsat;Vt;gm];[1_(cm^-3);1_V;1_μ;1_S;1_mA;1_V;1_V;1_mA/V])'
```


## Stress Analysis
Die 28 Variablen im Abschnitt Stress Analysis sind:

* `δ`: Längenänderung
* `ε`: Dehnung
* `γ`: Schubverzerrung (Gleitung) (Dim.: Winkel)
* `φ`: Verdrehwinkel
* `σ`: Normalspannung (Dim.: Druck, in SI: Pascal, Pa)
* `σ1`: Größte Hauptnormalspannung (Dim.: Druck, in SI: Pascal, Pa)
* `σ2`: Kleinste Hauptnormalspannung (Dim.: Druck, in SI: Pascal, Pa)
* `σavg`: Normalspannung in der Ebene der maximalen Schubspannung (Dim.: Druck, in SI: Pascal, Pa)
* `σx`: Normalspannung in x-Richtung (Dim.: Druck, in SI: Pascal, Pa)
* `σx1`: Normalspannung in gedrehter x-Richtung (Dim.: Druck, in SI: Pascal, Pa)
* `σy`: Normalspannung in y-Richtung (Dim.: Druck, in SI: Pascal, Pa)
* `σy1`: Normalspannung in gedrehter y-Richtung (Dim.: Druck, in SI: Pascal, Pa)
* `τ`: Schubspannung (Dim.: Druck, in SI: Pascal, Pa)
* `τmax`: Maximale Schubspannung (Dim.: Druck, in SI: Pascal, Pa)
* `τx1y1`: Gedrehte Schubspannung (Dim.: Druck, in SI: Pascal, Pa)
* `τxy`: Schubspannung (Dim.: Druck, in SI: Pascal, Pa)
* `θ`: Drehwinkel
* `θp1`: Winkel 1 zur Ebene der größten Hauptnormalspannung
* `θp2`: Winkel 2 zur Ebene der kleinsten Hauptnormalspannung
* `θs`: Winkel zur Ebene der maximalen Schubspannung
* `A`: Fläche
* `E`: Elastizitätsmodul (Dim.: Druck, in SI: Pascal, Pa)
* `G`: Schubmodul (Dim.: Druck, in SI: Pascal, Pa)
* `J`: Polares Flächenträgheitsmoment (Dim.: Länge^4, in SI: m^4)
* `L`: Länge
* `P`: Last (Dim.: Kraft, in SI: Newton, N)
* `r`: Radius
* `T`: Drehmoment (Dim.: Kraft·Länge, in SI: N·m)

#### Normal Stress

![Normal Stress](img/NormalStress.bmp)

* Berechnung von `[δ_in;ε;σ_psi]` (Längenänderung; Dehnung; Normalspannung) aus 4 bekannten Variablen:
```rpl
P=40000_lbf  L=1_ft  A=3.14159265359_in^2  E=10e6_psi
@ Expecting [ σ=12 732.39544 73 psi δ=0.01527 88745 37 in ε=1.27323 95447 3⁳⁻³ ]
'ROOT(ⒺNormal Stress;[σ;δ;ε];[1_psi;1_in;1])'
```

#### Shear Stress

![Shear Stress](img/ShearStress.bmp)

* Berechnung von `[T_ft*lbf;γ_°;φ_°]` (Drehmoment; Schubverzerrung (Gleitung); Verdrehwinkel) aus 5 bekannten Variablen:
```rpl
L=6_ft  r=2_in  J=10.4003897419_in^4  G=12000000_psi  τ=12000_psi
@ Expecting [ T=5 200.19487 095 ft·lbf γ=0.05729 57795 13 ° φ=2.06264 80624 7 ° ]
'ROOT(ⒺShear Stress;[T;γ;φ];[1_ft*lbf;1_°;1_°])'
```

#### Stress On An Element

Spannungen und Dehnungen sind in den im Bild gezeigten Richtungen positiv.

![Stress On An Element](img/StressOnAnElement.bmp)

* Berechnung von `[σx1_kPa;σy1_kPa;τx1y1_kPa]` (Normalspannung in gedrehter `x`-Richtung; Normalspannung in gedrehter `y`-Richtung; Gedrehte Schubspannung) aus 4 bekannten Variablen:
```rpl
σx=15000_kPa  σy=4755_kPa  τxy=7500_kPa  θ=30_°
@ Expecting [ σx1=18 933.94052 84 kPa σy1=821.05947 1617 kPa τx1y1=-686.21513 0886 kPa ]
'ROOT(ⒺStress On An Element;[σx1;σy1;τx1y1];[1_kPa;1_kPa;1_kPa])'
```

#### Mohr’s Circle

![Mohr’s Circle](img/MohrsCircle.bmp) ```![Mohr’s Circle](img/MohrsCircle.bmp)```

* Berechnung von `[σ1_psi;σ2_psi;θp1_°;θp2_°;τmax_psi;θs_°;σavg_psi]` (Größte Hauptnormalspannung; Kleinste Hauptnormalspannung; Winkel zur Ebene der größten Hauptnormalspannung; Winkel zur Ebene der kleinsten Hauptnormalspannung; Maximale Schubspannung; Winkel zur Ebene der maximalen Schubspannung; Normalspannung in der Ebene der maximalen Schubspannung) aus 3 bekannten Variablen:
```rpl
σx=-5600_psi  σy=-18400_psi  τxy=4800_psi
@ Expecting [ σ1=-1 755.00122 011 psi σ2=-22 244.99877 99 psi θp1=18.43494 88229 ° θp2=108.43494 8823 ° τmax=10 244.99877 99 psi θs=-26.56505 11771 ° σavg=-12 000 psi ]
'ROOT(ⒺMohr’s Circle;[σ1;σ2;θp1;θp2;τmax;θs;σavg];[1_psi;1_psi;1_°;1_°;1_psi;1_°;1_psi])'
```


## Waves
Die 39 Variablen im Abschnitt Waves sind:

* `β`: Schallintensitätspegel (Dim.: Intensität im logarithmischen Maßstab, in SI: Dezibel, dB)
* `Δp`: Schalldruckschwankung um den Atmosphärendruck (Dim.: Kraft/Fläche, in SI: Pascal, Pa)
* `Δpm`: Amplitude der Schalldruckschwankung um den Atmosphärendruck (Dim.: Kraft/Fläche, in SI: Pascal, Pa)
* `λ`: Wellenlänge
* `ω`: Kreisfrequenz (Dim.: Winkel/Zeit. in SI: r/s^2)
* `ρ`: Volumendichte des Mediums (Dim.: Masse/Volumen, in SI: kg/m^3)
* `θcone`: Öffnungswinkel an der Spitze des vom Überschall-Verdichtungsstoß gebildeten Kegels
* `μ`: Längendichte einer Saite (Dim.: Masse/Länge, in SI: kg/m)
* `as`: Beschleunigung der schwingenden Teilchen bei `x` und `t` ([Longitudinal Waves](#Longitudinal Waves)) oder Beschleunigung der Luftteilchen bei `x` und `t` ([Sound Waves](#Sound Waves))
* `ay`: Beschleunigung der schwingenden Teilchen bei `x` und `t` für Transversalwellen
* `B`: Kompressionsmodul ([Sound Waves](#Sound Waves)) (Dim.: Druck, in SI: Pa) oder Magnetfeld ([Electromagnetic Waves](#Electromagnetic Waves)) (Dim.: Masse/(Zeit^2·Strom), in SI: T)
* `E`: Elektrisches Feld einer elektromagnetischen Welle bei `x` und `t` (Dim.: Kraft/Ladung, in SI: N/C=V/m)
* `Em`: Amplitude des elektrischen Felds (Dim.: Kraft/Ladung, in SI: N/C=V/m)
* `f`: Frequenz (Dim.: 1/Zeit; in SI: Hertz, Hz)
* `favg`: Mittlere Frequenz (Dim.: 1/Zeit; in SI: Hertz, Hz)
* `fbeat`: Schwebungsfrequenz (Dim.: 1/Zeit; in SI: Hertz, Hz)
* `f0`: Sendefrequenz (Dim.: 1/Zeit; in SI: Hertz, Hz)
* `ffixed-fixed`: Frequenz der Harmonischen einer an beiden Enden eingespannten Saite (Dim.: 1/Zeit; in SI: Hertz, Hz)
* `ffixed-free`: Frequenz der Harmonischen einer an einem Ende eingespannten und am anderen Ende freien Saite (Dim.: 1/Zeit; in SI: Hertz, Hz)
* `fopen-open`: Frequenz der Harmonischen in einem an beiden Enden offenen Rohr (Dim.: 1/Zeit; in SI: Hertz, Hz)
* `fopen-close`: Frequenz der Harmonischen in einem an einem Ende offenen und am anderen Ende geschlossenen Rohr (Dim.: 1/Zeit; in SI: Hertz, Hz)
* `I`: Schallintensität (Dim.: Energie/(Fläche·Zeit), in SI: W/m^2)
* `k`: Kreiswellenzahl (Dim.: Winkel/Länge, in SI: r/m)
* `M`: Mach-Zahl
* `ninteger`: Ordnung der Harmonischen als ganze Zahl
* `nodd`: Ordnung der Harmonischen als ungerade Zahl
* `Ps`: Leistung der Quelle (Dim.: Energie/Zeit, in SI: Watt, W)
* `s`: Longitudinale Auslenkung der schwingenden Teilchen bei `x` und `t` ([Longitudinal Waves](#Longitudinal Waves)) oder longitudinale Auslenkung der Luftteilchen bei `x` und `t` ([Sound Waves](#Sound Waves))
* `sm`: Amplitude der longitudinalen Auslenkung der schwingenden Teilchen ([Longitudinal Waves](#Longitudinal Waves)) oder Amplitude der longitudinalen Auslenkung der Luftteilchen ([Sound Waves](#Sound Waves))
* `t`: Zeit
* `T`: Spannkraft ([String Standing Waves](#String Standing Waves))
* `Tair`: Lufttemperatur ([Doppler Effect](#Doppler Effect)), ([Mach Number](#Mach Number)) & ([Sound Wave Harmonics](#Sound Wave Harmonics))
* `u`: Masse oder Strömungsgeschwindigkeit ([Mach Number](#Mach Number))
* `v`: Ausbreitungsgeschwindigkeit des Schalls im Medium ([Sound Waves](#Sound Waves)) oder Wellengeschwindigkeit ([Transverse Waves](#Transverse Waves)) & ([Longitudinal Waves](#Longitudinal Waves))
* `vr`: Geschwindigkeit des Empfängers relativ zum Medium
* `vs`: Geschwindigkeit der schwingenden Teilchen bei `x` und `t` ([Longitudinal Waves](#Longitudinal Waves)) oder Geschwindigkeit der Luftteilchen bei `x` und `t` ([Sound Waves](#Sound Waves)) oder Geschwindigkeit der Quelle relativ zum Medium ([Doppler Effect](#Doppler Effect))
* `vsair`: Ausbreitungsgeschwindigkeit des Schalls in der Luft als Funktion der Temperatur
* `vy`: Geschwindigkeit der schwingenden Teilchen bei `x` und `t` für Transversalwellen
* `x`: Position
* `y`: Transversale Auslenkung bei `x` und `t`

#### Transverse Waves

* Berechnung von `[f_Hz;λ_cm;v_cm/s;y_cm;vy_cm/s;ay_cm/s^2]` (Frequenz; Wellenlänge; Transversale Auslenkung bei `x` und `t`; Wellengeschwindigkeit; Geschwindigkeit und Beschleunigung der schwingenden Teilchen bei `x` und `t`) aus 5 bekannten Variablen:
```rpl
ym=6.37_cm  k=32.11_r/cm  x=0.03_cm  ω=7000_r/s  t=1_s φ=0_r
@ Expecting [ f=1 114.08460 164 Hz λ=0.19567 69015 cm v=218.00062 2859 cm/s y=2.66549 26430 5 cm vy=-40 498.52342 4 cm/s ay=-312 130 000. cm/s↑2 ]
'ROOT(ⒺTransverse Waves;[f;λ;v;y;vy;ay];[1_Hz;11_cm;1_cm/s;1_cm;1_cm/s;1_cm/s^2])'
```

#### Longitudinal Waves

* Berechnung von `[s_cm;λ_cm;f_Hz;v_m/s;vs_cm/s;as_cm/s^2]` (Frequenz; Wellenlänge; Transversale Auslenkung bei `x` und `t`; Wellengeschwindigkeit; Geschwindigkeit und Beschleunigung der schwingenden Teilchen bei `x` und `t`) aus 5 bekannten Variablen:
```rpl
sm=6.37_cm  k=32.11_r/cm  x=0.03_cm  ω=7000_r/s  t=1_s φ=0_r
@ Expecting [ s=5.78550 33462 8 cm λ=0.19567 69015 cm f=1 114.08460 164 Hz v=2.18000 62285 9 m/s vs=18 658.44850 13 cm/s as=-283 489 663.968 cm/s↑2 ]
'ROOT(ⒺLongitudinal Waves;[s;λ;f;v;vs;as];[1_cm;1_cm;1_Hz;1_m/s;1_cm/s;1_cm/s^2])'
```

#### Sound Waves

* **Beispiel 1**. Berechnung für einen unbekannten Stoff von `[v_m/s;f_Hz;I_W/m^2;s_cm;vs_cm/s;as_cm/s^2;Δpm_Pa;Δp_Pa;Ps_W;β_dB]` (Wellengeschwindigkeit; Frequenz; Schallintensität; longitudinale Auslenkung, Geschwindigkeit und Beschleunigung der schwingenden Teilchen bei `x` und `t`; Amplitude der Schalldruckschwankung um den Atmosphärendruck; Schalldruckschwankung; Leistung der Quelle; Schallpegel in dB) aus 9 bekannten Variablen:
```rpl
sm=10_cm  ω=6000_r/s  B=12500_kPa  ρ=65_kg/m^3   x=2_cm   t=0_s  r=10_m   k=13.6821_r/m  φ=2_r
@ Expecting [ v=438.52900 9654 m/s f=954.92965 8551 Hz I=5.13078 94129 5⁳⁹ W/m↑2 s=7.63005 85995 9 cm vs=-38 783.49400 98 cm/s as=-274 682 109.585 cm/s↑2 Δpm=17 102 631.3765 Pa Δp=11 054 996.6924 Pa Ps=6.44754 01307 3⁳¹² W β=217.10184 1899 dB ]
'ROOT(ⒺSound Waves;[v;f;I;s;vs;as;Δpm;Δp;Ps;β];[1_m/s;1_Hz;1_(W/(m^2));1_cm;1_cm/s;1_cm/s^2;1_Pa;1_Pa;1_W;1_dB])'
```
* **Beispiel 2**. Für eine Schallwelle, die sich in Luft bei einem Druck von 1 atm und einer Temperatur von 20 °C ausbreitet: Berechnung von `[v_m/s;f_Hz;I_W/m^2;s_cm;vs_cm/s;as_cm/s^2;Δpm_Pa;Δp_Pa;Ps_W;β_dB]` (Wellengeschwindigkeit; Frequenz; Schallintensität; Schallintensität; longitudinale Auslenkung, Geschwindigkeit und Beschleunigung der schwingenden Teilchen bei `x` und `t`; Amplitude der Schalldruckschwankung um den Atmosphärendruck; Schalldruckschwankung; Leistung der Quelle; Schallpegel in dB) aus 9 bekannten Variablen:
```rpl
sm=1e-5_m  ω=2 513.27412 287_r/s  B=141_kPa  ρ=1.29_kg/m^3   x=2_cm   t=0_s  r=5_m   k=7.59297 31808 8_r/m  φ=2_r
@ Expecting [ v=330.60902 2232 m/s f=400. Hz I=0.13469 58251 68 W/m↑2 s=8.35879 55288 8⁳⁻⁴ cm vs=-1.37956 85902 cm/s as=-5 279.87232 893 cm/s↑2 Δpm=10.71875 31947 Pa Δp=5.88366 19129 6 Pa Ps=42.31594 14818 W β=111.29354 1352 dB ]
'ROOT(ⒺSound Waves;[v;f;I;s;vs;as;Δpm;Δp;Ps;β];[1_m/s;1_Hz;1_(W/(m^2));1_cm;1_cm/s;1_cm/s^2;1_Pa;1_Pa;1_W;1_dB])'
```
#### Doppler Effect

Beim klassischen Doppler-Effekt wird angenommen, dass die Geschwindigkeiten von Beobachter und Quelle kleiner sind als die Schallgeschwindigkeit in der Luft. Die Geschwindigkeit des Empfängers relativ zur Luft `vr` wird zur Schallgeschwindigkeit in der Luft addiert, wenn sich der Empfänger auf die Quelle zubewegt, und subtrahiert, wenn er sich von der Quelle entfernt, unabhängig von der Bewegung der Quelle. Die Geschwindigkeit der Quelle relativ zur Luft `vs` wird von der Schallgeschwindigkeit in der Luft subtrahiert, wenn sich die Quelle auf den Empfänger zubewegt, und addiert, wenn sie sich vom Empfänger entfernt, unabhängig von der Bewegung des Empfängers.

* **Beispiel 1**. Ein Polizeiwagen mit einer Sirenenfrequenz von 1200 Hz fährt mit 180 km/h in dieselbe Richtung wie ein Lastwagen mit 90 km/h. Berechnung der vom Lkw-Fahrer gehörten Frequenz, wenn sich die Polizei hinter ihm befindet: `[vsair_(m/s);f_Hz]` (Ausbreitungsgeschwindigkeit der Schallwellen; Frequenz) aus 4 bekannten Variablen:
```rpl
Tair=20_°C  f0=1200_Hz  vr=-90_km/h  vs=180_km/h
@ Expecting [ vsair=343.23616 5602 m/s f=1 302.30661 671 Hz ]
'ROOT(ⒺDoppler Effect;[vsair;f];[1_(m/s);1_Hz])'
```

* **Beispiel 2**. Ein Polizeiwagen mit einer Sirenenfrequenz von 1200 Hz fährt mit 180 km/h in dieselbe Richtung wie ein Lastwagen mit 90 km/h. Berechnung der vom Lkw-Fahrer gehörten Frequenz, wenn sich die Polizei vor ihm befindet: `[vsair_(m/s);f_Hz]` (Ausbreitungsgeschwindigkeit der Schallwellen; Frequenz) aus 4 bekannten Variablen:
```rpl
Tair=20_°C  f0=1200_Hz  vr=90_km/h  vs=-180_km/h
@ Expecting [ vsair=343.23616 5602 m/s f=1 123.70996 713 Hz ]
'ROOT(ⒺDoppler Effect;[vsair;f];[1_(m/s);1_Hz])'
```

#### Mach Number

Bei einem Körper, der sich mit Überschallgeschwindigkeit bewegt, bildet der Verdichtungsstoß einen Kegel mit dem Öffnungswinkel `θcone` an seiner Spitze, wobei die Gegenkathete die vom Schall zurückgelegte Strecke und die Hypotenuse die vom Körper zurückgelegte Strecke ist. Die Mach-Zahl `M` ist das Verhältnis der Geschwindigkeit zur Schallgeschwindigkeit.

* Berechnung von `[vsair_(m/s);M;θcone_°]` (Ausbreitungsgeschwindigkeit der Schallwellen; Mach-Zahl; Öffnungswinkel an der Spitze des vom Überschall-Verdichtungsstoß gebildeten Kegels) aus 2 bekannten Variablen:
```rpl
Tair=-20_°C  u=2200_km/h
@ Expecting [ vsair=318.96061 3718 m/s M=1.91594 53701 4 θcone=31.46217 41236 ° ]
'ROOT(ⒺMach Number;[vsair;M;θcone];[1_(m/s);1;1_°])'
```

#### String Standing Waves

Eine an ihren Enden eingespannte oder freie Saite lässt als stehende Wellen nur diskrete Harmonische zu. Eine an beiden Enden eingespannte (oder freie) Saite lässt alle ganzzahligen Harmonischen zu. Eine an einem Ende eingespannte und am anderen Ende freie Saite lässt nur die ungeradzahligen Harmonischen zu.

* Berechnung von `[v_m/s;k_(r/m);ω_(r/s);Ts_N;y_m;ffixedfixed_Hz;ffixedfree_Hz]` (Ausbreitungsgeschwindigkeit der Wellen, Wellenzahl; Kreisfrequenz; Spannkraft; Frequenz der Harmonischen einer an beiden Enden eingespannten Saite; Frequenz der Harmonischen einer an einem Ende eingespannten und am anderen Ende freien Saite) aus 9 bekannten Variablen:
```rpl
λ=1.2_m  f=112_Hz  μ=1.8_(g/m)  L=0.6_m  ninteger=2  nodd=3  x=10_cm  t=5_s  ym=2_cm
@ Expecting [ v=134.4 m/s k=5.23598 77559 8 r/m ω=703.71675 4404 r/s Ts=32.51404 8 N y=0.01 m ffixedfixed=224. Hz ffixedfree=168. Hz ]
'ROOT(ⒺString Standing Waves;[v;k;ω;Ts;y;ffixedfixed;ffixedfree];[1_m/s;1_(r/m);1_(r/s);1_N;1_m;1_Hz;1_Hz])'
```

#### Sound Wave Harmonics

Ein an seinen Enden offenes oder geschlossenes Rohr lässt als stehende Schallwellen in der Luft im Rohr nur diskrete Harmonische zu. Ein an beiden Enden offenes (oder geschlossenes) Rohr lässt alle ganzzahligen Harmonischen zu. Ein an einem Ende offenes und am anderen Ende geschlossenes Rohr lässt nur die ungeradzahligen Harmonischen zu.

* Berechnung von `[v_m/s;k_(r/m);ω_(r/s);Tair_°C;s_m;fopenopen_Hz;fopenclose_Hz]` (Ausbreitungsgeschwindigkeit der Schallwellen; Wellenzahl; Kreisfrequenz, Temperatur; Frequenz der Harmonischen in einem an beiden Enden offenen Rohr; Frequenz der Harmonischen in einem an einem Ende offenen und am anderen Ende geschlossenen Rohr) aus 8 bekannten Variablen:
```rpl
λ=3_m f=110_Hz L=0.6_m ninteger=2 nodd=3 x=10_cm t=5_s sm=2e-6_m
@ Expecting [ vsair=330 m/s k=2.09439 51023 9 r/m ω=691.15038 379 r/s Tair=-2.17345 88932 4 °C s=4.15823 38163 6⁳⁻⁷ m fopenopen=550. Hz fopenclose=412.5 Hz ]
'ROOT(ⒺSound Wave Harmonics;[vsair;k;ω;Tair;s;fopenopen;fopenclose];[1_m/s;1_(r/m);1_(r/s);1_°C;1_m;1_Hz;1_Hz])'
```

#### Beat Acoustics

In der Akustik ist eine Schwebung ein Interferenzmuster zwischen zwei Tönen leicht unterschiedlicher Frequenz, das als periodische Schwankung der Amplitude wahrgenommen wird, deren Rate die Differenz der beiden Frequenzen ist. Die Summe zweier Sinuswellen der Amplitude eins lässt sich als Trägerwelle der Frequenz `favg` ausdrücken, deren Amplitude durch eine Hüllkurve der Frequenz `fbeat` moduliert wird.

* Berechnung von `[favg_Hz;fbeat_Hz;s_m]` (Mittlere Frequenz; Schwebungsfrequenz; Longitudinale Auslenkung) aus 4 bekannten Variablen:
```rpl
f1=400_Hz f2=402_Hz t=5_s sm=2e-6_m
@ Expecting [ favg=401 Hz fbeat=2 Hz s=0.00000 2 m ]
'ROOT(ⒺBeat Acoustics;[favg;fbeat;s];[1_Hz;1_Hz;1_m])'
```

#### Electromagnetic Waves

* Berechnung von `[f_Hz;k_(r/m);ω_(r/s);E_(N/C);B_T]` (Frequenz; Wellenzahl; Kreisfrequenz; Elektrisches und magnetisches Feld bei `s` und `t`) aus 5 bekannten Variablen:
```rpl
λ=500_nm  Em=5_N/C  x=1e-8_m  t=5e-13_s  φ=25_°
@ Expecting [ f=5.99584 916⁳¹⁴ Hz k=12 566 370.6144 r/m ω=3.76730 31346 2⁳¹⁵ r/s E=4.78368 41812 N/C B=1.59566 52856 2⁳⁻⁸ T ]
'ROOT(ⒺElectromagnetic Waves;[f;k;ω;E;B];[1_Hz;1_(r/m);1_(r/s);1_(N/C);1_T])'
```


## Relativity
Die 110 Variablen im Abschnitt Relativity sind:

* `α`: Doppler-Effekt des Lichts, Ankunftswinkel des Lichts im Ruhesystem
* `β`: Relativistisches Geschwindigkeitsverhältnis
* `βe`: Relativistisches Geschwindigkeitsverhältnis der Fluchtgeschwindigkeit
* `βp`: Relativistisches Geschwindigkeitsverhältnis der Fluggeschwindigkeit
* `βg`: Relativistisches Geschwindigkeitsverhältnis der Bodengeschwindigkeit
* `Δt`: Eigenzeitintervall ([Time Dilation](#Time Dilation)) oder Dauer der Weltumrundung auf der Breite `φ` ([Circumnavigating Airplanes](#Circumnavigating Airplanes))
* `Δtp`: Gedehntes Zeitintervall
* `ΔtpG`: Gravitativ gedehntes Zeitintervall
* `Δx`: Eigenlänge (Eigenabstand)
* `Δxp`: Kontrahierter Abstand
* `λ1`: Wellenlänge des Photons, gemessen vom Beobachter am Ort `R1`
* `λ2`: Wellenlänge des Photons, gemessen vom Beobachter am Ort `R2`
* `λ∞`: Wellenlänge des Photons, gemessen vom Beobachter im Unendlichen
* `γ`: Lorentz-Faktor
* `γ21`: Faktor der kombinierten Effekte der speziellen und allgemeinen Relativitätstheorie
* `γv1`: Lorentz-Faktor für die Geschwindigkeit `v1`
* `γv2`: Lorentz-Faktor für die Geschwindigkeit `v2`
* `γG`: Lorentz-Faktor der gravitativen Zeitdilatation
* `γG1`: Lorentz-Faktor der gravitativen Zeitdilatation in der Höhe `h1`
* `γG2`: Lorentz-Faktor der gravitativen Zeitdilatation in der Höhe `h2`
* `ω`: Winkelgeschwindigkeit der Planetenrotation (Dim.: Winkel/Zeit, in SI: r/s)
* `φ`: Geografische Breite (Dim.: Winkel)
* `θ` : Aberration des Lichts, Emissionswinkel im Ruhesystem
* `θp` : Aberration des Lichts, Emissionswinkel im bewegten System
* `ΔτWE`: Zeitdifferenz zwischen Flügen nach Westen und nach Osten
* `ΔτE`: Flugzeit in östlicher Richtung
* `ΔτW`: Flugzeit in westlicher Richtung
* `Δτg`: Änderung der verstrichenen Zeit durch die Bahngeschwindigkeit des Bodens
* `ΔτpE`: Änderung der verstrichenen Zeit durch Flughöhe und Geschwindigkeit des Flugzeugs in östlicher Richtung
* `ΔτpW`: Änderung der verstrichenen Zeit durch Flughöhe und Geschwindigkeit des Flugzeugs in westlicher Richtung
* `As`: Oberfläche eines Schwarzschild-Schwarzen-Lochs
* `ax`: x-Komponente der Beschleunigung
* `ay`: y-Komponente der Beschleunigung
* `az`: z-Komponente der Beschleunigung
* `apx`: Transformierte x-Komponente der im bewegten System beobachteten Beschleunigung
* `apy`: Transformierte y-Komponente der im bewegten System beobachteten Beschleunigung
* `apz`: Transformierte z-Komponente der im bewegten System beobachteten Beschleunigung
* `Bx`: x-Komponente des Magnetfelds (Dim.: Masse/(Zeit^2·Strom), in SI: Tesla, T)
* `By`: y-Komponente des Magnetfelds (Dim.: Masse/(Zeit^2·Strom), in SI: Tesla, T)
* `Bz`: z-Komponente des Magnetfelds (Dim.: Masse/(Zeit^2·Strom), in SI: Tesla, T)
* `Bp`: Betrag des Magnetfelds (Dim.: Masse/(Zeit^2·Strom), in SI: Tesla, T)
* `Bpx`: Transformierte x-Komponente des Magnetfelds (Dim.: Masse/(Zeit^2·Strom), in SI: Tesla, T)
* `Bpy`: Transformierte y-Komponente des Magnetfelds (Dim.: Masse/(Zeit^2·Strom), in SI: Tesla, T)
* `Bpz`: Transformierte z-Komponente des Magnetfelds (Dim.: Masse/(Zeit^2·Strom), in SI: Tesla, T)
* `E`: Gesamtenergie (Dim.: Kraft·Länge, in SI: Joule, J) oder Betrag des elektrischen Felds ([E & B Fields Transformation](#E & B Fields Transformation)) (Dim.: Kraft/Ladung, in SI: N/C=V/m)
* `Ep`: Transformierte Gesamtenergie (Dim.: Kraft·Länge, in SI: Joule, J)
* `E₀`: Der Ruhemasse zugeordnete Gesamtenergie (Dim.: Kraft·Länge, in SI: Joule, J)
* `Ex`: x-Komponente des elektrischen Felds (Dim.: Kraft/Ladung, in SI: N/C=V/m)
* `Ey`: y-Komponente des elektrischen Felds (Dim.: Kraft/Ladung, in SI: N/C=V/m)
* `Ez`: z-Komponente des elektrischen Felds (Dim.: Kraft/Ladung, in SI: N/C=V/m)
* `Epx`: Transformierte x-Komponente des elektrischen Felds (Dim.: Kraft/Ladung, in SI: N/C=V/m)
* `Epy`: Transformierte y-Komponente des elektrischen Felds (Dim.: Kraft/Ladung, in SI: N/C=V/m)
* `Epz`: Transformierte z-Komponente des elektrischen Felds (Dim.: Kraft/Ladung, in SI: N/C=V/m)
* `f`: Doppler-Effekt des Lichts, im Ruhesystem empfangene Frequenz (Dim.: 1/Zeit, in SI: Hertz, Hz)
* `fpr`: Doppler-Effekt des Lichts, im bewegten System ausgesandte Frequenz (Dim.: 1/Zeit, in SI: Hertz, Hz)
* `fs`: Wellenfrequenz der Quelle (Dim.: 1/Zeit, in SI: Hertz, Hz)
* `frl`: Relativistische longitudinale Doppler-Frequenz (Dim.: 1/Zeit, in SI: Hertz, Hz)
* `frt`: Relativistische transversale Doppler-Frequenz (Dim.: 1/Zeit, in SI: Hertz, Hz)
* `h1`: Höhe von Punkt 1
* `h2`: Höhe von Punkt 2
* `hp`: Flughöhe des Flugzeugs (Dim.: Länge)
* `K`: Kinetische Energie (Dim.: Kraft·Länge, in SI: Joule, J)
* `M`: Masse des Planeten
* `m0`: Ruhemasse
* `MGu`: Reduzierte Gravitationsmasse in geometrisierten Einheiten (Dim.: Länge)
* `Mxearth`: Massenfaktor als Vielfaches der Erdmasse
* `Mxsun`: Massenfaktor als Vielfaches der Sonnenmasse
* `MxSagA`: Massenfaktor als Vielfaches der Masse von Sagittarius A*
* `Pθ` = Relativistisches Beaming des Lichts, Winkelverteilung der Photonen im bewegten System bei einer isotropen und ruhenden Quelle
* `p`: Impuls (Dim.: Masse·Geschwindigkeit, in SI: kg·m/s)
* `px`: x-Komponente des Impulses (Dim.: Masse·Geschwindigkeit, in SI: kg·m/s)
* `py`: y-Komponente des Impulses (Dim.: Masse·Geschwindigkeit, in SI: kg·m/s)
* `pz`: z-Komponente des Impulses (Dim.: Masse·Geschwindigkeit, in SI: kg·m/s)
* `ppx`: Transformierte x-Komponente des Impulses (Dim.: Masse·Geschwindigkeit, in SI: kg·m/s)
* `ppy`: Transformierte y-Komponente des Impulses (Dim.: Masse·Geschwindigkeit, in SI: kg·m/s)
* `ppz`: Transformierte z-Komponente des Impulses (Dim.: Masse·Geschwindigkeit, in SI: kg·m/s)
* `PBH`: Verdampfungsleistung des Schwarzen Lochs (Dim.: Energie/Zeit, in SI: Watt, W)
* `R`: Radius des Planeten
* `R1`: Radius bis Punkt 1
* `R2`: Radius bis Punkt 2
* `Remp`: Radius, bei dem das Photon ausgesandt wird
* `rs`: Schwarzschild-Radius
* `rxearth`: Radiusfaktor als Vielfaches des Erdradius
* `SBH`: Entropie des Schwarzen Lochs (Dim.: Energie/Temperatur, in SI: J/K)
* `Tday`: Tageslänge
* `tev`: Verdampfungszeit eines Schwarzen Lochs
* `TH`: Temperatur des Schwarzen Lochs
* `tp`: Transformierte Zeitkoordinate im bewegten System
* `txyr`: Dauerfaktor als Vielfaches eines Jahres
* `ux`: x-Komponente der Geschwindigkeit
* `uy`: y-Komponente der Geschwindigkeit
* `uz`: z-Komponente der Geschwindigkeit
* `upx`: Transformierte x-Komponente der im bewegten System beobachteten Geschwindigkeit
* `upy`: Transformierte y-Komponente der im bewegten System beobachteten Geschwindigkeit
* `upz`: Transformierte z-Komponente der im bewegten System beobachteten Geschwindigkeit
* `v1`: Geschwindigkeit in der Höhe `h1`
* `v2`: Geschwindigkeit in der Höhe `h2`
* `vg`: Bahngeschwindigkeit des Bodens eines rotierenden Planeten
* `Vs`: Schwarzschild-Volumen eines Schwarzen Lochs
* `Vxsun`: Volumenfaktor als Vielfaches des Sonnenvolumens
* `x`: x-Koordinate im Ruhesystem
* `y`: y-Koordinate im Ruhesystem
* `z`: z-Koordinate im Ruhesystem
* `xp`: Transformierte x-Koordinate im bewegten System
* `yp`: Transformierte y-Koordinate im bewegten System
* `zp`: Transformierte z-Koordinate im bewegten System
* `v`: Geschwindigkeit entlang der x-Achse
* `ve`: Fluchtgeschwindigkeit in einem Gravitationsfeld
* `z`: Parameter der gravitativen Rotverschiebung
* `znl`: Newtonscher Grenzfall des Parameters der gravitativen Rotverschiebung

Die relativistischen Transformationen werden durch die reelle Konstante `v` parametrisiert, die eine auf die x-Richtung beschränkte Geschwindigkeit darstellt. Die jeweilige Umkehrtransformation wird dann durch das Negative dieser Geschwindigkeit parametrisiert.

#### Lorentz Transformation

Das gestrichene Bezugssystem `[xp yp zp]` bewegt sich mit der Geschwindigkeit `v` in positiver x-Richtung. Daher bleiben die y- und z-Koordinaten des Ruhesystems unverändert.

* Berechnung von `[β;γ;xp_m;tp_s;yp_m;zp_m]` (Relativistisches Geschwindigkeitsverhältnis; Lorentz-Faktor; Transformierte Zeit-, x-, y- und z-Koordinate im bewegten System) aus 5 bekannten Variablen:
```rpl
x=1_m  y=2_m  z=3_m  t=4_s  v=239 833 966.4_m/s
@ Expecting [ β=0.8 γ=1.66666 66666 7 xp=-1.59889 31076 7⁳⁹ m tp=6.66666 66622 2 s yp=2 m zp=3 m ]
'ROOT(ⒺLorentz Transformation;[β;γ;xp;tp;yp;zp];[1;1;1_m;1_s;1_m;1_m])'
```

#### Time Dilation

Die Dilatation rührt daher, dass der Lorentz-Faktor `γ` größer oder gleich eins ist und das Eigenzeitintervall mit diesem Faktor multipliziert wird.

* Berechnung von `[β;γ;Δtp_s]` (Relativistisches Geschwindigkeitsverhältnis; Lorentz-Faktor; Gedehntes Zeitintervall) aus 3 bekannten Variablen:
```rpl
Δt=4_s  v=239 833 966.4_m/s
@ Expecting [ β=0.8 γ=1.66666 66666 7 Δtp=6.66666 66666 7 s ]
'ROOT(ⒺTime Dilation;[β;γ;Δtp];[1;1;1_s])'
```

#### Space Contraction

Die Kontraktion rührt daher, dass der Lorentz-Faktor `γ` größer oder gleich eins ist und die Eigenlänge durch diesen Faktor geteilt wird.

* Berechnung von `[β;γ;Δxp_m]` (Relativistisches Geschwindigkeitsverhältnis; Lorentz-Faktor; Kontrahierter Abstand) aus 3 bekannten Variablen:
```rpl
Δx=2_m  v=284 802 835.1_m/s
@ Expecting [ β=0.95 γ=3.20256 30761 Δxp=0.62449 97998 4 m ]
'ROOT(ⒺSpace Contraction;[β;γ;Δxp];[1;1;1_m])'
```

#### Velocity Superposition

Diese Ausdrücke ersetzen die übliche galileische Addition der Geschwindigkeiten. Man kann prüfen, dass die Überlagerung mit `v = c` zu `upx = c` führt, daher ist es unmöglich, Geschwindigkeiten so zu überlagern, dass die Grenzgeschwindigkeit `c` überschritten wird. Auch wenn die Geschwindigkeit `v` auf die x-Richtung beschränkt ist, werden alle Komponenten der beobachteten Geschwindigkeit im bewegten System transformiert.

* **Beispiel 1** Berechnung von `[β;γ;upx_(m/s);upy_(m/s);upz_(m/s)]` (Relativistisches Geschwindigkeitsverhältnis; Lorentz-Faktor; transformierte x-, y- und z-Komponente der im bewegten System beobachteten Geschwindigkeit) aus 3 bekannten Variablen:
```rpl
v=296 794 533.42_m/s  ux=284 802 835.1_(m/s)  uy=200 000 000_(m/s)  uz=250 000 000_(m/s)
@ Expecting [ β=0.99 γ=7.08881 20500 8 upx=-201 541 148.235 m/s upy=474 175 999.317 m/s upz=592 719 999.146 m/s ]
'ROOT(ⒺVelocity Superposition;[β;γ;upx;upy;upz];[1;1;1_(m/s);1_(m/s);1_(m/s)])'
```
* **Beispiel 2** Erster Versuch, die Grenzgeschwindigkeit `c` zu überschreiten: Berechnung von `[upx_(m/s)]` (Relativistisches Geschwindigkeitsverhältnis; Lorentz-Faktor; transformierte x-, y- und z-Komponente der im bewegten System beobachteten Geschwindigkeit) aus 2 bekannten Variablen:
```rpl
v=299 792 458_m/s  ux=284 802 835.1_m/s
@ Expecting [ upx=-299 792 458. m/s ]
'ROOT(ⒺVelocity Superposition;[upx];[1_(m/s)])'
```
* **Beispiel 3** Zweiter Versuch, die Grenzgeschwindigkeit `c` zu überschreiten: Berechnung von `[upx_(m/s)]` (Relativistisches Geschwindigkeitsverhältnis; Lorentz-Faktor; transformierte x-, y- und z-Komponente der im bewegten System beobachteten Geschwindigkeit) aus 2 bekannten Variablen:
```rpl
ux=299 792 458_m/s  v=284 802 835.1_m/s
@ Expecting [ upx=299 792 458. m/s ]
'ROOT(ⒺVelocity Superposition;[upx];[1_(m/s)])'
```


#### Acceleration Superposition

Auch wenn die Geschwindigkeit `v` auf die x-Richtung beschränkt ist, werden alle Komponenten der beobachteten Beschleunigung im bewegten System transformiert.

* Berechnung von `[β;γ;apx_(m/s^2);apy_(m/s^2);apz_(m/s^2)]` (Relativistisches Geschwindigkeitsverhältnis; Lorentz-Faktor; Transformierte x-, y- und z-Komponente der im bewegten System beobachteten Beschleunigung) aus 3 bekannten Variablen:
```rpl
v=298 293 495.71_m/s  ax=100_(m/s^2)  ay=200_(m/s^2)  az=300_(m/s^2)  ux=284 802 835.1_(m/s)  uy=200 000 000_(m/s)  uz=250 000 000_(m/s)
@ Expecting [ β=0.995 γ=10.01252 34864 apx=607.03954 8234 m/s↑2 apy=4 700.07036 316 m/s↑2 apz=6 041.47314 191 m/s↑2 ]
'ROOT(ⒺAcceleration Superposition;[β;γ;apx;apy;apz];[1;1;1_(m/s^2);1_(m/s^2);1_(m/s^2)])'
```

#### E & B Fields Transformation

Auch wenn die Geschwindigkeit `v` auf die x-Richtung beschränkt ist, werden nur die transformierten `y`- und `z`-Komponenten der Felder B und E verändert. Man kann prüfen, dass die Verhältnisse `EDB = E/B = c` und `EpDBp = Ep/Bp = c` gleich bleiben.

* Berechnung von `[β;γ;Epx_(N/C);Epy_(N/C);Epz_(N/C);Bpx_T;Bpy_T;Bpz_T;E_(N/C);B_T;Ep_(N/C);Bp_T]` (Relativistisches Geschwindigkeitsverhältnis; Lorentz-Faktor; Transformierte x-, y- und z-Komponente des elektrischen und des magnetischen Felds; Betrag des elektrischen und des magnetischen Felds; Betrag des transformierten elektrischen und magnetischen Felds) aus 7 bekannten Variablen:
```rpl
v=298 293 495.71_m/s  Ex=100_(N/C)  Ey=200_(N/C)  Ez=300_(N/C)  Bx=50e-8_T  By=80e-8_T Bz=8.17135 28774 3⁳⁻⁷ T
@ Expecting [ β=0.995 γ=10.01252 34864 Epx=100 N/C Epy=-438.00926 8698 N/C Epz=5 393.09355 125 N/C Bpx=0.00000 05 T Bpy=1.79793 76526 3⁳⁻⁵ T Bpz=1.53534 77686 9⁳⁻⁶ T E=374.16573 8677 N/C B=1.24808 25607 6⁳⁻⁶ T Ep=5 411.77514 056 N/C Bp=1.80517 38781 8⁳⁻⁵ T EDB=299 792 458. m/s EpDBp=299 792 458. m/s ]
'ROOT(ⒺE & B Fields Transformation;[β;γ;Epx;Epy;Epz;Bpx;Bpy;Bpz;E;B;Ep;Bp;EDB;EpDBp];[1;1;1_(N/C);1_(N/C);1_(N/C);1_T;1_T;1_T;1_(N/C);1_T;1_(N/C);1_T;1;1])'
```

#### Longitudinal Doppler Effect

* Berechnung von `[β;frl]` (Relativistisches Geschwindigkeitsverhältnis; Transformierte longitudinale Doppler-Frequenz) aus 2 bekannten Variablen:
```rpl
v=298 293 495.71_m/s  fs=2e3_Hz
@ Expecting [ β=0.995 frl=100.12523 4864 Hz ]
'ROOT(ⒺLongitudinal Doppler Effect;[β;frl];[1;1_Hz])'
```

#### Transverse Doppler Effect

* Berechnung von `[β;γ;frt]` (Relativistisches Geschwindigkeitsverhältnis; Lorentz-Faktor; Transformierte transversale Doppler-Frequenz) aus 2 bekannten Variablen:
```rpl
v=298 293 495.71_m/s  fs=2e3_Hz
@ Expecting [ β=0.995 γ=10.01252 34864 frt=20 025.04697 29 Hz ]
'ROOT(ⒺTransverse Doppler Effect;[β;γ;frt];[1;1;1_Hz])'
```

#### Light Propagation

* Berechnung von `[β;γ;fp;θp;Pθ]` (Relativistisches Geschwindigkeitsverhältnis; Lorentz-Faktor; Transformierte Doppler-Frequenz; Emissionswinkel im bewegten System für die Aberration des Lichts; Winkelverteilung der Photonen im bewegten System bei einer isotropen und ruhenden Quelle) aus 4 bekannten Variablen:
```rpl
v=298 293 495.71_m/s  f=2e3_Hz  α=20_°  θ=10_°
@ Expecting [ β=0.995 γ=10.01252 34864 fpr=38 748.34889 98 Hz θp=120.44203 7302 ° Pθ=2.14021 57038 4 ]
'ROOT(ⒺLight Propagation;[β;γ;fpr;θp;Pθ];[1;1;1_Hz;1_°;1])'
```

#### Energy & Momentum

Die relativistische Gesamtenergie `E` und der Betrag des Impulses `p` bilden die Invariante `mo·c^2`, die in allen Bezugssystemen gleich bleibt. Die kinetische Energie `K` ist die Differenz zwischen der relativistischen Gesamtenergie `E` und der Ruheenergie `E₀ = mo·c^2`.

* Berechnung von `[β;γ;ppx_(kg*(m/s));ppy_(kg*(m/s));ppz_(kg*(m/s));Ep_J;E_J;K_J]` (Relativistisches Geschwindigkeitsverhältnis; Lorentz-Faktor; Transformierte x-, y- und z-Komponente des Impulses, transformierte Gesamtenergie; Gesamt- und kinetische Energie der bewegten Masse) aus 5 bekannten Variablen:
```rpl
v=299 192 873.084 m/s  px=10_(kg*(m/s))  py=20_(kg*(m/s))  pz=30_(kg*(m/s))  E=1.42176 77735 4e19_J
@ Expecting [ β=0.998 γ=15.81929 99292 ppx=-7.48730 91346 7⁳¹¹ kg·m/s ppy=20 kg·m/s ppz=30 kg·m/s Ep=2.24913 70834 6⁳²⁰ J E₀=8.98755 17873 9⁳¹⁷ J m0=10. kg p=4.73302 17960 1⁳¹⁰ kg·m/s K=1.33189 22556 7⁳¹⁹ J ]
'ROOT(ⒺEnergy & Momentum;[β;γ;ppx;ppy;ppz;Ep;E₀;m0;p;K];[1;1;1_(kg*(m/s));1_(kg*(m/s));1_(kg*(m/s));1_J;1_J;1_kg;1_(kg*(m/s));1_J])'
```

#### Ultrarelativistic Cases

* **Beispiel 1** Im Beschleuniger des LHC mit 27 km Umfang werden Protonen auf eine kinetische Energie von 6,8 TeV beschleunigt. Mit der Berechnung von `[E₀_J;γ;β;v_m/s;Δt_s;Δxp_m]` (Ruheenergie; Lorentz-Faktor; relativistisches Geschwindigkeitsverhältnis; Geschwindigkeit; Eigenzeit; kontrahierter Abstand) aus 4 bekannten Variablen lassen sich Geschwindigkeit, kontrahierter Abstand und Eigenzeit der Protonen ermitteln:
```rpl
K=6.8_TeV  m0='Ⓒmp'  Δx=27_km  Δtp='Δx/(299 792 455.147_m/s)'  Δtp=0.00009 00623 07_s
@ Expecting [ E₀=1.50327 76180 2⁳⁻¹⁰ J γ=7 248.36782 709 β=0.99999 99904 83 v=299 792 455.147 m/s Δt=1.24251 84420 6⁳⁻⁸ s Δxp=3.72497 65249 3 m ]
'ROOT(ⒺUltrarelativistic Cases;[E₀;γ;β;v;Δt;Δxp];[1_J;1;1;1_(m/s);1_s;1_m])'
```
* **Beispiel 2** Das „Oh-My-God“-Teilchen (vermutlich ein Proton) hatte eine kinetische Energie von 3,2e20 eV. Um mit der Berechnung von `[E₀_J;γ;β;v_m/s;Δt_s;Δxp_m]` (Ruheenergie; Lorentz-Faktor; relativistisches Geschwindigkeitsverhältnis; Geschwindigkeit; Eigenzeit; kontrahierter Abstand) aus 4 bekannten Variablen Geschwindigkeit, kontrahierten Abstand und Eigenzeit des Protons zu ermitteln, muss die Genauigkeit auf 32 Stellen und 28 signifikante Stellen eingestellt werden:
```rpl
Modes 'MyModes' STO
32 Precision 28 Sig @ Need high precision for this one
K=3.2e20_eV  m0='Ⓒmp'  Δx=100_km  Δtp='Δx/(299 792 457.99999 99999 99998 7113_m/s)'  Δtp=0.00033 35640 95198 15204 95755 781 s
781_s
@ Expecting [ E₀=1.50327 76180 2⁳⁻¹⁰ J γ=3.41052 60362 9⁳¹¹ β=1. v=299 792 458 m/s Δt=9.78042 95187 6⁳⁻¹⁶ s Δxp=2.93209 90057 2⁳⁻⁷ m ]
'ROOT(ⒺUltrarelativistic Cases;[E₀;γ;β;v;Δt;Δxp];[1_J;1;1;1_(m/s);1_s;1_m])'
ResetModes MyModes @ Restore initial state
```

#### Gravitational Time Dilation

* Berechnung von `[ve_m/s;βe;γG;ΔtpG_s]` (Fluchtgeschwindigkeit; Relativistisches Geschwindigkeitsverhältnis der Fluchtgeschwindigkeit; Lorentz-Faktor der gravitativen Zeitdilatation; Gravitativ gedehntes Zeitintervall) aus 3 bekannten Variablen:
```rpl
M=2.32e30_kg  r=6.96e3_m  Δt=1e6_s
@ Expecting [ ve=210 939 169.746 m/s βe=0.70361 73329 83 γG=1.40730 28724 7 ΔtpG=1 407 302.87247 s ]
'ROOT(ⒺGravitational Time Dilation;[ve;βe;γG;ΔtpG];[1_m/s;1;1;1_s])'
```

#### Gravitational Redshift

* Berechnung von `[rs_m;λ∞_nm;z;λ1_nm;zNL]` (Schwarzschild-Radius; Wellenlänge des Photons, gemessen vom Beobachter im Unendlichen; Gravitative Rotverschiebung; Wellenlänge des Photons, gemessen vom Beobachter am Ort `R1`) aus 7 bekannten Variablen:
```rpl
λe=550_nm  λ2=550_nm  M=2.32e30_kg  Remp=70_km  R2=50e6_km  R1=10e6_km  M=4.10227 55e30_kg
@ Expecting [ rs=6 092.83106 622 m λ∞=575.62138 4944 nm z=0.04658 43362 62 λ1=549.99986 5958 nm zNL=4.35202 21901 5⁳⁻² ]
'ROOT(ⒺGravitational Redshift;[rs;λ∞;z;λ1;zNL];[1_m;1_nm;1;1_nm;1])'
```

#### Circumnavigating Airplanes

Es wird angenommen, dass die Flugzeuge die Erde in derselben Höhe `h`, auf derselben Breite `φ` und während derselben in den Flugzeugen gemessenen Flugdauer `Δt` umrunden. Der Boden dreht sich mit dem Planeten mit der Kreisfrequenz `ω`. Die Schwarzschild-Metrik wird berücksichtigt. Die Rechnung müsste formal ein Integral der verstrichenen Eigenzeit entlang eines Wegs enthalten und wird hier in erster Ordnung der Geschwindigkeit genähert, da die Geschwindigkeiten des Flugzeugs `vp` und des Planetenbodens `vg` << `c` sind (langsame Flugzeuge über einem langsam rotierenden Planeten).

* **Beispiel 1** Berechnung für ein Standard-Strahlflugzeug (500_mph) von `[Δt_s;vg_m/s;βp;βg;MGu_m;Δτg_ns;ΔτpE_ns;ΔτpW_ns;ΔτE_ns;ΔτW_ns;ΔτWE_ns]` (Flugdauer der Weltumrundung auf der Breite `φ`; Bodengeschwindigkeit der rotierenden Erde auf der Breite `φ`; Geschwindigkeitsverhältnis des Flugzeugs; Geschwindigkeitsverhältnis des Bodens; reduzierte Gravitationsmasse in geometrisierten Einheiten; Änderung der verstrichenen Zeit durch die Bahngeschwindigkeit des Bodens; Änderung der verstrichenen Zeit durch Flughöhe und Geschwindigkeit des Flugzeugs in östlicher und westlicher Richtung; Flugzeit in östlicher und westlicher Richtung; Zeitdifferenz zwischen Flügen nach Westen und nach Osten) aus 6 bekannten Variablen:
```rpl
vp=500_mph  Tday=86400_s  R=6371_km  hp=1e4_m  M=5.972168e24_kg  φ=7_°
@ Expecting [ Δt=177 754.98724 2 s vg=459.85873 5513 m/s βp=7.45582 46558 7⁳⁻⁷ βg=1.53392 36303⁳⁻⁶ MGu=4.43502 76722 1⁳⁻³ m Δτg=177 754.98711 8 s ΔτpE=177 754.98711 8 s ΔτpW=177 754.98711 8 s ΔτE=-58.77919 8501 ns ΔτW=347.80567 188 ns ΔτWE=406.58487 0381 ns ]
'ROOT(ⒺCircumnavigating Airplanes;[Δt;vg;βp;βg;MGu;Δτg;ΔτpE;ΔτpW;ΔτE;ΔτW;ΔτWE];[1_s;1_m/s;1;1;1_m;1_s;1_s;1_s;1_ns;1_ns;1_ns])'
```
* **Beispiel 2** Berechnung für die Weltumrundung der Concorde mit Höchstgeschwindigkeit (Mach 2,04) in einer Flughöhe von 60000 Fuß von `[Δt_s;vg_m/s;βp;βg;MGu_m;Δτg_ns;ΔτpE_ns;ΔτpW_ns;ΔτE_ns;ΔτW_ns;ΔτWE_ns]` (Flugdauer der Weltumrundung auf der Breite `φ`; Bodengeschwindigkeit der rotierenden Erde auf der Breite `φ`; Geschwindigkeitsverhältnis des Flugzeugs; Geschwindigkeitsverhältnis des Bodens; reduzierte Gravitationsmasse in geometrisierten Einheiten; Änderung der verstrichenen Zeit durch die Bahngeschwindigkeit des Bodens; Änderung der verstrichenen Zeit durch Flughöhe und Geschwindigkeit des Flugzeugs in östlicher und westlicher Richtung; Flugzeit in östlicher und westlicher Richtung; Zeitdifferenz zwischen Flügen nach Westen und nach Osten) aus 6 bekannten Variablen:
```rpl
vp=605.27777 77777 77777 77777_m/s  Tday=86400_s  R=6371e3_m  hp=18288_m  M=5.972168e24_kg  φ=12_°
@ Expecting [ Δt=64 689.99803 66 s vg=453.18771 1296 m/s βp=2.01898 93428 8⁳⁻⁶ βg=1.51167 14887 4⁳⁻⁶ MGu=4.43502 76722 1⁳⁻³ m Δτg=64 689.99799 14 s ΔτpE=64 689.99799 12 s ΔτpW=64 689.99799 16 s ΔτE=-200.38946 8271 ns ΔτW=194.48457 0936 ns ΔτWE=394.87403 9207 ns ]
'ROOT(ⒺCircumnavigating Airplanes;[Δt;vg;βp;βg;MGu;Δτg;ΔτpE;ΔτpW;ΔτE;ΔτW;ΔτWE];[1_s;1_m/s;1;1;1_m;1_s;1_s;1_s;1_ns;1_ns;1_ns])'
```

#### Clocks at different heights

Es wird angenommen, dass die beiden Uhren gegenüber dem Boden auf der Breite `φ` ruhen und sich mit dem Planeten mit der Kreisfrequenz `ω` drehen. Die Uhren befinden sich in ihren jeweiligen Höhen `h1` und `h2`, etwa am Fuß und auf dem Gipfel eines Bergs. Der Einfachheit halber wird für den Planeten eine kugelsymmetrische Verteilung angenommen. Die Schwarzschild-Metrik wird berücksichtigt. Die Rechnung müsste formal ein Integral der verstrichenen Eigenzeit entlang eines Wegs enthalten und wird hier in erster Ordnung der Geschwindigkeit genähert, da die Bahngeschwindigkeiten in den Höhen `h1` und `h2` << `c` sind (langsam rotierender Planet). Folglich wird die Rate der Zeitdilatation je Meter Höhe berechnet.

* **Beispiel 1a)** (Erde): Berechnung von `[ω_r/s;v1_m/s;v2_m/s;MGu_m;γv1;γv2;γG1;γG2;γ21]` (Winkelgeschwindigkeit der Planetenrotation; Geschwindigkeit in den Höhen `h1` und `h2` auf der Breite `φ`; reduzierte Gravitationsmasse in geometrisierten Einheiten; Lorentz-Faktor für die Geschwindigkeiten `v1` und `v2`; Lorentz-Faktor der gravitativen Zeitdilatation in den Höhen `h1` und `h2`; Faktor der kombinierten Effekte der speziellen und allgemeinen Relativitätstheorie) aus 6 bekannten Variablen (`h2 > h1` wählen):
```rpl
Tday=86400_s  R=6371e3_m  h1=0_m  h2=2000_m  M=5.972168e24_kg  φ=15_°
@ Expecting [ ω=7.27220 52166 4⁳⁻⁵ r/s v1=447.52521 416 m/s v2=447.66570 2376 m/s MGu=4.43502 76722 1⁳⁻³ m γv1=1. γv2=1. γG1=1.00000 00007 γG2=1.00000 00007 γ21=1. ]
'ROOT(ⒺClocks at different heights;[ω;v1;v2;MGu;γv1;γv2;γG1;γG2;γ21];[1_r/s;1_m/s;1_m/s;1_m;1;1;1;1;1])'
@ Save result for later use
```
* **Folgerung** Prüfung der Gültigkeit einer bekannten NÄHERUNG, die gilt, wenn `Δh/R < 0.1%` => Korrekturen der speziellen Relativitätstheorie sind vernachlässigbar, also `ABS(γv1/γv2-1) < 0.1%` => `γ21=γG1/γG2`. Dann lautet das NÄHERUNGSERGEBNIS `γG1/γG2 ≈ 1 + gloc*Δh/Ⓒc^2` mit `gloc=ⒸG*M/R^2`. Diese Beziehungen werden in 3 Schritten genau geprüft, mit der abschließenden FOLGERUNG:

* **Beispiel 1b)** Die Voraussetzungen und ihre unmittelbare Folge lauten:
```rpl
Δh='ABS((h2_m)-(h1_m))'  gloc='ⒸG*(M_kg)/((R_m)+(h1_m))^2'  approx1='ABS(γG1/γG2-1)'  approx2='gloc*Δh/Ⓒc^2'
"1a) Prerequisite conditions:"
"(Δh_m)/((R_m)+(h1_m)) < 0.1/100  AND  ABS(γv1/γv2-1) < 0.1/100"
'(Δh_m)/((R_m)+(h1_m)) < 0.1/100  AND  ABS(γv1/γv2-1) < 0.1/100'
@ Expecting True
@ Save result for later use
```
* **Beispiel 1c)** EVAL => True, dann lässt sich die NÄHERUNG prüfen (EVAL => True) durch:
```rpl
"1b) APPROXIMATION check:"
"→NUM(ABS(approx1/approx2-1)) < 0.1/100"
'→NUM(ABS(approx1/approx2-1)) < 0.1/100'
@ Expecting True
@ Save result for later use
```
* **Beispiel 1d)** Die wichtige FOLGERUNG ist, dass der folgende Wert die RATE DER ZEITDILATATION je Meter Höhe infolge eines Gravitationsfelds `gloc` in der Höhe `h1` ist:
```rpl
"=> Rate of t Dilation /m - vert :"
"ABS(γ21-1)/Δh≈gloc/Ⓒc^2="
@ Expecting 1.09265 01350 9⁳⁻¹⁶ m⁻¹
'→NUM(gloc/Ⓒc^2)'
@ Save result for later use
```
* **Beispiel 2a)** (Erde, Mount Everest): Dieser Berg hat eine Höhe von 3660_m gegenüber dem umgebenden Gelände, das auf einer Höhe von 5200_m liegt. Berechnung von `[ω_r/s;v1_m/s;v2_m/s;MGu_m;γv1;γv2;γG1;γG2;γ21]` (Winkelgeschwindigkeit der Planetenrotation; Geschwindigkeit in den Höhen `h1` und `h2` auf der Breite `φ`; reduzierte Gravitationsmasse in geometrisierten Einheiten; Lorentz-Faktor für die Geschwindigkeiten `v1` und `v2`; Lorentz-Faktor der gravitativen Zeitdilatation in den Höhen `h1` und `h2`; Faktor der kombinierten Effekte der speziellen und allgemeinen Relativitätstheorie) aus 6 bekannten Variablen (24 Stellen Genauigkeit beibehalten und `h2 > h1` wählen):
```rpl
Tday=86400_s  R=6371e3_m  h1=5200_m  h2=8860_m  M=5.972168e24_kg  φ=15_°
@ Expecting [ ω=7.27220 52166 4⁳⁻⁵ r/s v1=447.89048 3523 m/s v2=448.14757 6959 m/s MGu=4.43502 76722 1⁳⁻³ m γv1=1. γv2=1. γG1=1.00000 00007 γG2=1.00000 00007 γ21=1. ]
'ROOT(ⒺClocks at different heights;[ω;v1;v2;MGu;γv1;γv2;γG1;γG2;γ21];[1_r/s;1_m/s;1_m/s;1_m;1;1;1;1;1])'
@ Save result for later use
```
* **Folgerung** Prüfung der Gültigkeit einer bekannten NÄHERUNG, die gilt, wenn `Δh/R < 0.1%` => Korrekturen der speziellen Relativitätstheorie sind vernachlässigbar, also `ABS(γv1/γv2-1) < 0.1%` => `γ21=γG1/γG2`. Dann lautet das NÄHERUNGSERGEBNIS `γG1/γG2 ≈ 1 + gloc*Δh/Ⓒc^2` mit `gloc=ⒸG*M/R^2`. Diese Beziehungen werden in 3 Schritten genau geprüft, mit der abschließenden FOLGERUNG:
* **2b)** Die Voraussetzungen und ihre unmittelbare Folge lauten:
```rpl
Δh='ABS((h2_m)-(h1_m))'  gloc='ⒸG*(M_kg)/((R_m)+(h1_m))^2'  approx1='ABS(γG1/γG2-1)'  approx2='gloc*Δh/Ⓒc^2'
"2a) Prerequisite CONDITIONS:"
"(Δh_m)/((R_m)+(h1_m)) < 0.1/100  AND  ABS(γv1/γv2-1) < 0.1/100"
'(Δh_m)/((R_m)+(h1_m)) < 0.1/100  AND  ABS(γv1/γv2-1) < 0.1/100'
@ Expecting True
@ Save result for later use
```
* **Beispiel 2c)** EVAL => True, dann lässt sich die NÄHERUNG prüfen (EVAL => True) durch:
```rpl
"1b) APPROXIMATION check:"
"→NUM(ABS(approx1/approx2-1)) < 0.1/100"
'→NUM(ABS(approx1/approx2-1)) < 0.1/100'
@ Expecting True
@ Save result for later use
```
* **Beispiel 2d)** Die wichtige FOLGERUNG ist, dass der folgende Wert die RATE DER ZEITDILATATION je Meter Höhe infolge eines Gravitationsfelds `gloc` in der Höhe `h1` ist:
```rpl
"=> Rate of t Dilation /m - vert :"
"ABS(γ21-1)/Δh≈gloc/Ⓒc^2="
'→NUM(gloc/Ⓒc^2)'
@ Expecting 1.09086 86778 4⁳⁻¹⁶ m⁻¹
```

#### B H Schwarzschild Geometry

* Für Sagittarius A*, das supermassereiche Schwarze Loch im galaktischen Zentrum der Milchstraße: Berechnung von `[rs_m;ve_(m/s);Vs_(m^3);Vxsun;rxearth;Mxsun;Mxearth]` (Schwarzschild-Radius; Fluchtgeschwindigkeit; Schwarzschild-Volumen; Faktor als Vielfaches des Sonnenvolumens, des Erdradius, der Sonnenmasse und der Erdmasse) aus 3 bekannten Variablen (24 Stellen Genauigkeit beibehalten):
```rpl
M=8.54e36_kg  r=12e9_m  V=8.54105 09309e30_m^3
@ Expecting [ rs=1.26838 81739 7⁳¹⁰ m ve=299 792 458. m/s Vs=8.54761 91182 1⁳³⁰ m↑3 Vxsun=6 048.90292 557 rxearth=1 883.53476 691 Mxsun=4 294 694.49334 Mxearth=1.42996 64711 4⁳¹² ]
'ROOT(ⒺB H Schwarzschild Geometry;[rs;ve;Vs;Vxsun;rxearth;Mxsun;Mxearth];[1_m;1_(m/s);1_(m^3);1;1;1;1])'
```

#### B H Thermodynamics

* **Beispiel 1** Für M31*, das supermassereiche Schwarze Loch im galaktischen Zentrum der Andromedagalaxie: Berechnung von `[rs_m;As_(m^2);TH_K;PBH_W;SBH_(J/K);tev_s;Mxsun;MxSagA;Mxearth;txyr]` (Schwarzschild-Radius; Schwarzschild-Oberfläche; Temperatur des Schwarzen Lochs; Verdampfungsleistung des Schwarzen Lochs; Entropie des Schwarzen Lochs; Verdampfungszeit; Faktor als Vielfaches der Sonnenmasse, der Masse von Sagittarius A* und der Erdmasse; Faktor als Vielfaches eines Jahres) aus 2 bekannten Variablen (24 Stellen Genauigkeit beibehalten):
```rpl
M=1.708e45_kg  t=4.18902 53989e119_s
@ Expecting [ rs=2.53677 63479 3⁳¹⁸ m As=8.08675 38442 8⁳³⁷ m↑2 TH=7.18325 91955 2⁳⁻²³ K PBH=1.22087 75567 7⁳⁻⁵⁸ W SBH=1.06850 79039 3⁳⁸⁴ J/K tev=4.19117 60841 4⁳¹¹⁹ s Mxsun=8.58938 89866 7⁳¹⁴ MxSagA=200 000 000. Mxearth=2.85993 29422 7⁳²⁰ txyr=1.32742 20469 6⁳¹¹² ]
'ROOT(ⒺB H Thermodynamics;[rs;As;TH;PBH;SBH;tev;Mxsun;MxSagA;Mxearth;txyr];[1_m;1_(m^2);1_K;1_W;1_(J/K);1_s;1;1;1;1])'
```
* **Beispiel 2** Für ein sehr kleines Schwarzes Loch mit der Masse 1000_kg: Berechnung von `[rs_m;As_(m^2);TH_K;PBH_W;SBH_(J/K);tev_s;Mxsun;MxSagA;Mxearth;txyr]` (Schwarzschild-Radius; Schwarzschild-Oberfläche; Temperatur des Schwarzen Lochs; Verdampfungsleistung des Schwarzen Lochs; Entropie des Schwarzen Lochs; Verdampfungszeit; Faktor als Vielfaches der Sonnenmasse, der Masse von Sagittarius A* und der Erdmasse; Faktor als Vielfaches eines Jahres) aus 2 bekannten Variablen (24 Stellen Genauigkeit beibehalten):
```rpl
M=1000_kg  t=8.40716 15834 7⁳⁻⁸ s
@ Expecting [ rs=1.48523 20538 2⁳⁻²⁴ m As=2.77203 36055 6⁳⁻⁴⁷ m↑2 TH=1.22690 06705 9⁳²⁰ K PBH=3.56162 21447 8⁳²⁶ W SBH=0.36627 05548 53 J/K tev=8.41147 78997⁳⁻⁸ s Mxsun=5.02891 62685 4⁳⁻²⁸ MxSagA=1.17096 01873 5⁳⁻³⁴ Mxearth=1.67443 38069 5⁳⁻²² txyr=2.66406 87452 4⁳⁻¹⁵ ]
'ROOT(ⒺB H Thermodynamics;[rs;As;TH;PBH;SBH;tev;Mxsun;MxSagA;Mxearth;txyr];[1_m;1_(m^2);1_K;1_W;1_(J/K);1_s;1;1;1;1])'
```

## Modern Physics

Die 43 Variablen im Abschnitt Modern Physics sind:

* `β`: Relativistisches Geschwindigkeitsverhältnis
* `φ`: Austrittsarbeit des Stoffs ([Photoelectric Effect](#Photoelectric Effect)) (Dim.: Ladung·Spannung, in SI: eV) oder Winkel des gestreuten Elektrons ([Compton Scattering](#Compton Scattering))
* `θ`: Ablenkwinkel des gestreuten Photons ([Photoelectric Effect](#Photoelectric Effect)) & ([Compton Scattering](#Compton Scattering)) oder Winkel zwischen einfallendem Photon und Netzebene ([DeBroglie Wave](#DeBroglie Wave))
* `γ`: Relativistischer Lorentz-Faktor
* `%rFr12`: Relative Änderung in % zwischen den von `f1` bis `f2` integrierten Verteilungsanteilen
* `%rFr34`: Relative Änderung in % zwischen den von `f3` bis `f4` integrierten Verteilungsanteilen
* `λ`: Wellenlänge des einfallenden Photons ([Compton Scattering](#Compton Scattering))
* `λp`: Wellenlänge des gestreuten Photons
* `A`: Fläche oder Gesamtaktivität ([Radioactivity](#Radioactivity)) (Dim.: Anzahl der Zerfälle/Zeit, in SI: Becquerel, Bq)
* `d`: Netzebenenabstand
* `En`: Elektronenenergie im Niveau `n` (Dim.: Ladung·Spannung, in SI: eV)
* `Enp`: Elektronenenergie im Niveau `np` (Dim.: Ladung·Spannung, in SI: eV)
* `ebfafb`: Ausstrahlung im Bereich `fa` bis `fb` (Dim.: Energie/Zeit·Fläche, in SI: W/m^2)
* `eb`: Gesamte Ausstrahlung über das ganze Planck-Spektrum (Dim.: Energie/Zeit·Fläche, in SI: W/m^2)
* `Eph`: Energie des einfallenden Photons (Dim.: Ladung·Spannung; in SI: eV)
* `Epph`: Energie des gestreuten Photons (Dim.: Ladung·Spannung; in SI: eV)
* `f`: Frequenz des Photons (Dim.: 1/Zeit, in SI: Hertz, Hz)
* `f0`: Grenzfrequenz (Dim.: 1/Zeit, in SI: Hertz, Hz)
* `f1`: Untere Integrationsgrenze der Frequenz (Dim.: 1/Zeit, in SI: Hertz, Hz)
* `f2`: Obere Integrationsgrenze der Frequenz (Dim.: 1/Zeit, in SI: Hertz, Hz)
* `f3`: Untere Integrationsgrenze der Frequenz (Dim.: 1/Zeit, in SI: Hertz, Hz)
* `f4`: Obere Integrationsgrenze der Frequenz (Dim.: 1/Zeit, in SI: Hertz, Hz)
* `fa`: Untere Integrationsgrenze der Frequenz (Dim.: 1/Zeit, in SI: Hertz, Hz)
* `fb`: Obere Integrationsgrenze der Frequenz (Dim.: 1/Zeit, in SI: Hertz, Hz)
* `fpeak`: Frequenz maximaler Ausstrahlung der Planck-Verteilung (Dim.: 1/Zeit, in SI: Hertz, Hz)
* `Frfafb`: Anteil der gesamten Ausstrahlung im Bereich `fa` bis `fb`
* `Frfafb`: Anteil der Planck-Ausstrahlung im Bereich `fa` bis `fb`
* `FrPl12`: Anteil der Planck-Ausstrahlung im Bereich `f1` bis `f2`
* `FrWn12`: Anteil der Wien-Ausstrahlung im Bereich `f1` bis `f2`
* `FrRJ12`: Anteil der Rayleigh-Jeans-Ausstrahlung im Bereich `f1` bis `f2`
* `FrPl34`: Anteil der Planck-Ausstrahlung im Bereich `f3` bis `f4`
* `FrWn34`: Anteil der Wien-Ausstrahlung im Bereich `f3` bis `f4`
* `FrRJ34`: Anteil der Rayleigh-Jeans-Ausstrahlung im Bereich `f3` bis `f4`
* `K`: Kinetische Energie des gestreuten Elektrons (Dim.: Ladung·Spannung; in SI: eV)
* `Kmax`: Maximale kinetische Energie des Photoelektrons ([Photoelectric Effect](#Photoelectric Effect)) (Dim.: Ladung·Spannung; in SI: eV)
* `p`: Impuls (Dim.: Masse·Geschwindigkeit, in SI: kg·m/s)
* `m`: Masse
* `q`: Wärmestrom (Dim.: Energie/Zeit, in SI: Watt, W)
* `r`: Radius der Elektronenbahn im Niveau `n`
* `T`: Temperatur
* `V0`: Gegenspannung (Bremsspannung) (Dim.: Energie/Ladung, in SI: Volt,V)
* `v`: Geschwindigkeit des emittierten Elektrons
* `vmax`: Maximale Geschwindigkeit des herausgelösten Photoelektrons

#### Planck & Wien Comparison

In diesem Abschnitt werden zwei Vergleiche zwischen der Planckschen und der Wienschen Spektralverteilung angestellt. Letztere beruht auf einem unvollständigen thermodynamischen Argument und ist eine Näherung des wahren Planckschen Gesetzes, das die spektrale Verteilung des von einem schwarzen Körper ausgesandten Lichts beschreibt. Die Wahl der Temperatur `T` bestimmt die Frequenzbereiche für die Integration zwischen `f1` und `f2` oder zwischen `f3` und `f4`. Es ist zu ermitteln, in welchem Frequenzintervall sich beide Verteilungen deutlich unterscheiden oder übereinstimmen. Die asymptotische Übereinstimmung bei großen Frequenzen ist im Bild deutlich zu erkennen. Der Benutzer kann den einen oder anderen Vergleichsanteil wählen (indem er ihn in `Frfafb` einsetzt), um die zugehörige Ausstrahlung `ebfafb` und den Wärmestrom `q` des schwarzen Körpers zu berechnen. Oder man wählt für die Plancksche Verteilung beliebige andere Werte für `fa` und `fb` und berechnet die zugehörigen `FrPlab`, `ebfafb` und `q`.

![Planck & Wien Comparison](img/Planck_and_Wien_Distributions.bmp)

* Berechnung von `[fpeak_THz;f1_THz;f2_THz;FrPl12;FrWn12;%rFr12;f3_THz;f4_THz;FrPl34;FrWn34;%rFr34;FrPlab;eb_(W/m^2);ebfafb_(W/m^2);q_W]` (Frequenz maximaler Ausstrahlung der Planck-Verteilung; Untere und obere Integrationsgrenze der Frequenz; Anteile der Planck- und Wien-Ausstrahlung im Bereich `f1` bis `f2`; Relative Änderung in % zwischen den von `f3` bis `f4` integrierten Verteilungsanteilen; Untere und obere Integrationsgrenze der Frequenz; Anteile der Planck- und Wien-Ausstrahlung im Bereich `fa` bis `fb`; Gesamte Ausstrahlung über das ganze Planck-Spektrum; Ausstrahlung im Bereich `fa` bis `fb`; Wärmestrom) aus 5 bekannten Variablen:
```rpl
T=1273.15_K  A=100_cm^2  fa=7.48475 43283 5⁳¹³ Hz  fb=3.18337 69964 2⁳¹⁴ Hz  Frfafb=0.64388 90934 2
@ Expecting [ fpeak=74.84754 32835 THz f1=106.11256 6547 THz f2=238.75327 4732 THz FrPl12=0.38336 04816 94 FrWn12=0.38088 77248 71 %rFr12=0.64502 13155 81 f3=0.26528 14163 69 THz f4=66.32035 40922 THz FrPl34=0.28402 76245 74 FrWn34=0.22398 47200 01 %rFr34=21.13981 15457 FrPlab=0.64388 90934 2 eb=148 980.70811 W/m↑2 ebfafb=95 927.05308 19 W/m↑2 q=959.27053 0819 W ]
'ROOT(ⒺPlanck & Wien Comparison;[fpeak;f1;f2;FrPl12;FrWn12;%rFr12;f3;f4;FrPl34;FrWn34;%rFr34;FrPlab;eb;ebfafb;q];[1_THz;1_THz;1_THz;1;1;1;1_THz;1_THz;1;1;1;1;1_(W/m^2);1_(W/m^2);1_W])'
```

#### Planck & Rayleigh‐Jeans Comparison

#### Planck & Rayleigh-Jeans Comparison

In diesem Abschnitt werden zwei Vergleiche zwischen der Planckschen und der Rayleigh-Jeans-Spektralverteilung angestellt. Letztere beruht auf dem Gleichverteilungssatz und ist eine Näherung des wahren Planckschen Gesetzes, das die spektrale Verteilung des von einem schwarzen Körper ausgesandten Lichts beschreibt. Die Wahl der Temperatur `T` bestimmt die Frequenzbereiche für die Integration zwischen `f1` und `f2` oder zwischen `f3` und `f4`. Es ist zu ermitteln, in welchem Frequenzintervall beide Verteilungen übereinstimmen oder sich erheblich unterscheiden, was zu einer Divergenz führt, die als Ultraviolett-Katastrophe bezeichnet wird und unphysikalischen Anteilen größer als eins entspricht. Die asymptotische Übereinstimmung bei kleinen Frequenzen ist im Bild deutlich zu erkennen. Der Benutzer kann den einen oder anderen Vergleichsanteil wählen (indem er ihn in `Frfafb` einsetzt), um die zugehörige Ausstrahlung `ebfafb` und den Wärmestrom `q` des schwarzen Körpers zu berechnen. Oder man wählt für die Plancksche Verteilung beliebige andere Werte für `fa` und `fb` und berechnet die zugehörigen `FrPlab`, `ebfafb` und `q`.

![Planck & Rayleigh-Jeans Comparison](img/Planck_and_Rayleigh-Jeans_Distributions.bmp)

* Berechnung von `[fpeak_THz;f1_THz;f2_THz;FrPl12;FrRJ12;%rFr12;f3_THz;f4_THz;FrPl34;FrRJ34;%rFr34;FrPlab;eb_(W/m^2);ebfafb_(W/m^2);q_W]` (Frequenz maximaler Ausstrahlung der Planck-Verteilung; Untere und obere Integrationsgrenze der Frequenz; Anteile der Planck- und Rayleigh-Jeans-Ausstrahlung im Bereich `f1` bis `f2`; Relative Änderung in % zwischen den von `f3` bis `f4` integrierten Verteilungsanteilen; Untere und obere Integrationsgrenze der Frequenz; Anteile der Planck- und Rayleigh-Jeans-Ausstrahlung im Bereich `fa` bis `fb`; Gesamte Ausstrahlung über das ganze Planck-Spektrum; Ausstrahlung im Bereich `fa` bis `fb`; Wärmestrom) aus 5 bekannten Variablen:
```rpl
T=1273.15_K  A=100_cm^2  fa=2.65281 41636 9⁳¹⁰ Hz  fb=7.48475 43283 5⁳¹³ Hz  Frfafb=0.35399 34269 15
@ Expecting [ fpeak=74.84754 32835 THz f1=45.09784 07827 THz f2=98.15412 40564 THz FrPl12=0.41306 62386 78 FrRJ12=2.34783 01416 5 %rFr12=468.39071 3596 f3=2.65281 41636 9⁳⁻² THz f4=1.32640 70818 4 THz FrPl34=6.29668 51249 6⁳⁻⁶ FrRJ34=6.41618 75792 7⁳⁻⁶ %rFr34=1.89786 29538 3 FrPlab=0.35399 34269 15 eb=148 980.70811 W/m↑2 ebfafb=52 738.19140 8 W/m↑2 q=527.38191 408 W ]
'ROOT(ⒺPlanck & Rayleigh‐Jeans Comparison;[fpeak;f1;f2;FrPl12;FrRJ12;%rFr12;f3;f4;FrPl34;FrRJ34;%rFr34;FrPlab;eb;ebfafb;q];[1_THz;1_THz;1_THz;1;1;1;1_THz;1_THz;1;1;1;1;1_(W/m^2);1_(W/m^2);1_W])'
```

#### Photoelectric Effect

Einstein erklärte den photoelektrischen Effekt mit der Energiequantisierung der elektromagnetischen Welle. Das Photoelektron wird nur emittiert, wenn die Energie `E` des einfallenden Photons größer oder gleich der Austrittsarbeit `φ` des Materials ist. Eine einfache Energiebilanzgleichung bestimmt die maximale kinetische Energie `Kmax` des Photoelektrons.

* Berechnung von `[f_THz;Eph_eV;f0_THz;λ0_nm;Kmax_eV;Vo_V;vmax_m/s]` (Frequenz, Photonenenergie; Grenzfrequenz; Grenzwellenlänge; Maximale kinetische Energie des Photoelektrons; Gegenspannung (Bremsspannung); Maximale Geschwindigkeit des Photoelektrons) aus 2 bekannten Variablen:
```rpl
φ=4.01_eV  λ=207_nm
@ Expecting [ f=1 448.27274 396 THz Eph=5.98957 22016 1 eV f0=969.61410 7285 THz λ0=309.18739 2951 nm Kmax=1.97957 22016 1 eV Vo=1.97957 30615 6 V vmax=834 471.41457 5 m/s ]
'ROOT(ⒺPhotoelectric Effect;[f;Eph;f0;λ0;Kmax;Vo;vmax];[1_THz;1_eV;1_THz;1_nm;1_eV;1_V;1_m/s])'
```

#### Compton Scattering

Bei der Compton-Streuung bleiben beim Stoß des einfallenden Photons mit dem Elektron sowohl Energie als auch Impuls erhalten, was unterstreicht, dass das Photon fortan als Teilchen betrachtet werden muss. Wird ein Photon hoher Frequenz `f` (bzw. Energie `E = hf`) durch Wechselwirkung mit einem Elektron gestreut, nimmt die Energie des unter dem Winkel `θ` gestreuten Photons ab und damit seine Wellenlänge `λp` zu. Die kinetische Energie des gestreuten Elektrons `Kmax` ist relativistisch.

![Compton Scattering_BW](img/Compton_Scattering_BW.bmp)

* Berechnung von `[λp_nm;K_eV;γ;β;v_m/s;Eph_eV;Epph_eV;p_(kg*m/s);φ_°]` (Wellenlänge des gestreuten Photons; Kinetische Energie des gestreuten Elektrons; Lorentz-Faktor; Geschwindigkeit des gestreuten Elektrons; Energie des einfallenden und des gestreuten Photons; Impuls des gestreuten Elektrons; Streuwinkel des Elektrons) aus 2 bekannten Variablen:
```rpl
θ=40_°  λ=0.024_nm
@ Expecting [ λp=2.45676 48762 3⁳⁻² nm K=1 193.63352 749 eV γ=1.00233 58835 6 β=6.82308 49980 3⁳⁻² v=20 455 094.227 m/s Eph=51 660.06023 89 eV Epph=50 466.42671 14 eV p=1.86768 55511 5⁳⁻²³ kg·m/s φ=68.16075 25239 ° ]
'ROOT(ⒺCompton Scattering;[λp;K;γ;β;v;Eph;Epph;p;φ];[1_nm;1_eV;1;1;1_m/s;1_eV;1_eV;1_(kg*m/s);1_°])'
```

#### De Broglie Wave

Auf allen Skalen, auf denen Messungen möglich waren, zeigt Materie Wellenverhalten (z. B. Young-Interferenz bei Protonen, sogar bei Molekülen). Genauer gesagt kann ein Neutronenstrahl genau wie ein Lichtstrahl oder eine Wasserwelle gebeugt werden, wie es bei der Bragg-Beugung der Fall ist. Hier ist die Interferenz konstruktiv, wenn die Phasendifferenz zwischen den unter dem Winkel `θ` an verschiedenen Netzebenen reflektierten Materiewellen ein Vielfaches von 2π ist, was folgende Bedingung ergibt: `2·d·SINθ = n·λ` mit ganzzahligem `n`, wobei `θ` zwischen der Bahn der reflektierten Wellen und der Netzebene gemessen wird.

* Berechnung von `[λ_nm;K_eV;v_m/s;d_nm]` (De-Broglie-Wellenlänge des gestreuten Photons; Kinetische Energie des gestreuten Elektrons; Geschwindigkeit des gestreuten Elektrons; Abstand benachbarter Netzebenen) aus 3 bekannten Variablen:
```rpl
θ=40_°  p=1e-23_kg*m/s m=Ⓒme n=2
@ Expecting [ λ=0.06626 07015 nm K=342.58664 2473 eV v=10 977 691.0426 m/s d=0.10308 33521 08 nm ]
'ROOT(ⒺDe Broglie Wave;[λ;K;v;d];[1_nm;1_eV;1_m/s;1_nm])'
```

#### Bohr Atomic Model

Da das Wasserstoffatom ein gebundenes System aus dem Proton des Kerns und dem Elektron in einem Niveau `n` ist, wird die Bindungsenergie mit einem negativen Ausdruck berechnet, wobei der Wert 0 einem freien Elektron bzw. einem Niveau n entspricht, das gegen unendlich geht. Ein Übergang mit positiver Energiedifferenz entspricht der Emission eines Photons (Endniveau `np` > Anfangsniveau `n`), eine negative Differenz der Absorption eines Photons.

* **Beispiel 1** Im Fall einer Emission: Berechnung von `[Enp_eV;En_eV;r_m;f_THz;Eph_eV;λ_nm;r_m]` (Energie des atomaren Endniveaus `np`; Energie des atomaren Anfangsniveaus `n`; Radius des atomaren Anfangsniveaus `n`; Frequenz, Energie und Wellenlänge des emittierten Photons) aus 3 bekannten Variablen:
```rpl
np=2  n=1  Z=1
@ Expecting [ Enp=-3.40142 18031 3 eV En=-13.60568 72125 eV r=5.29177 21054 4⁳⁻¹¹ m f=2 467.38147 018 THz Eph=10.20426 54094 eV λ=121.50227 3411 nm ]
'ROOT(ⒺBohr Atomic Model;[Enp;En;r;f;Eph;λ];[1_eV;1_eV;1_m;1_THz;1_eV;1_nm])'
```
* **Beispiel 2** Im Fall einer Absorption: Berechnung von `[Enp_eV;En_eV;r_m;f_THz;Eph_eV;λ_nm]` (Energie des atomaren Endniveaus `np`; Energie des atomaren Anfangsniveaus `n`; Radius des atomaren Anfangsniveaus n; Frequenz, Energie und Wellenlänge des absorbierten Photons) aus 3 bekannten Variablen (Hinweis: statt `n→∞` kann man `n=9.99999E999999` wählen):
```rpl
np=2  n=9.99999E999999  Z=1
@ Expecting [ Enp=-3.40142 18031 3 eV En=-1.36057 14423 9⁳⁻¹⁹⁹⁹⁹⁹⁹ eV r=5.29176 15219⁳¹⁹⁹⁹⁹⁸⁹ m f=-822.46049 0061 THz Eph=-3.40142 18031 3 eV λ=-364.50682 0234 nm ]
'ROOT(ⒺBohr Atomic Model;[Enp;En;r;f;Eph;λ];[1_eV;1_eV;1_m;1_THz;1_eV;1_nm])'
```

## Nuclear Physics
Die 52 Variablen im Abschnitt Nuclear Physics sind:

* `λ`: Zerfallskonstante (Radioactivity) (Dim.: 1/Zeit, in SI: s^-1)
* `Δm`: Massendefekt
* `A`: Gesamtaktivität zum Zeitpunkt `t` ([Radioactivity](#Radioactivity)) (Dim.: Anzahl der Zerfälle/Zeit, in SI: Becquerel, Bq) oder Massenzahl ([Nuclear Physics](#Nuclear Physics))
* `abdaughter`: Häufigkeit des Tochternuklids
* `abparent`: Häufigkeit des Mutter-Radionuklids
* `abtot`: Gesamthäufigkeit des Nuklids
* `AY1`: Massenzahl des ersten bei einer Spaltung entstehenden Nuklids `Y1`
* `AY2`: Massenzahl des zweiten bei einer Spaltung entstehenden Nuklids `Y2`
* `AXα`: Massenzahl des Radionuklids `X`, das einem α-Zerfall unterliegt
* `AYα`: Massenzahl des Tochternuklids `Y` aus dem α-Zerfall
* `AXβ⊖`: Massenzahl des Radionuklids `X`, das einem β⊖-Zerfall unterliegt
* `AYβ⊖`: Massenzahl des Tochternuklids `Y` aus dem β⊖-Zerfall
* `AXβ⊕`: Massenzahl des Radionuklids `X`, das einem β⊕-Zerfall unterliegt
* `AYβ⊕`: Massenzahl des Tochternuklids `Y` aus dem β⊕-Zerfall
* `Aa`: Massenzahl des einfallenden Nuklids oder Teilchens `a`
* `Ab`: Massenzahl des entstehenden Nuklids oder Teilchens `b`
* `AX`: Massenzahl des reagierenden Nuklids `X`
* `AY`: Massenzahl des entstehenden Nuklids `Y`
* `A0`: Anfängliche Gesamtaktivität (Dim.: Anzahl der Zerfälle/Zeit, in SI: Becquerel, Bq)
* `EB`: Kernbindungsenergie (Dim.: Ladung·Spannung, in SI: MeV)
* `EBse`: Semiempirische Kernbindungsenergie (Dim.: Ladung·Spannung, in SI: MeV)
* `K`: Kinetische Energie des emittierten `α`-Teilchens (Dim.: Ladung·Spannung, in SI: MeV)
* `Kmax`: Maximale kinetische Energie des Elektrons ([β⊖ Decay](#β⊖ Decay)) oder des Positrons ([β⊕ Decay](#β⊕ Decay)) (Dim.: Ladung·Spannung, in SI: MeV)
* `ΔKtot`: Änderung der gesamten kinetischen Energie (Dim.: Ladung·Spannung, in SI: MeV)
* `ma`: Masse des einfallenden Nuklids oder Teilchens `a` (in SI: u)
* `mb`: Masse des austretenden Nuklids oder Teilchens `b` (in SI: u)
* `mX`: Masse des reagierenden neutralen Atoms `X` (in SI: u)
* `mY`: Masse des entstehenden neutralen Atoms `X` (in SI: u)
* `MW`: Molmasse (Dim.: Masse/Mol, in SI: g/Mol)
* `N`: Anzahl der Nuklide zum Zeitpunkt `t` ([Radioactivity](#Radioactivity)) oder Neutronenzahl ([Nuclear Physics](#Nuclear Physics))
* `nn`: Anzahl der bei einer Spaltreaktion freigesetzten Neutronen
* `N0`: Anfängliche Anzahl der Nuklide
* `Q`: Reaktionsenergie einer Kernreaktion (Dim.: Ladung·Spannung, in SI: MeV)
* `Qα`: Reaktionsenergie eines α-Zerfalls (Dim.: Ladung·Spannung, in SI: MeV)
* `Qβ⊖`: Reaktionsenergie eines β⊖-Zerfalls (Dim.: Ladung·Spannung, in SI: MeV)
* `Qβ⊕`: Reaktionsenergie eines β⊕-Zerfalls (Dim.: Ladung·Spannung, in SI: MeV)
* `R`: Radius des Kerns mit `A` Nukleonen
* `t`: Alter des zerfallenden Nuklids
* `Thl`: Halbwertszeit des Radionuklids (Dim.: Zeit)
* `Z`: Protonenzahl
* `ZXα`: Protonenzahl des Radionuklids `X`, das einem α-Zerfall unterliegt
* `ZYα`: Protonenzahl des Tochternuklids `Y` aus dem α-Zerfall
* `ZY1`: Protonenzahl des ersten bei einer Spaltung entstehenden Nuklids `Y1`
* `ZY2`: Protonenzahl des zweiten bei einer Spaltung entstehenden Nuklids `Y2`
* `ZXβ⊖`: Protonenzahl des Radionuklids `X`, das einem β⊖-Zerfall unterliegt
* `ZYβ⊖`: Protonenzahl des Tochternuklids `Y` aus dem β⊖-Zerfall
* `ZXβ⊕`: Protonenzahl des Radionuklids `X`, das einem β⊕-Zerfall unterliegt
* `ZYβ⊕`: Protonenzahl des Tochternuklids `Y` aus dem β⊕-Zerfall
* `Za`: Protonenzahl des einfallenden Nuklids oder Ladung des einfallenden Teilchens `a`
* `Zb`: Protonenzahl des einfallenden Nuklids oder Ladung des entstehenden Teilchens `b`
* `ZX`: Protonenzahl des reagierenden Nuklids `X`
* `ZY`: Protonenzahl des entstehenden Nuklids `Y`

Bei allen Kernreaktionen, einschließlich Kernzerfällen, gilt Ladungserhaltung `Zp = Z` und Erhaltung der Massenzahl `Mp = M` (gleiche Anzahl von Nukleonen). Daher müssen den einfallenden Teilchen `a` und `b` die Zahlen `A` und `Z` zugeordnet werden, ob es sich etwa um Gammaphotonen oder Neutrinos (`A = 0`, `Z = 0`), Positronen (`A = 0`, `Z = +1`) oder andere handelt. Die Reaktionsenergie `Q` wird stets mit der Masse-Energie-Äquivalenz über den Massendefekt `Δm` zwischen Ausgangs- und Endprodukten berechnet. So sind spontane Zerfälle und Spaltungen stets exotherm, `Q > 0`, während manche Kernreaktionen auch endotherm sein können, `Q < 0` (wie die Nukleosynthese schwerer Elemente). Die Massendifferenz sollte mit mindestens 9 signifikanten Stellen berechnet werden, da die Massen der Ausgangs- und Endprodukte von gleicher Größenordnung sein können.

#### Radioactivity

* **Beispiel 1** Für eine Probe von 1 g Radium: Berechnung von `[Thl_s;abtot;N0;A0_Bq;N;A_Bq]` (Halbwertszeit des Radionuklids; Gesamthäufigkeit; anfängliche Anzahl der Nuklide; anfängliche Gesamtaktivität; Endanzahl der Nuklide zum Zeitpunkt `t`; Gesamtaktivität am Ende zum Zeitpunkt `t`) aus 6 bekannten Variablen:
```rpl
m=1_g  MW=226_(g/mol)  λ=1.37364 03205 5⁳⁻¹¹_s^-1  abparent=1  abdaughter=1  t=400_yr
@ Expecting [ Thl=5.04606 02400 1⁳¹⁰ s abtot=1 N0=2.66466 40531⁳²¹ A0=3.66028 99840 5⁳¹⁰ Bq N=2.24047 19403 2⁳²¹ A=3.07760 25942 9⁳¹⁰ Bq ]
'ROOT(ⒺRadioactivity;[Thl;abtot;N0;A0;N;A];[1_s;1;1;1_Bq;1;1_Bq])'
```
* **Beispiel 2** Für die C14-Datierung (im Atmosphärenkohlenstoff vorhanden) einer 10-g-Kohlenstoffprobe mit einer Aktivität von 30 Zerfällen/min: Berechnung von `[λ_s^-1;abtot;N0;A0_Bq;t_yr]` (Zerfallskonstante; Gesamthäufigkeit; anfängliche Anzahl der Nuklide; anfängliche Gesamtaktivität; Endanzahl der Nuklide zum Zeitpunkt `t`; Alter der Probe) aus 6 bekannten Variablen:
```rpl
m=10_g  MW=12.01_(g/mol)  Thl=5730_yr  abparent=0.989  abdaughter=1.3e-12  A=30_min^-1
@ Expecting [ λ=3.83332 95627⁳⁻¹² s⁻¹ abtot=1.2857⁳⁻¹² N0=6.44684 96046 1⁳¹¹ A0=2.47128 99175 6 Bq t=13 209.16426 31 yr ]
'ROOT(ⒺRadioactivity;[λ;abtot;N0;A0;t];[1_s^-1;1;1;1_Bq;1_yr])'
```

#### Radius & Binding Energy

* **Beispiel 1** Für C12: Berechnung von `[A;R_m;V_m^3;EB_MeV;EBse_MeV]` (Massenzahl des Nuklids; Radius und Volumen des Kerns; Bindungsenergie; semiempirische Bindungsenergie) aus 3 bekannten Variablen:
```rpl
N=6  Z=6  mX=12_u
@ Expecting [ A=12 R=2.74731 41821 3⁳⁻¹⁵ m V=8.68587 53686 5⁳⁻⁴⁴ m↑3 EB=92.16169 75587 MeV EBse=89.61225 87145 MeV ]
'ROOT(ⒺRadius & Binding Energy;[A;R;V;EB;EBse];[1;1_m;1_m^3;1_MeV;1_MeV])'
```
* **Beispiel 2** Für U238: Berechnung von `[A;R_m;V_m^3;EB_MeV;EBse_MeV]` (Massenzahl des Nuklids; Radius und Volumen des Kerns; Bindungsenergie; semiempirische Bindungsenergie) aus 3 bekannten Variablen:
```rpl
N=92  Z=146  mX=238.0507847_u
@ Expecting [ A=238 R=7.43658 53216 9⁳⁻¹⁵ m V=1.72269 86147 8⁳⁻⁴² m↑3 EB=1 759.44468 491 MeV EBse=346.41011 9506 MeV ]
'ROOT(ⒺRadius & Binding Energy;[A;R;V;EB;EBse];[1;1_m;1_m^3;1_MeV;1_MeV])'
```

#### α Decay

* **Beispiel 1** Für den α-Zerfall von U238 in Th234: Berechnung von `[N;Δm_u;Qα_MeV;Kα_MeV;γ;β;AYα;ZYα]` (Neutronenzahl von U238; Massendefekt; Nettoenergiebilanz; kinetische Energie des α-Teilchens; Lorentz-Faktor; relativistisches Geschwindigkeitsverhältnis; Massenzahl und Protonenzahl des Tochternuklids) aus 6 bekannten Variablen:
```rpl
A=238  Z=92  AXα=238  ZXα=92  mX=238.0507847_u  mY=234.0436014_u
@ Expecting [ N=146 Δm=0.00458 00458 7 u Qα=4.26628 38693 5 MeV Kα=4.19573 64506 9 MeV γ=1.00112 53451 3 β=4.74014 42424 1⁳⁻² AYα=234 ZYα=90 ]
'ROOT(Ⓔα Decay;[N;Δm;Qα;Kα;γ;β;AYα;ZYα];[1;1_u;1_MeV;1_MeV;1;1;1;1])'
```
* **Beispiel 2** Für den α-Zerfall von Pu239 in U235: Berechnung von `[N;Δm_u;Qα_MeV;Kα_MeV;γ;β;AYα;ZYα]` (Neutronenzahl von Pu239; Massendefekt; Nettoenergiebilanz; kinetische Energie des α-Teilchens; Lorentz-Faktor; relativistisches Geschwindigkeitsverhältnis; Massenzahl und Protonenzahl des Tochternuklids) aus 6 bekannten Variablen:
```rpl
A=239  Z=94  AXα=239  ZXα=94  mX=239.052157_u  mY=235.043924_u
@ Expecting[ [ N=145 Δm=0.0064 u Qα=5.9614 MeV Kα=5.86324 MeV γ=1.00157 β=0.05684 AYα=235 ZYα=92 ]
'ROOT(Ⓔα Decay;[N;Δm;Qα;Kα;γ;β;AYα;ZYα];[1;1_u;1_MeV;1_MeV;1;1;1;1])'
```

#### β⊖ Decay

Die Reaktion des β⊖-Zerfalls hat 3 Produkte: das Tochternuklid, ein Elektron und ein Antineutrino mit vernachlässigbarer Masse. Wegen ihrer geringen Massen verteilt sich die resultierende kinetische Energie im Wesentlichen auf die beiden letzten Teilchen. Da das Energiespektrum des Antineutrinos kontinuierlich ist und sehr klein sein kann, kann die Reaktionsenergie daher die maximale kinetische Energie `Kmax` des emittierten Elektrons sein.

* **Beispiel 1** Für den β⊖-Zerfall von Th234 in Pa234: Berechnung von `[N;Δm_u;Qβ⊖_MeV;Kmax_MeV;γmax;βmax;AYβ⊖;ZYβ⊖]` (Neutronenzahl von Th234; Massendefekt; Reaktionsenergie; maximale kinetische Energie des Elektrons; maximaler Lorentz-Faktor; maximales relativistisches Geschwindigkeitsverhältnis; Massenzahl und Protonenzahl des Tochternuklids) aus 6 bekannten Variablen:
```rpl
A=234  Z=90  AXβ⊖=234  ZXβ⊖=90  mX=234.0436014_u  mY=234.0433085_u
@ Expecting [ N=144 Δm=0.00029 29 u Qβ⊖=0.27283 45044 57 MeV Kmax=0.27283 45044 57 MeV γmax=1.53392 40376 3 βmax=0.75828 53739 86 AYβ⊖=234 ZYβ⊖=91 ]
'ROOT(Ⓔβ⊖ Decay;[N;Δm;Qβ⊖;Kmax;γmax;βmax;AYβ⊖;ZYβ⊖];[1;1_u;1_MeV;1_MeV;1;1;1;1])'
```
* **Beispiel 2** Für den β⊖-Zerfall von C14 in N14: Berechnung von `[N;Δm_u;Qβ⊖_MeV;Kmax_MeV;γmax;βmax;AYβ⊖;ZYβ⊖]` (Neutronenzahl von C14; Massendefekt; Reaktionsenergie; maximale kinetische Energie des Elektrons; maximaler Lorentz-Faktor; maximales relativistisches Geschwindigkeitsverhältnis; Massenzahl und Protonenzahl des Tochternuklids) aus 6 bekannten Variablen:
```rpl
A=14  Z=6  AXβ⊖=14  ZXβ⊖=6  mX=14.0032419884_u  mY=14.00307400443_u
@ Expecting [ N=8 Δm=0.00016 79839 7 u Qβ⊖=0.15647 60096 MeV Kmax=0.15647 60096 MeV γmax=1.30621 60447 9 βmax=0.64335 24392 36 AYβ⊖=14 ZYβ⊖=7 ]
'ROOT(Ⓔβ⊖ Decay;[N;Δm;Qβ⊖;Kmax;γmax;βmax;AYβ⊖;ZYβ⊖];[1;1_u;1_MeV;1_MeV;1;1;1;1])'
```

#### β⊕ Decay

Die Reaktion des β⊕-Zerfalls hat 3 Produkte: das Tochternuklid, ein Positron und ein Neutrino mit vernachlässigbarer Masse. Wegen ihrer geringen Massen verteilt sich die resultierende kinetische Energie im Wesentlichen auf die beiden letzten Teilchen. Da das Energiespektrum des Neutrinos kontinuierlich ist und sehr klein sein kann, kann die Reaktionsenergie daher die maximale kinetische Energie `Kmax` des emittierten Positrons sein.

* Für den β⊕-Zerfall von K40 (in Bananen enthalten) in Ar40: Berechnung von `[N;Δm_u;Qβ⊕_MeV;Kmax_MeV;γmax;βmax;AYβ⊕;ZYβ⊕]` (Neutronenzahl von K40; Massendefekt; Reaktionsenergie; maximale kinetische Energie des Elektrons; maximaler Lorentz-Faktor; maximales relativistisches Geschwindigkeitsverhältnis; Massenzahl und Protonenzahl des Tochternuklids) aus 6 bekannten Variablen:
```rpl
A=40  Z=19  AXβ⊕=40  ZXβ⊕=19  mX=39.963998166_u  mY=39.9623831237_u
@ Expecting [ N=21 Δm=5.17882 48191 5⁳⁻⁴ u Qβ⊕=0.48240 42687 62 MeV Kmax=0.48240 42687 62 MeV γmax=1.94404 20135 3 βmax=0.85755 50653 48 AYβ⊕=40 ZYβ⊕=18 ]
'ROOT(Ⓔβ⊕ Decay;[N;Δm;Qβ⊕;Kmax;γmax;βmax;AYβ⊕;ZYβ⊕];[1;1_u;1_MeV;1_MeV;1;1;1;1])'
```

#### General Nuclear Reaction

* **Beispiel 1** Für die Kernreaktion α + N14 → O17 + p (dargestellt als a + X → Y + b): Berechnung von `[N;Δm_u;Q_MeV;ΔKtot_MeV;AY;ZY]` (Neutronenzahl von N14; Massendefekt; Reaktionsenergie; Änderung der gesamten kinetischen Energie; Massenzahl und Protonenzahl des Tochternuklids) aus 12 bekannten Variablen (Hinweis: Um `Z` auszugleichen, werden α und p hier durch die neutralen Atome He4 und H1 ersetzt):
```rpl
A=14  Z=7  AX=14  ZX=7  Aa=4  Ab=1  Za=2  Zb=1  mX=14.00307400443_u  mY=16.99913175650_u  ma=4.00260325413_u  mb=1.00782503223_u
@ Expecting [ N=7 Δm=-0.00127 95301 7 u Q=-1.19187 42911 2 MeV ΔKtot=-1.19187 42911 2 MeV AY=17 ZY=8 ]
'ROOT(ⒺGeneral Nuclear Reaction;[N;Δm;Q;ΔKtot;AY;ZY];[1;1_u;1_MeV;1_MeV;1;1])'
```
* **Beispiel 2** Für die Kernreaktion α + Al27 → P30 + n (dargestellt als a + X → Y + b): Berechnung von `[N;Δm_u;Q_MeV;ΔKtot_MeV;AY;ZY]` (Neutronenzahl von Al27; Massendefekt; Reaktionsenergie; Änderung der gesamten kinetischen Energie; Massenzahl und Protonenzahl des Tochternuklids) aus 12 bekannten Variablen (Hinweis: Um `Z` auszugleichen, wird α durch das neutrale Atom He4 ersetzt):
```rpl
A=27  Z=13  AX=27  ZX=13  Aa=4  Ab=1  Za=2  Zb=0  mX=14.00307400443_u  mY=16.99913175650_u  ma='ⒸmHe'  mb='Ⓒmn'
@ Expecting [ N=14 Δm=-2.11941 39960 6⁳⁻³ u Q=-1.97422 07830 5 MeV ΔKtot=-1.97422 07830 5 MeV AY=30 ZY=15 ]
'ROOT(ⒺGeneral Nuclear Reaction;[N;Δm;Q;ΔKtot;AY;ZY];[1;1_u;1_MeV;1_MeV;1;1])'
```
* **Beispiel 3** Für die Kernfusionsreaktion D2 + Li6 → He4 + He4 (dargestellt als a + X → Y + b): Berechnung von `[N;Δm_u;Q_MeV;ΔKtot_MeV;AY;ZY]` (Neutronenzahl von Li6; Massendefekt; Reaktionsenergie; Änderung der gesamten kinetischen Energie; Massenzahl und Protonenzahl eines der Tochternuklide) aus 12 bekannten Variablen:
```rpl
A=6  Z=3  AX=6  ZX=3  Aa=2  Ab=4  Za=1  Zb=2  mX=6.0151228874_u  mY=4.00260325413_u  ma=2.01410177812_u  mb='ⒸmHe'
@ Expecting [ N=3 Δm=0.02401 81572 6 u Q=22.37276 21509 MeV ΔKtot=22.37276 21509 MeV AY=4 ZY=2 ]
'ROOT(ⒺGeneral Nuclear Reaction;[N;Δm;Q;ΔKtot;AY;ZY];[1;1_u;1_MeV;1_MeV;1;1])'
```

#### Fission Reaction

* **Beispiel 1** Für die Spaltreaktion n + U235 → Xe140 + Sr94 + 2n (dargestellt als n + X → Y1 + Y2 + `nn`*n, wobei `nn` die Anzahl der freigesetzten Neutronen ist): Berechnung von `[N;Δm_u;Q_MeV;ΔKtot_MeV;AY1;ZY1]` (Neutronenzahl von U235; Massendefekt; Reaktionsenergie; Änderung der gesamten kinetischen Energie; Massenzahl und Protonenzahl eines der beiden Spaltprodukte, Xe140) aus 10 bekannten Variablen:
```rpl
A=235  Z=92  AX=235  ZX=92  AY2=94  ZY2=38  mX=235.043924_u  mY1=139.9216458_u  mY2=93.915361_u  nn=2
@ Expecting [ N=143 Δm=0.19825 22839 44 u Q=184.67075 332 MeV ΔKtot=184.67075 332 MeV AY1=140 ZY1=54 ]
'ROOT(ⒺFission Reaction;[N;Δm;Q;ΔKtot;AY1;ZY1];[1;1_u;1_MeV;1_MeV;1;1])'
```
* **Beispiel 2** Für die Spaltreaktion n + Pu239 → Xe134 + Zr103 + 3n (dargestellt als n + X → Y1 + Y2 + `nn`*n, wobei `nn` die Anzahl der freigesetzten Neutronen ist): Berechnung von `[N;Δm_u;Q_MeV;ΔKtot_MeV;AY1;ZY1]` (Neutronenzahl von Pu239; Massendefekt; Reaktionsenergie; Änderung der gesamten kinetischen Energie; Massenzahl und Protonenzahl eines der beiden Spaltprodukte, Xe134) aus 10 bekannten Variablen:
```rpl
A=239  Z=94  AX=239  ZX=94  AY2=103  ZY2=40  mX=239.052157_u  mY1=133.90539466_u  mY2=102.926597_u  nn=3
@ Expecting [ N=145 Δm=0.20283 55078 88 u Q=188.93999 7545 MeV ΔKtot=188.93999 7545 MeV AY1=134 ZY1=54 ]
'ROOT(ⒺFission Reaction;[N;Δm;Q;ΔKtot;AY1;ZY1];[1;1_u;1_MeV;1_MeV;1;1])'
```


## Finance

Der Abschnitt `Finance` enthält Gleichungen zur Berechnung des Zeitwerts des Geldes (TVM).
Zu den Variablen im Abschnitt Finance gehören:

* `n`: Die Anzahl der Zinsperioden. Ein Darlehen über 30 Jahre mit
       monatlichen Zahlungen hat zum Beispiel 360 Zinsperioden.
* `I%Yr`: Zinssatz pro Jahr in Prozent
* `PYr`: Zahlungen pro Jahr.
* `Pmt`: Der Betrag der periodischen Zahlung.
* `PV`: Der Barwert einer Reihe künftiger Zahlungsströme
        oder der anfängliche Zahlungsstrom.
* `FV`: Der Endwert, also der letzte Zahlungsstrom
        (Schlusszahlung oder Restschuld)
        oder der aufgezinste Wert einer Reihe früherer Zahlungsströme.

### TVMBeg

Gleichung des Zeitwerts des Geldes, wenn die Zahlungen zu Beginn der
Periode geleistet werden.

```rpl
n='9*12' I%Yr=5.75 PV=-155 Pmt=0 PYr=12
@ Expecting FV=259.74210 1025
'ROOT(ⒺTVMBeg;FV;0)'
```

### TVMEnd

Gleichung des Zeitwerts des Geldes, wenn die Zahlungen am Ende der Periode geleistet werden.

```rpl
n='5*12' I%Yr=13 PV=-63000 FV=10000 PYr=12
@ Expecting Pmt=1 314.24620 468
'ROOT(ⒺTVMEnd;Pmt;0)'
```

## Rocketry

Die 110 Variablen im Abschnitt Rocketry sind:

* `α`: Halber Öffnungswinkel des divergenten Kegels
* `Δt`: Verstrichene Zeit oder Brenndauer
* `ΔV`: Geschwindigkeitsänderung (Dim.: Geschwindigkeit)
* `ΔV1`: Geschwindigkeitsänderung der ersten Stufe (Dim.: Geschwindigkeit)
* `ΔV2`: Geschwindigkeitsänderung der zweiten Stufe (Dim.: Geschwindigkeit)
* `ΔVtot`: Gesamte Geschwindigkeitsänderung (Dim.: Geschwindigkeit)
* `ε`: Expansionsverhältnis
* `λ`: Impulskorrekturfaktor des austretenden Gases
* `ρp`: Dichte des Festtreibstoffs (Dim.: Masse/Volumen, in SI: g/ml)
* `ρAl`: Dichte des Aluminiums im Festtreibstoff (Dim.: Masse/Volumen, in SI: g/ml)
* `ρAP`: Dichte des Ammoniumperchlorats im Festtreibstoff (Dim.: Masse/Volumen, in SI: g/ml)
* `ρHTPB`: Dichte des HTPB im Festtreibstoff (Dim.: Masse/Volumen, in SI: g/ml)
* `θ`: Halber Öffnungswinkel des konvergenten Kegels
* `a`: Abbrandkoeffizient des Festtreibstoffs
* `Ab`: Fläche der zylindrischen Abbrandfläche (im Feststoffraketenmotor)
* `Ae`: Austrittsfläche der Düse
* `AeAt`: Verhältnis der Austrittsfläche der Düse zur Fläche des engsten Querschnitts
* `At`: Fläche des engsten Querschnitts der Düse (Schallquerschnitt)
* `C`: Effektive Austrittsgeschwindigkeit der Abgase (Dim.: Geschwindigkeit)
* `C1`: Effektive Austrittsgeschwindigkeit der Abgase der Stufe 1 (Dim.: Geschwindigkeit)
* `C2`: Effektive Austrittsgeschwindigkeit der Abgase der Stufe 2 (Dim.: Geschwindigkeit)
* `D`: Brennraumdurchmesser der Feststoffrakete
* `Dc`: Durchmesser der Brennkammer
* `Cstar`: Charakteristische Ausströmgeschwindigkeit (Dim.: Geschwindigkeit)
* `CtnRatio`: Kontraktionsverhältnis der größten Querschnittsfläche der Brennkammer zur Fläche des engsten Querschnitts
* `Dt`: Durchmesser des engsten Querschnitts
* `Fnet`: Nettoschub des Triebwerks (Dim.: Kraft, in SI: N)
* `H`: Starthöhe des Raketentriebwerks
* `Isp`: Spezifischer Impuls (Dim.: Zeit, in SI: s)
* `Isp1`: Spezifischer Impuls der ersten Stufe (Dim.: Zeit, in SI: s)
* `Isp2`: Spezifischer Impuls der zweiten Stufe (Dim.: Zeit, in SI: s)
* `k`: Isentropenexponent
* `L`: Brennraumlänge der Feststoffrakete
* `Lc`: Länge der Brennkammer
* `Li`: Relative axiale Länge bezogen auf eine konische 15°-Düse
* `Lstar`: Charakteristische Brennkammerlänge für einen gegebenen Treibstoff
* `M`: Mittlere Molmasse der Abgase
* `Md`: Leermasse des Raumfahrzeugs
* `Md1`: Leermasse der Stufe 1 des Raumfahrzeugs
* `Md2`: Leermasse der Stufe 2 des Raumfahrzeugs
* `Mf`: Gesamtmasse des Raumfahrzeugs
* `Mf1`: Gesamtmasse des Fahrzeugs bei ausgebrannter, aber noch nicht abgetrennter Stufe 1
* `Mf2`: Gesamtmasse des Fahrzeugs bei ausgebrannter, aber noch nicht abgetrennter Stufe 2
* `Mo`: Anfangsmasse des Raumfahrzeugs
* `Mo1`: Gesamtmasse des Fahrzeugs bei Zündung der Stufe 1
* `Mo2`: Gesamtmasse des Fahrzeugs bei Zündung der Stufe 2
* `Mp`: Treibstoffmasse des Raumfahrzeugs
* `Mp1`: Treibstoffmasse der Stufe 1 des Raumfahrzeugs
* `Mp2`: Treibstoffmasse der Stufe 2 des Raumfahrzeugs
* `Mpl`: Nutzlastmasse des Raumfahrzeugs
* `MplMo`: Verhältnis von Nutzlast- zu Anfangsmasse
* `Nm`: Mach-Zahl als Verhältnis der Gasgeschwindigkeit zur örtlichen Schallgeschwindigkeit
* `Pa`: Äußerer Umgebungsdruck (Dim.: Kraft/Fläche, in SI: kPa)
* `Pc`: Brennkammerdruck (Dim.: Kraft/Fläche, in SI: MPa)
* `Pe`: Druck am Düsenaustritt (Dim.: Kraft/Fläche, in SI: MPa)
* `Pt`: Gasdruck im engsten Querschnitt der Düse (Dim.: Kraft/Fläche, in SI: MPa)
* `Q`: Massenstrom des Treibstoffverbrauchs (Dim.: Masse/Zeit, in SI: kg/s)
* `Qs`: Erzeugungsrate der Verbrennungsprodukte der Feststoffrakete (Dim.: Masse/Zeit, in SI: kg/s)
* `R`: Kreisbogenradius der konischen Düse (Dim.: Länge, in SI: m)
* `r`: Abbrandrate des Festtreibstoffs (Dim.: Masse/Zeit, in SI: kg/s)
* `ts`: Verweilzeit des Treibstoffs
* `Tc`: Brennkammertemperatur
* `Tt`: Gastemperatur im engsten Querschnitt der Düse
* `V`: Mittleres spezifisches Volumen
* `Vc`: Brennkammervolumen
* `Ve`: Austrittsgeschwindigkeit der Abgase (Dim.: Geschwindigkeit)
* `Vi`: Anfangsgeschwindigkeit der Rakete (Dim.: Geschwindigkeit)
* `Vf`: Endgeschwindigkeit der Rakete (Dim.: Geschwindigkeit)
* `wAl`: Massenanteil des Aluminiums im Festtreibstoff
* `wAP`: Massenanteil des Ammoniumperchlorats im Festtreibstoff
* `wHTPB`: Massenanteil des HTPB im Festtreibstoff

* `Cfx`: Schubbeiwert (Dim.: dimensionslos)
* `It`: Gesamtimpuls (Dim.: Kraft*Zeit, in SI: N*s)
* `Vbo`: Brennschlussgeschwindigkeit (Dim.: Geschwindigkeit)
* `n`: Anzahl der Raketenstufen ([Optimal Staging](#Optimal Staging)) oder Druckexponent der Abbrandrate des Festtreibstoffs ([Solid Rocket Burn Rate](#Solid Rocket Burn Rate))
* `MR`: Massenverhältnis je Stufe (Dim.: dimensionslos)
* `Rt`: Radius des engsten Querschnitts der Düse (Dim.: Länge)
* `Rex`: Austrittsradius der Düse (Dim.: Länge)
* `Rarc`: Kreisbogenradius stromabwärts des engsten Querschnitts der Düse (Dim.: Länge)
* `Lnz`: Länge der Glockendüse vom engsten Querschnitt bis zur Austrittsebene (Dim.: Länge)
* `Fsl`: Schub auf Meereshöhe (Dim.: Kraft, in SI: N)
* `Fvac`: Schub im Vakuum (Dim.: Kraft, in SI: N)
* `ΔF`: Schubgewinn von Meereshöhe zum Vakuum (Dim.: Kraft, in SI: N)
* `horb`: Bahnhöhe über der Oberfläche (Dim.: Länge)
* `rorb`: Bahnradius vom Mittelpunkt des Körpers (Dim.: Länge)
* `Vcirc`: Kreisbahngeschwindigkeit (Dim.: Geschwindigkeit)
* `Vesc`: Fluchtgeschwindigkeit (Dim.: Geschwindigkeit)
* `gsurf`: Oberflächenschwerebeschleunigung (Dim.: Länge/Zeit^2, in SI: m/s^2)
* `LNose`: Länge der Spitze (Dim.: Länge)
* `dN`: Durchmesser am Fuß der Spitze (Dim.: Länge)
* `dF`: Durchmesser am vorderen Ende des Übergangsstücks (Dim.: Länge)
* `dR`: Durchmesser am hinteren Ende des Übergangsstücks (Dim.: Länge)
* `LT`: Länge des Übergangsstücks (Dim.: Länge)
* `XP`: Abstand von der Spitze bis zum vorderen Ende des Übergangsstücks (Dim.: Länge)
* `CR`: Profiltiefe an der Flossenwurzel (Dim.: Länge)
* `CT`: Profiltiefe an der Flossenspitze (Dim.: Länge)
* `SFs`: Halbspannweite der Flosse (Dim.: Länge)
* `LF`: Länge der Flossenmittellinie (Dim.: Länge)
* `RB`: Radius des Rumpfs am hinteren Ende (Dim.: Länge)
* `XR`: Abstand zwischen der Vorderkante der Flossenwurzel und der Vorderkante der Flossenspitze, parallel zum Rumpf (Dim.: Länge)
* `XB`: Abstand von der Spitze bis zur Vorderkante der Flossenwurzel (Dim.: Länge)
* `NF`: Anzahl der Flossen
* `XN`: Druckpunkt der Spitze, von der Spitze aus gemessen (Dim.: Länge)
* `CNN`: Kraftbeiwert der Spitze
* `CNT`: Kraftbeiwert des Übergangsstücks
* `XT`: Druckpunkt des Übergangsstücks, von der Spitze aus gemessen (Dim.: Länge)
* `CNF`: Kraftbeiwert der Flossen
* `XF`: Druckpunkt der Flossen, von der Spitze aus gemessen (Dim.: Länge)
* `CNR`: Kraftbeiwert der Rakete
* `XCP`: Druckpunkt der Rakete, von der Spitze aus gemessen (Dim.: Länge)

* Quellen: [1]: http://www.braeunig.us/space/problem.htm
& [2] http://www.braeunig.us/space/sup1.htm
Die 24 Simulationen sind von den Lösungen der Aufgaben P#1 bis #12 aus [1] und der Beispiele 1 bis 3 aus [2] inspiriert.

#### Thrust

Diese Gleichungen folgen aus der Impulserhaltung während der Antriebsphase einer Rakete, deren Triebwerk Gas mit der Geschwindigkeit `Ve` ausstößt und dabei Treibstoff mit der Rate `Q` verbraucht, um den Schub `Fnet` zu erzeugen. Nach der Brenndauer `Δt` ergibt sich daraus eine Geschwindigkeitsänderung `ΔV` der Rakete.

![Thrust](img/RocketPropulsion.bmp)

* Berechnung von `[Fnet_kN]` (Raketenschub) aus 7 bekannten Variablen:
```rpl
Q=30_kg/s  Ve=3100_m/s  Ae=0.7_m↑2  Pe=5_kPa  Pa=0_kPa  Δt=60_s  Mo=30000_kg
@ Expecting [ Fnet=96.5 kN ]
'ROOT(ⒺThrust;[Fnet];[1_kN])'
```

#### Rocket ΔV

* Berechnung von `[ΔV_m/s]` (Geschwindigkeitsänderung) aus 7 bekannten Variablen:
```rpl
Q=30_kg/s  Ve=3100_m/s  Ae=0.7_m↑2  Pe=5_kPa  Pa=0_kPa  Δt=60_s  Mo=30000_kg
@ Expecting [ ΔV=191.81375 1526 m/s ]
'ROOT(ⒺRocket ΔV;[ΔV];[1_m/s])'

```
#### Tsiolkovsky & Propellant Mass

* Berechnung von `[Mo_kg;Mp_kg]` (Anfangs- und Treibstoffmasse des Raumfahrzeugs) aus 3 bekannten Variablen:
```rpl
Mf=75000_kg  C=3100_m/s  ΔV=700_m/s
@ Expecting [ Mo=93 999.97959 06 kg Mp=18 999.97959 06 kg ]
'ROOT(ⒺTsiolkovsky & Propellant Mass;[Mo;Mp];[1_kg;1_kg])'
```

#### Burn Duration

![Burn Duration](img/CombustionChamberNozzle.bmp)

* Berechnung von `[ΔV_m/s;Δt_s]` (Geschwindigkeitsänderung; Brenndauer) aus 5 bekannten Variablen:
```rpl
Mo=5000_kg  C=3000_m/s  Vf=12000_m/s  Vi=7790_m/s  Q=10_kg/s
@ Expecting [ ΔV=4 210 m/s Δt=377.11182 8738 s ]
'ROOT(ⒺBurn Duration;[ΔV;Δt];[1_m/s;1_s])'
```

#### Rocket Engine Exhaust Velocity

* Berechnung von `[Ve_m/s]` (Austrittsgeschwindigkeit) aus 5 bekannten Variablen:
```rpl
Pc=50_atm  Pe=1_atm  Tc=3470_K  M=21.40_(g/mol)   k=1.221
@ Expecting [ Ve=2 749.35021 959 m/s ]
'ROOT(ⒺRocket Engine Exhaust Velocity;[Ve];[1_m/s])'
```

#### Rocket Engine Specific Impulse

* Berechnung von `[Isp_s]` (Spezifischer Impuls) aus 2 bekannten Variablen:
```rpl
Fnet=1000000_N  Q=400_kg/s
@ Expecting [ Isp=254.92905 3244 s ]
'ROOT(ⒺRocket Engine Specific Impulse;[Isp];[1_s])'
```

#### Exhaust Nozzle Throat Parameters

* Berechnung von `[Pt_MPa  Tt_K  At_m↑2]` (Gasdruck und Gastemperatur im engsten Querschnitt der Düse; Fläche des engsten Querschnitts der Düse (Schallquerschnitt)) aus 5 bekannten Variablen:
```rpl
Pc=5.066_MPa  Tc=3470_K  M=21.40_(g/mol)  k=1.221  Q=500_kg/s
@ Expecting [ Pt=2.83909 72868 7 MPa Tt=3 124.71859 523 K At=0.17560 93193 07 m↑2 ]
'ROOT(ⒺExhaust Nozzle Throat Parameters;[Pt;Tt;At];[1_MPa;1_K;1_m²])'
```

#### Exhaust Nozzle Characteristic Velocity

* Berechnung von `[Pt_MPa;Tt_K;At_m↑2;Cstar_m/s]` (Gasdruck und Gastemperatur im engsten Querschnitt der Düse; Fläche des engsten Querschnitts der Düse (Schallquerschnitt); Charakteristische Geschwindigkeit) aus 5 bekannten Variablen:
```rpl
Pc=5.066_MPa  Tc=3470_K  M=21.40_(g/mol)  k=1.221  Q=500_kg/s
@ Expecting [ Pt=2.83909 72868 7 MPa Tt=3 124.71859 523 K At=0.17560 93193 07 m↑2 Cstar=1 779.27362 321 m/s ]
'ROOT(ⒺExhaust Nozzle Characteristic Velocity;[Pt;Tt;At;Cstar];[1_MPa;1_K;1_m²;1_m/s])'
```

#### Nozzle Mach number & Optimal Exit Area

* Die folgenden Simulationen untersuchen die Optimierung von Raketentriebwerken, damit sie unter verschiedenen planetaren atmosphärischen Bedingungen arbeiten können, auf der Erde (`♁`), dem Mars (`♂`) oder der Venus (`♀`).

![Nozzle Mach number & Optimal Exit Area](img/RocketEgineGeometry2.bmp)

* Berechnung von `[Nm_1;Ae_m²;AeAt_1;Pe_MPa]` (Mach-Zahl der Düse; Austrittsfläche der Düse; Verhältnis der Austrittsfläche der Düse zur Fläche des engsten Querschnitts; Druck am Düsenaustritt) aus 4 bekannten Variablen:
```rpl
Pc=5.066_MPa At=0.1756_m↑2  k=1.221 Pa=0.0795_MPa
@ Expecting [ Nm=3.18533 80971 1 Ae=1.42446 95429 9 m↑2 AeAt=8.11201 33427 5 Pe=0.0795 MPa ]
'ROOT(ⒺNozzle Mach number & Optimal Exit Area;[Nm;Ae;AeAt;Pe];[1_1;1_m²;1_1;1_MPa])'
```

#### Optimised Third Stage Rocket Nozzle

* Für eine Düse einer dritten Raketenstufe, optimiert für `H=5000_m` in der Erdatmosphäre (`♁`).
Berechnung von `[Nm_1;Ae_m²;AeAt_1;Pa_MPa;Pe_MPa]` (Mach-Zahl der Düse; Austrittsfläche der Düse; Verhältnis der Austrittsfläche der Düse zur Fläche des engsten Querschnitts; Umgebungsdruck; Druck am Düsenaustritt) aus 4 bekannten Variablen:
```rpl
Pc=5.066_MPa At=0.1756_m↑2  k=1.221  H=5000_m
@ Expecting [ Nm=3.39632 79963 7 Ae=1.89765 87728 9 m↑2 AeAt=10.80671 28297 Pa=0.05404 82540 61 MPa Pe=0.05404 82540 61 MPa ]
'ROOT(ⒺOptimised Third Stage Rocket Nozzle;[Nm;Ae;AeAt;Pa;Pe];[1_1;1_m²;1_1;1_MPa;1_MPa])'
```

#### Optimised First Stage Rocket Nozzle

* Für eine Düse einer ersten Raketenstufe, optimiert für `H=3_m` auf der Erde (`♁`).
Berechnung von `[Nm_1;Ae_m²;AeAt_1;Pa_MPa;Pe_MPa]` (Mach-Zahl der Düse; Austrittsfläche der Düse; Verhältnis der Austrittsfläche der Düse zur Fläche des engsten Querschnitts; Umgebungsdruck; Druck am Düsenaustritt) aus 4 bekannten Variablen:
```rpl
Pc=5.066_MPa  At=0.1756_m↑2  k=1.221  H=3_m
@ Expecting [ Nm=3.05335 36461 Ae=1.19222 07953 2 m↑2 AeAt=6.78941 22740 3 Pa=0.10128 89657 59 MPa Pe=0.10128 89657 59 MPa ]
'ROOT(ⒺOptimised First Stage Rocket Nozzle;[Nm;Ae;AeAt;Pa;Pe];[1_1;1_m²;1_1;1_MPa;1_MPa])'
```

#### Optimised Second Stage Rocket Nozzle

* Für eine Düse einer zweiten Raketenstufe, optimiert für ein unbekanntes `H` in der Erdatmosphäre (`♁`).
Berechnung von `[Nm_1;Ae_m²;AeAt_1;H_m;Pe_MPa]` (Mach-Zahl der Düse; Austrittsfläche der Düse; Verhältnis der Austrittsfläche der Düse zur Fläche des engsten Querschnitts; Starthöhe des Raketentriebwerks; Druck am Düsenaustritt) aus 4 bekannten Variablen:
```rpl
Pc=5.066_MPa At=0.1756_m↑2  k=1.221 Pa=0.0795_MPa
@ Expecting [ Nm=3.18533 80971 1 Ae=1.42446 95429 9 m↑2 AeAt=8.11201 33427 5 H=2 000.14258 71 m Pe=0.0795 MPa ]
'ROOT(ⒺOptimised Second Stage Rocket Nozzle;[Nm;Ae;AeAt;H;Pe];[1_1;1_m²;1_1;1_m;1_MPa])'
```

#### Unrealistic Nozzle Optimised for Mars

* Diese Simulation zeigt, dass eine in der Marsatmosphäre (`♂`) tagsüber optimierte Düse einer ersten Raketenstufe unrealistisch ist.
Berechnung von `[Nm_1;Ae_m²;AeAt_1;Pa_MPa;Pe_MPa]` (Mach-Zahl der Düse; Austrittsfläche der Düse; Verhältnis der Austrittsfläche der Düse zur Fläche des engsten Querschnitts; Umgebungsdruck; Druck am Düsenaustritt) aus 4 bekannten Variablen:
```rpl
Pc=5.066_MPa At=0.1756_m↑2  k=1.221 H=2_m
@ Expecting [ Nm=6.10680 95604 3 Ae=62.28237 61777 m↑2 AeAt=354.68323 5636 Pa=6.10396 15628 2⁳⁻⁴ MPa Pe=6.10396 15628 2⁳⁻⁴ MPa ]
'ROOT(ⒺUnrealistic Nozzle Optimised for Mars;[Nm;Ae;AeAt;Pa;Pe];[1_1;1_m²;1_1;1_MPa;1_MPa])'
```

#### Mars Day Time Optimized Nozzle

* In welcher Höhe in der Marsatmosphäre (`♂`) ist eine gegebene Raketendüse tagsüber optimiert?
Berechnung von `[Nm_1;Ae_m²;AeAt_1;H_m;Pe_MPa]` (Mach-Zahl der Düse; Austrittsfläche der Düse; Verhältnis der Austrittsfläche der Düse zur Fläche des engsten Querschnitts; Starthöhe des Raketentriebwerks; Druck am Düsenaustritt) aus 4 bekannten Variablen:
```rpl
Pc=5.066_MPa At=0.1756_m↑2  k=1.221 Pa=0.00061_MPa
@ Expecting [ Nm=6.10725 54433 1 Ae=62.31461 31367 m↑2 AeAt=354.86681 7407 H=9.63271 37837 7 m Pe=0.00061 MPa ]
'ROOT(ⒺMars Day Time Optimized Nozzle;[Nm;Ae;AeAt;H;Pe];[1_1;1_m²;1_1;1_m;1_MPa])'
```

#### Mars Night Time Optimized Nozzle

* In welcher Höhe in der Marsatmosphäre (`♂`) ist eine gegebene Raketendüse nachts optimiert?
Berechnung von `[Nm_1;Ae_m²;AeAt_1;H_m;Pe_MPa]` (Mach-Zahl der Düse; Austrittsfläche der Düse; Verhältnis der Austrittsfläche der Düse zur Fläche des engsten Querschnitts; Starthöhe des Raketentriebwerks; Druck am Düsenaustritt) aus 4 bekannten Variablen:
```rpl
Pc=5.066_MPa At=0.1756_m↑2  k=1.221 Pa=0.00061_MPa
@ Expecting [ Nm=6.10725 54433 1 Ae=62.31461 31367 m↑2 AeAt=354.86681 7407 H=8.34690 83813 4 m Pe=0.00061 MPa ]
'ROOT(ⒺMars Night Time Optimized Nozzle;[Nm;Ae;AeAt;H;Pe];[1_1;1_m²;1_1;1_m;1_MPa])'

```
#### Venus First stage Optimized Nozzle

* In welcher Höhe in der Venusatmosphäre (`♀`) ist eine gegebene Raketendüse optimiert?
Berechnung von `[Nm_1;Ae_m²;AeAt_1;H_m;Pe_MPa]` (Mach-Zahl der Düse; Austrittsfläche der Düse; Verhältnis der Austrittsfläche der Düse zur Fläche des engsten Querschnitts; Starthöhe des Raketentriebwerks; Druck am Düsenaustritt) aus 4 bekannten Variablen:
```rpl
Pc=25_MPa At=0.1756_m↑2  k=1.221 Pa=9.33_MPa
@ Expecting [ Nm=1.32945 59203 Ae=0.19118 07663 16 m↑2 AeAt=1.08872 87375 6 H=3.39862 99663 6 m Pe=9.33 MPa ]
'ROOT(ⒺVenus First stage Optimized Nozzle;[Nm;Ae;AeAt;H;Pe];[1_1;1_m²;1_1;1_m;1_MPa])'
```

#### Venus Second Stage Optimized Nozzle

* In welcher Höhe in der Venusatmosphäre (`♀`) ist eine gegebene Raketendüse optimiert?
Berechnung von `[Nm_1;Ae_m²;AeAt_1;H_m;Pe_MPa]` (Mach-Zahl der Düse; Austrittsfläche der Düse; Verhältnis der Austrittsfläche der Düse zur Fläche des engsten Querschnitts; Starthöhe des Raketentriebwerks; Druck am Düsenaustritt) aus 4 bekannten Variablen:
```rpl
Pc=10.066_MPa At=0.1756_m↑2  k=1.221 Pa=0.08_MPa  @Pa='P♀Atm(52.1_km)' Eval
@ Expecting [ Nm=3.55835 99705 9 Ae=2.36748 85818 9 m↑2 AeAt=13.48228 12181 H=52.09922 71871 km Pe=0.08 MPa ]
'ROOT(ⒺVenus Second Stage Optimized Nozzle;[Nm;Ae;AeAt;H;Pe];[1_1;1_m²;1_1;1_km;1_MPa])'
```

#### Properly Adapted Conic Nozzle

* Die folgenden drei Simulationen untersuchen die Optimierung von Raketentriebwerken hinsichtlich der Geometrie ihrer konischen Düse.

![Properly Adapted Conic Nozzle](img/VariousConicNozzles.bmp)

* Wenn der Düsenaustrittsdruck `Pe` gleich dem Umgebungsdruck `Pa` ist.
Berechnung von `[Pt_MPa;Tt_K;At_m↑2;Nm;Ae_m↑2;Ve_m/s;Fnet_kN]` (Gasdruck und Gastemperatur im engsten Querschnitt der Düse; Fläche des engsten Querschnitts der Düse; Mach-Zahl als Verhältnis der Gasgeschwindigkeit zur örtlichen Schallgeschwindigkeit; Austrittsgeschwindigkeit der Düse; Nettoschub des Triebwerks) aus 7 bekannten Variablen:
```rpl
Q=100_kg/s  k=1.2  M=24_(g/mol)  Tc=3600_K  Pc=5_MPa  Pa=0.05_MPa  Pe=0.05_MPa
@ Expecting [ Pt=2.82236 96502 7 MPa Tt=3 272.72727 273 K At=0.03443 98985 18 m↑2 Nm=3.39769 72938 Ae=0.40883 75186 38 m↑2 Ve=2 831.85728 461 m/s Fnet=283.18572 8461 kN ]
'ROOT(ⒺProperly Adapted Conic Nozzle;[Pt;Tt;At;Nm;Ae;Ve;Fnet];[1_MPa;1_K;1_m↑2;1_1;1_m↑2;1_m/s;1_kN])'
```

#### Under Extended Conic Nozzle

* Die vorige und die beiden nächsten Simulationen zeigen, dass der höchste Schub Fnet mit angepasster konischer Düse (Pa/Pe=1) erreicht wird, wie in der Abbildung gezeigt.

![Under-Extended Conic Nozzle](img/OptimalThrust.bmp)

* Wenn der Düsenaustrittsdruck `Pe` größer als der Umgebungsdruck `Pa` ist.
Berechnung von `[Pt_MPa;Tt_K;At_m↑2;Nm;Ae_m↑2;Ve_m/s;Fnet_kN]` (Gasdruck und Gastemperatur im engsten Querschnitt der Düse; Fläche des engsten Querschnitts der Düse; Mach-Zahl als Verhältnis der Gasgeschwindigkeit zur örtlichen Schallgeschwindigkeit; Austrittsgeschwindigkeit der Düse; Nettoschub des Triebwerks) aus 7 bekannten Variablen:
```rpl
Q=100_kg/s  k=1.2  M=24_(g/mol)  Tc=3600_K  Pc=5_MPa  Pa=0.05_MPa  Pe=0.10_MPa
@ Expecting [ Pt=2.82236 96502 7 MPa Tt=3 272.72727 273 K At=0.03443 98985 18 m↑2 Nm=3.03213 30836 Ae=0.24268 50403 71 m↑2 Ve=2 677.44630 755 m/s Fnet=279.87888 2774 kN ]
'ROOT(ⒺUnder Extended Conic Nozzle;[Pt;Tt;At;Nm;Ae;Ve;Fnet];[1_MPa;1_K;1_m↑2;1_1;1_m↑2;1_m/s;1_kN])'
```

#### Over Extended Conic Nozzle

* Wenn der Düsenaustrittsdruck `Pe` kleiner als der Umgebungsdruck `Pa` ist.
Berechnung von `[Pt_MPa;Tt_K;At_m↑2;Nm;Ae_m↑2;Ve_m/s;Fnet_kN]` (Gasdruck und Gastemperatur im engsten Querschnitt der Düse; Fläche des engsten Querschnitts der Düse; Mach-Zahl als Verhältnis der Gasgeschwindigkeit zur örtlichen Schallgeschwindigkeit; Austrittsgeschwindigkeit der Düse; Nettoschub des Triebwerks) aus 7 bekannten Variablen:
```rpl
Q=100_kg/s  k=1.2  M=24_(g/mol)  Tc=3600_K  Pc=5_MPa  Pa=0.05_MPa  Pe=0.025_MPa
@ Expecting [ Pt=2.82236 96502 7 MPa Tt=3 272.72727 273 K At=0.03443 98985 18 m↑2 Nm=3.76599 41252 2 Ae=0.69630 57034 83 m↑2 Ve=2 962.65092 497 m/s Fnet=278.85744 991 kN ]
'ROOT(ⒺOver Extended Conic Nozzle;[Pt;Tt;At;Nm;Ae;Ve;Fnet];[1_MPa;1_K;1_m↑2;1_1;1_m↑2;1_m/s;1_kN])'
```

#### Characteristic Nozzle Geometry

![Characteristic Nozzle Geometry](img/RocketEgineGeometry.bmp)

![Characteristic Nozzle Geometry](img/ChamberLengthVSThroatDiameter.bmp)

- Berechnung von `[Dt_m;Vc_cm³;Lc_cm;Dc_cm;Ac_cm²;CtnRatio]` (Durchmesser des engsten Querschnitts; Brennkammervolumen; Länge der Brennkammer; Durchmesser der Brennkammer; Kontraktionsverhältnis der größten Querschnittsfläche der Brennkammer zur Fläche des engsten Querschnitts) aus 3 bekannten Variablen:
```rpl
At=1756_cm↑2  θ=20_°  Lstar=110_cm @For LOX/RP-1 propellant combination
@ Expecting [ Dt=47.28433 82163 cm Vc=193 160 cm↑3 Lc=65.60406 06668 cm Dc=56.69736 55569 cm Ac=2 524.73407 254 cm↑2 CtnRatio=1.43777 56677 3 ]
'ROOT(ⒺCharacteristic Nozzle Geometry;[Dt;Vc;Lc;Dc;Ac;CtnRatio];[1_cm;1_cm³;1_cm;1_cm;1_cm²;1_1])'
```

#### Solid Rocket Burn Rate

![Solid Rocket Burn Rate](img/SolidRocket1.bmp)

- Für einen Feststoffraketenmotor werden die Erzeugungsrate der Verbrennungsprodukte `Qs` und die Abbrandrate des Treibstoffs `r` bei einem Brennkammerdruck von `Pc=5.0 MPa` gesucht.
Berechnung von `[Ab_m²;r_mm/s;Qs_kg/s]` (Feststoffrakete: Fläche der zylindrischen Abbrandfläche und Abbrandrate des Treibstoffs; Erzeugungsrate der Verbrennungsprodukte) aus 6 bekannten Variablen.
```rpl
a=0.1  n=0.3  Pc=5_MPa  ρp=1.7_g/ml  L=10_m  D=1_m
@ Expecting [ Ab=31.41592 65359 m↑2 r=10.22565 18256 mm/s Qs=546.12215 5111 kg/s ]
'ROOT(ⒺSolid Rocket Burn Rate;[Ab;r;Qs];[1_m²;1_mm/s;1_kg/s])'
```

#### Solid Rocket Propellant Ideal Density

* Berechnung von `[ρp_g/ml]` (Ideale Dichte des Festtreibstoffs) aus 6 bekannten Variablen.
```rpl
ρAl=2.70_g/ml  ρAP=1.95_g/ml  ρHTPB=0.93_g/ml  wAl=0.18  wAP=0.68  wHTPB=0.14
@ Expecting [ ρp=1.76702 71850 3 g/ml ]
'ROOT(ⒺSolid Rocket Propellant Ideal Density;[ρp];[1_g/ml])'
```

#### Multi Stages Rocket ΔV

* Berechnung von `[C1_m/s; C2_m/s; Mo1_kg; Mf1_kg; Mo2_kg; Mf2_kg; Mo_kg; MplMo; ΔV1_m/s; ΔV2_m/s; ΔVtot_m/s]` (Effektive Austrittsgeschwindigkeit der Abgase der Stufen 1 und 2; Anfangs- und Endmasse der Stufe 1; Anfangs- und Endmasse der Stufe 2; Gesamte Anfangsmasse; Verhältnis von Nutzlast zu Anfangsmasse; Geschwindigkeitsänderung der Stufen 1 und 2; Gesamte Geschwindigkeitsänderung) aus 7 bekannten Variablen.
```rpl
Isp1=260_s  Isp2=320_s  Mp1=120000_kg  Md1=9000_kg  Mp2=30000_kg  Md2=3000_kg  Mpl=3000_kg
@ Expecting [ C1=2 549.729 m/s C2=3 138.128 m/s Mo1=165 000 kg Mf1=45 000 kg Mo2=36 000 kg Mf2=6 000 kg Mo=201 000 kg MplMo=1.49253 73134 3⁳⁻² ΔV1=3 312.81950 384 m/s ΔV2=5 622.77055 965 m/s ΔVtot=8 935.59006 349 m/s ]
'ROOT(ⒺMulti Stages Rocket ΔV;[C1;C2;Mo1;Mf1;Mo2;Mf2;Mo;MplMo;ΔV1;ΔV2;ΔVtot];[1_m/s;1_m/s;1_kg;1_kg;1_kg;1_kg;1_kg;1_1;1_m/s;1_m/s;1_m/s])'
```

#### Conical Nozzle Divergence Loss

Der Abgasimpuls einer konischen Düse wird durch ihren halben Öffnungswinkel `α` über den
Korrekturfaktor `λ=(1+cos α)/2` verringert; der Nettoschub sinkt um diesen Faktor. Gezeigt für den
angepassten Fall (`Pe=Pa`), in dem der Druckterm verschwindet.

![Conical Nozzle Divergence Loss](img/VariousConicNozzles.bmp)

* Berechnung von `[λ;Fnet_kN]` (Divergenzverlustfaktor; Nettoschub des Triebwerks) aus 6 bekannten Variablen:
```rpl
α=15_°  Q=100_kg/s  Ve=2831.85728_m/s  Pe=0.05_MPa  Pa=0.05_MPa  Ae=0.40883751863782_m↑2
@ Expecting [ λ=0.98296 29131 45 Fnet=278.36106 8156 kN ]
'ROOT(ⒺConical Nozzle Divergence Loss;[λ;Fnet];[1_1;1_kN])'
```

#### Bell Nozzle Contour

Geometrie einer schuboptimierten Parabeldüse (Glockendüse) nach Rao: Fläche des engsten Querschnitts
und Austrittsfläche aus dem Expansionsverhältnis `ε` und dem Radius des engsten Querschnitts `Rt`,
der stromabwärtige Kreisbogen `Rarc=0.382·Rt` und die Glockenlänge `Lnz` als Anteil `Li` der
Bezugslänge einer konischen 15°-Düse. Die Wandwinkel `θn` (Anfang) und `θe` (Austritt) werden aus
dem Rao-Diagramm abgelesen und beschriften die Abbildung.

![Bell Nozzle Contour](img/BellNozzle.bmp)

* Berechnung von `[At_cm↑2;Ae_cm↑2;Rex_cm;Rarc_cm;Lnz_cm]` (Fläche des engsten Querschnitts und Austrittsfläche; Austrittsradius; Kreisbogenradius am engsten Querschnitt; Glockenlänge) aus 3 bekannten Variablen:
```rpl
ε=11.87  Rt=10.470225_cm  Li=0.8
@ Expecting [ At=344.39901 5893 cm↑2 Ae=4 088.01631 865 cm↑2 Rex=36.07292 6262 cm Rarc=3.99962 595 cm Lnz=76.44046 55367 cm ]
'ROOT(ⒺBell Nozzle Contour;[At;Ae;Rex;Rarc;Lnz];[1_cm↑2;1_cm↑2;1_cm;1_cm;1_cm])'
```

#### Combustion Chamber Stay Time

Verweilzeit `ts` des Treibstoffs in der Brennkammer, aus dem spezifischen Volumen `V` des idealen
Gases (Brennkammer `Tc`, `Pc`, mittlere Molmasse `M`), dem Brennkammervolumen `Vc=Lstar·At` und dem
Massenstrom `Q`.

![Combustion Chamber Stay-Time](img/CombustionChamberNozzle.bmp)

* Berechnung von `[V_m↑3/kg;Vc_m↑3;ts_ms]` (Spezifisches Volumen; Brennkammervolumen; Verweilzeit) aus 6 bekannten Variablen:
```rpl
Lstar=1.1_m  At=0.0344398985_m↑2  Q=100_kg/s  Tc=3600_K  Pc=5_MPa  M=24_(g/mol)
@ Expecting [ V=0.24943 38785 45 m↑3/kg Vc=0.03788 38883 5 m↑3 ts=1.51879 48233 4 ms ]
'ROOT(ⒺCombustion Chamber Stay Time;[V;Vc;ts];[1_m↑3/kg;1_m↑3;1_ms])'
```

#### Thrust Coefficient

Der dimensionslose Schubbeiwert `Cfx` isoliert den Beitrag der Düse zum Schub; er verknüpft den
engsten Querschnitt (charakteristische Ausströmgeschwindigkeit `Cstar`) und die Düse über
`Isp=Cfx·Cstar/Ⓒg` mit dem spezifischen Impuls und liefert `Fnet=Cfx·Pc·At`. Gezeigt für den
angepassten Fall – er reproduziert den Schub von « Properly Adapted Conic Nozzle ».

![Thrust Coefficient](img/RocketEgineGeometry2.bmp)

* Berechnung von `[Cfx;Cstar_m/s;Isp_s;Fnet_kN]` (Schubbeiwert; Charakteristische Geschwindigkeit; Spezifischer Impuls; Schub) aus 7 bekannten Variablen:
```rpl
k=1.2  Pc=5_MPa  Pe=0.05_MPa  Pa=0.05_MPa  At=0.03443989851769_m↑2  Ae=0.40883751863782_m↑2  Q=100_kg/s
@ Expecting [ Cfx=1.64452 12712 6 Cstar=1 721.99492 588 m/s Isp=288.76907 8596 s Fnet=283.18572 8461 kN ]
'ROOT(ⒺThrust Coefficient;[Cfx;Cstar;Isp;Fnet];[1_1;1_m/s;1_s;1_kN])'
```

#### Total Impulse

Gesamtimpuls eines Brennvorgangs: `It=Isp·Ⓒg·Mp` (spezifischer Impuls × Normfallbeschleunigung ×
Treibstoffmasse), gleichwertig `Fnet·Δt`; der mittlere Schub über den Brennvorgang ist `Fnet=It/Δt`.

* Berechnung von `[It_N·s;Fnet_kN]` (Gesamtimpuls; Mittlerer Schub) aus 3 bekannten Variablen:
```rpl
Isp=300_s  Mp=10000_kg  Δt=120_s
@ Expecting [ It=29 419 950. N·s Fnet=245.16625 kN ]
'ROOT(ⒺTotal Impulse;[It;Fnet];[1_N·s;1_kN])'
```

#### Vertical Ascent with Gravity Loss

Brennschlussgeschwindigkeit einer senkrecht gestarteten Stufe: der ideale Ziolkowski-Zuwachs
`C·ln(Mo/Mf)` minus der Schwerkraftverlust bei konstanter Schwerkraft `Ⓒg·Δt`, mit der effektiven
Austrittsgeschwindigkeit `C=Isp·Ⓒg` und der Brenndauer `Δt=Mp/Q`.

![Vertical Ascent with Gravity Loss](img/RocketPropulsion.bmp)

* Berechnung von `[C_m/s;Mf_kg;Δt_s;Vbo_m/s]` (Austrittsgeschwindigkeit; Endmasse; Brennzeit; Brennschlussgeschwindigkeit) aus 4 bekannten Variablen:
```rpl
Isp=300_s  Mo=50000_kg  Mp=40000_kg  Q=500_kg/s
@ Expecting [ C=2 941.995 m/s Mf=10 000 kg Δt=80 s Vbo=3 950.42629 119 m/s ]
'ROOT(ⒺVertical Ascent with Gravity Loss;[C;Mf;Δt;Vbo];[1_m/s;1_kg;1_s;1_m/s])'
```

#### Optimal Staging

Bei einem mehrstufigen Fahrzeug mit gleichem spezifischem Impuls aller Stufen ist die Strategie
minimaler Masse eine **gleichmäßige Aufteilung von ΔV** auf die `n` Stufen; jede hat dann dasselbe
Massenverhältnis `MR=exp(ΔV1/C)`, mit `ΔV1=ΔVtot/n` und `C=Isp·Ⓒg`.

* Berechnung von `[C_m/s;ΔV1_m/s;MR]` (Austrittsgeschwindigkeit; ΔV je Stufe; Massenverhältnis der Stufe) aus 3 bekannten Variablen:
```rpl
ΔVtot=9400_m/s  n=2  Isp=320_s
@ Expecting [ C=3 138.128 m/s ΔV1=4 700 m/s MR=4.47142 96415 3 ]
'ROOT(ⒺOptimal Staging;[C;ΔV1;MR];[1_m/s;1_m/s;1_1])'
```

#### Sea level vs Vacuum Thrust

Dasselbe feste Triebwerk verliert auf Meereshöhe Schub durch den Gegendruckterm der Umgebung
`Pa·Ae`; der Gewinn von Meereshöhe zum Vakuum ist genau `ΔF=Pa·Ae`. `Pa` kann von der
Atmosphärenfunktion `P♁StdAtm(0_m)` geliefert werden.

![Sea-level vs Vacuum Thrust](img/OptimalThrust.bmp)

* Berechnung von `[Fsl_kN;Fvac_kN;ΔF_kN]` (Schub auf Meereshöhe; Schub im Vakuum; Schubgewinn) aus 5 bekannten Variablen:
```rpl
Q=100_kg/s  Ve=2831.85728_m/s  Ae=0.40883751863782_m↑2  Pe=0.05_MPa  Pa=0.101325_MPa
@ Expecting [ Fsl=262.20214 2356 kN Fvac=303.62760 3932 kN ΔF=41.42546 1576 kN ]
'ROOT(ⒺSea level vs Vacuum Thrust;[Fsl;Fvac;ΔF];[1_kN;1_kN;1_kN])'
```

#### Multi Planet Launch ΔV

Die Kreisbahngeschwindigkeit `Vcirc` auf einer niedrigen Umlaufbahn **ist** das ideale Start-ΔV,
um diese Bahn zu erreichen; `Vesc` ist dort die Fluchtgeschwindigkeit und `gsurf` die
Oberflächenschwerebeschleunigung. Die Konstante des Zentralkörpers wählt den Planeten – `ⒸGM♁/ⒸReq♁`
gegen `♂` oder `♀` tauschen, um Erde, Mars und Venus zu vergleichen. Verbindet Rocketry mit den
Planetenkonstanten und, für Widerstands- und thermische Verluste, mit den Atmosphärenfunktionen
`ρ♁/♂/♀StdAtm`.

![Multi-Planet Launch ΔV](img/LaunchToSpace.bmp)

* Berechnung von `[rorb_km;Vcirc_m/s;Vesc_m/s;gsurf_m/s↑2]` (Bahnradius; Kreisbahngeschwindigkeit; Fluchtgeschwindigkeit; Oberflächenschwerebeschleunigung) aus 1 bekannter Variable:
```rpl
horb=200_km
@ Expecting [ rorb=6 578.1 km Vcirc=7 784.28323 254 m/s Vesc=11 008.63892 08 m/s gsurf=9.79839 81336 7 m/s↑2 ]
'ROOT(ⒺMulti Planet Launch ΔV;[rorb;Vcirc;Vesc;gsurf];[1_km;1_m/s;1_m/s;1_m/s↑2])'
```
Zum Vergleich die Konstante des Körpers tauschen: **Mars** (♂) → `[ 3 596.2 km; 3 450.99146 m/s; 4 880.43892 m/s; 3.71317 22 m/s↑2 ]` · **Venus** (♀) → `[ 6 251.8 km; 7 208.49565 m/s; 10 194.35231 m/s; 8.87003 28 m/s↑2 ]`.
#### Barrowman Method

Druckpunkt einer Rakete mit Flossen im Unterschallbereich, nach dem algebraischen Verfahren, das
James S. Barrowman 1967 in der Sounding Rocket Branch der NASA veröffentlichte. Jedes Bauteil trägt einen
Normalkraftbeiwert und einen eigenen Druckpunkt bei, gemessen von der Spitze aus; der `XCP` der Rakete
ist deren mit den Beiwerten gewichtetes Mittel. Die Spitze trägt stets `CNN=2` bei, und ein sich nach
hinten verjüngendes Übergangsstück ergibt ein **negatives** `CNT`. Gezeigt für eine Ogivenspitze – für
eine Kegelspitze `0.466` in `XN` durch `0.666` ersetzen. Das Fahrzeug ist stabil, wenn sein Schwerpunkt
vor `XCP` liegt, üblicherweise um ein bis zwei Rumpfkaliber `dN`.

`LF` ist nicht unabhängig: Es ist die Länge der Flossenmittellinie `√(SFs↑2+(XR+CT/2-CR/2)↑2)`, hier `√(245↑2+65↑2)`.

![Barrowman Method](img/BarrowmanMethod.bmp)

* Berechnung von `[XN_mm;CNN;CNT;XT_mm;CNF;XF_mm;CNR;XCP_mm]` (Druckpunkt der Spitze; Kraftbeiwerte von Spitze, Übergangsstück und Flossen; Druckpunkte von Übergangsstück und Flossen; Kraftbeiwert der Rakete; Druckpunkt der Rakete) aus 14 bekannten Variablen:
```rpl
LNose=405_mm  dN=205_mm  dF=205_mm  dR=165_mm  LT=125_mm  XP=905_mm  CR=245_mm  CT=125_mm  SFs=245_mm  LF=253.475837112732_mm  RB=85_mm  XR=125_mm  XB=1765_mm  NF=3
@ Expecting [ XN=188.73 mm CNN=2 CNT=-0.70434 26531 83 XT=965.24774 7748 mm CNF=7.99426 99069 4 XF=1 868.61486 486 mm CNR=9.28992 72537 6 XCP=1 575.44898 065 mm ]
'ROOT(ⒺBarrowman Method;[XN;CNN;CNT;XT;CNF;XF;CNR;XCP];[1_mm;1_1;1_1;1_mm;1_1;1_mm;1_1;1_mm])'
```

## Astronautics

### Geocentric

Erdzentrierte Umlaufbahnen, in zwei Untermenüs: [Stationary](#geocentric-/-stationary)
für Bahnen fester Geometrie und [Trajectory](#geocentric-/-trajectory) für Übergänge
zwischen Kreisbahnen.

### Heliocentric

Sonnenzentrierte Umlaufbahnen, in zwei Untermenüs: [Stationary](#heliocentric-/-stationary)
für stationäre Bedingungen und Librationspunkte und
[Trajectory](#heliocentric-/-trajectory) für interplanetare Übergänge und
Missionsanalyse.

### Stationary

Zwei Untermenüs von Astronautics heißen Stationary:
[Geocentric / Stationary](#geocentric-/-stationary) für erdzentrierte Bahnen fester
Geometrie und [Heliocentric / Stationary](#heliocentric-/-stationary) für
auf die Sonne bezogene stationäre Bedingungen und Librationspunkte.

### Trajectory

Zwei Untermenüs von Astronautics heißen Trajectory:
[Geocentric / Trajectory](#geocentric-/-trajectory) für Übergänge zwischen
kreisförmigen Erdumlaufbahnen und [Heliocentric / Trajectory](#heliocentric-/-trajectory)
für interplanetare Übergänge und Missionsanalyse.

### Geocentric / Stationary

Erdzentrierte (`♁`) Umlaufbahnen fester Geometrie, nach den Ergebnissen des Zweikörperproblems
(Kreisbahngeschwindigkeit, drittes Keplersches Gesetz, Drehimpuls, Vis-Viva-Gleichung). Die Radien
sind geozentrisch und auf `ⒸReq♁` bezogen.

Die Variablen des Abschnitts Geocentric / Stationary sind:

* `Δa`: Abnahme der großen Halbachse je Umlauf (Luftwiderstand)
* `ΔP`: Abnahme der Umlaufzeit je Umlauf (Luftwiderstand)
* `Δt`: Verstrichene Zeit
* `Δv`: Geschwindigkeitszunahme je Umlauf (Luftwiderstand) (Dim.: Geschwindigkeit)
* `ρa`: Luftdichte in Bahnhöhe (Dim.: Masse/Volumen, in SI: kg/m^3)
* `ν`: Wahre Anomalie
* `ν0`: Anfängliche wahre Anomalie
* `ω`: Argument des Perigäums
* `Ω`: Rektaszension des aufsteigenden Knotens (himmelsbezogen)
* `a`: Große Halbachse
* `Ad`: Widerstandsfläche (Stirnfläche)
* `argLat`: Argument der Breite (`ω`+`ν`)
* `Az`: Azimut bei Brennschluss
* `C`: Quadratischer Startparameter (`2·ⒸGM♁/(r1·v1²)`)
* `Cd`: Widerstandsbeiwert
* `dlon`: Längenzuwachs vom Knoten bis zum Brennschluss
* `dΩJ2`: Knotenregressionsrate durch J₂ (Dim.: Winkel/Zeit, in SI: °/d)
* `dΩM`: Knotenregressionsrate durch den Mond (Dim.: Winkel/Zeit, in SI: °/d)
* `dΩS`: Knotenregressionsrate durch die Sonne (Dim.: Winkel/Zeit, in SI: °/d)
* `dωJ2`: Apsidenpräzessionsrate durch J₂ (Dim.: Winkel/Zeit, in SI: °/d)
* `dωM`: Apsidenpräzessionsrate durch den Mond (Dim.: Winkel/Zeit, in SI: °/d)
* `dωS`: Apsidenpräzessionsrate durch die Sonne (Dim.: Winkel/Zeit, in SI: °/d)
* `Ea`: Exzentrische Anomalie
* `Ea0`: Anfängliche exzentrische Anomalie
* `ecc`: Exzentrizität (nicht `e`, das der Eulerschen Zahl vorbehalten ist)
* `fpa`: Bahnneigungswinkel (Flugbahnwinkel)
* `H`: Höhe über dem Äquatorradius
* `H1`: Höhe bei Brennschluss
* `Ha`: Apogäumshöhe
* `Hp`: Perigäumshöhe
* `Hs`: Skalenhöhe der Atmosphäre
* `inc`: Bahnneigung
* `lat`: Geografische Breite bei Brennschluss
* `Life`: Lebensdauer der Umlaufbahn
* `lon2`: Geografische Länge bei Brennschluss
* `lonAN`: Länge des aufsteigenden Knotens
* `M`: Mittlere Anomalie
* `M0`: Anfängliche mittlere Anomalie
* `msat`: Masse des Satelliten
* `n`: Umläufe pro Tag
* `P`: Umlaufzeit
* `r`: Geozentrischer Bahnradius (Kreisbahn)
* `r1`: Geozentrischer Radius bei Brennschluss
* `Ra`: Geozentrischer Radius im Apogäum
* `Rp`: Geozentrischer Radius im Perigäum
* `Rsoi`: Radius der Einflusssphäre
* `v`: Kreisbahngeschwindigkeit (Dim.: Geschwindigkeit)
* `v1`: Brennschlussgeschwindigkeit (Dim.: Geschwindigkeit)
* `Va`: Geschwindigkeit im Apogäum (Dim.: Geschwindigkeit)
* `Vc`: Bezugs-Kreisbahngeschwindigkeit beim Perigäumsradius (Dim.: Geschwindigkeit)
* `Vc1`: Kreisbahngeschwindigkeit beim Brennschlussradius (Dim.: Geschwindigkeit)
* `Vesc`: Fluchtgeschwindigkeit (Dim.: Geschwindigkeit)
* `Vp`: Geschwindigkeit im Perigäum (Dim.: Geschwindigkeit)
* `zen`: Zenitwinkel bei Brennschluss

* Quelle: [1] http://www.braeunig.us/space/problem.htm – Aufgaben 4.1–4.7, 4.25, 4.30.

#### Circular Orbit

Kreisbahngeschwindigkeit `v=√(ⒸGM♁/r)` und Umlaufzeit `P=2π√(r³/ⒸGM♁)`, mit `r=ⒸReq♁+H`.

![Conic Sections](img/ConicSections.bmp)

* Berechnung von `[v_m/s;P_s]` (Kreisbahngeschwindigkeit; Umlaufzeit) aus 1 bekannter Variable:
```rpl
H=200_km
@ Expecting [ v=7 784.28323 254 m/s P=5 309.59884 609 s ]
'ROOT(ⒺCircular Orbit;[v;P];[1_m/s;1_s])'
```

#### Geosynchronous Orbit

Umlaufzeit = Sterntag `ⒸProt♁`; das umgekehrte dritte Keplersche Gesetz liefert Radius, Höhe und
Geschwindigkeit (geostationär bei Bahnneigung = 0).

* Berechnung von `[r_km;H_km;v_m/s]` (Bahnradius; Höhe; Kreisbahngeschwindigkeit) aus 1 bekannter Variable:
```rpl
P=ⒸProt♁
@ Expecting [ r=42 164.16815 02 km H=35 786.06815 02 km v=3 074.65999 204 m/s ]
'ROOT(ⒺGeosynchronous Orbit;[r;H;v];[1_km;1_km;1_m/s])'
```

#### Elliptic Orbit Velocities

Geschwindigkeiten im Perigäum und Apogäum aus Drehimpuls und Energie: `Vp=√(2·ⒸGM♁·Ra/(Rp·(Ra+Rp)))`,
`Va` symmetrisch.

![Elliptic Kinematics](img/EllipticKinematics.bmp)

* Berechnung von `[Rp_km;Ra_km;Vp_m/s;Va_m/s]` (Perigäums- und Apogäumsradius; Geschwindigkeiten im Perigäum und Apogäum) aus 2 bekannten Variablen:
```rpl
Hp=250_km  Ha=500_km
@ Expecting [ Rp=6 628.1 km Ra=6 878.1 km Vp=7 826.30901 201 m/s Va=7 541.84422 479 m/s ]
'ROOT(ⒺElliptic Orbit Velocities;[Rp;Ra;Vp;Va];[1_km;1_km;1_m/s;1_m/s])'
```

#### Elliptic Orbit from Perigee State

Aus dem Zustand im Perigäum, über `Vc=√(ⒸGM♁/Rp)`: `a=ⒸGM♁/(2·Vc²−Vp²)`, `Ra=2a−Rp`,
`ecc=(Ra−Rp)/(Ra+Rp)`. (Vc zuerst → alle Subtraktionen in derselben Einheit.)

* Berechnung von `[Rp_km;Vc_m/s;a_km;Ra_km;Ha_km;ecc]` (Perigäumsradius; Bezugs-Kreisbahngeschwindigkeit; Große Halbachse; Apogäumsradius und -höhe; Exzentrizität) aus 2 bekannten Variablen:
```rpl
Hp=200_km  Vp=7850_m/s
@ Expecting [ Rp=6 578.1 km Vc=7 784.28323 254 m/s a=6 691.56040 037 km Ra=6 805.02080 075 km Ha=426.92080 0749 km ecc=1.69557 46281 2⁳⁻² ]
'ROOT(ⒺElliptic Orbit from Perigee State;[Rp;Vc;a;Ra;Ha;ecc];[1_km;1_m/s;1_km;1_km;1_km;1_1])'
```

#### Elliptic Orbit Apsides

Apsidenradien `Rp=a·(1−ecc)`, `Ra=a·(1+ecc)`; Höhen abzüglich `ⒸReq♁`.

* Berechnung von `[Rp_km;Ra_km;Hp_km;Ha_km]` (Perigäums- und Apogäumsradius; Perigäums- und Apogäumshöhe) aus 2 bekannten Variablen:
```rpl
a=6700_km  ecc=0.01
@ Expecting [ Rp=6 633. km Ra=6 767. km Hp=254.9 km Ha=388.9 km ]
'ROOT(ⒺElliptic Orbit Apsides;[Rp;Ra;Hp;Ha];[1_km;1_km;1_km;1_km])'
```

#### Escape Velocity

`Vesc=√(2·ⒸGM♁/r)` – um den Faktor √2 über der Kreisbahngeschwindigkeit.

* Berechnung von `[Vesc_m/s]` (Fluchtgeschwindigkeit) aus 1 bekannter Variable:
```rpl
H=200_km
@ Expecting [ Vesc=11 008.63892 08 m/s ]
'ROOT(ⒺEscape Velocity;[Vesc];[1_m/s])'
```

#### Earth’s Sphere Of Influence

`Rsoi=Dsp·(Mp/Ms)^(2/5)`, mit dem GM-Verhältnis `ⒸGM♁/ⒸGM☉` (G kürzt sich → keine Unsicherheit aus G).
Dieselbe Formel gilt für einen Mond (Mond↔Planet, Planet↔Sonne).

* Berechnung von `[Rsoi_km]` (Radius der Einflusssphäre) allein aus Konstanten:
```rpl
@ Expecting [ Rsoi=924 646.75636 9 km ]
'ROOT(ⒺEarth’s Sphere Of Influence;[Rsoi];[1_km])'
```

---

#### Launch to Orbit

Aus dem Zustand bei Brennschluss – Höhe `H1`, Geschwindigkeit `v1`, Zenitwinkel `zen` – liefert die
quadratische Startgleichung (Wurzeln von `Rp/r1`) Perigäum und Apogäum, dann `ecc`, die wahre Anomalie `ν`
und die große Halbachse `a`. `C=2·ⒸGM♁/(r1·v1²)`; kleinere Wurzel = `Rp`, größere = `Ra`.

![Launch to space](img/LaunchToSpace.bmp)

* Berechnung von `[r1_km;Vc1_m/s;C;Rp_km;Ra_km;Hp_km;Ha_km;a_km;ecc;ν_°]` aus `H1`, `v1`, `zen`:
```rpl
H1=250_km  v1=7900_m/s  zen=89_°
@ Expecting [ r1=6 628.1 km Vc1=7 754.86673 564 m/s C=1.92718 98121 3 Rp=6 601.71066 64 km Ra=7 174.97952 871 km Hp=223.61066 6398 km Ha=796.87952 8709 km a=6 888.34509 755 km ecc=0.04161 15085 84 ν=25.79753 14366 ° ]
'ROOT(ⒺLaunch to Orbit;[r1;Vc1;C;Rp;Ra;Hp;Ha;a;ecc;ν];[1_km;1_m/s;1_1;1_km;1_km;1_km;1_km;1_km;1_1;1_°])'
```

---

#### Orbit Orientation

Aus dem Azimut bei Brennschluss `Az`, der Breite `lat`, der Länge `lon2` und der wahren Anomalie `ν`:
`cos(inc)=cos(lat)·sin(Az)`; `argLat=atan(tan(lat)/cos(Az))=ω+ν`; `ω=argLat−ν`;
`dlon=atan(sin(lat)·tan(Az))`; Länge des aufsteigenden Knotens `lonAN=lon2−dlon`.
Das himmelsbezogene `Ω` ist die Ortssternzeit bei `lonAN` (siehe Zeitfunktionen).

![Orbital elements](img/OrbitalElements.bmp)

* Berechnung von `[inc_°;argLat_°;ω_°;dlon_°;lonAN_°;Ω_°]` aus `Az`, `lat`, `lon2`, `ν`:
```rpl
Az=86_°  lat=32_°  lon2=-60_°  ν=25.7975314366_°  JDbo=2451838.125
@ Expecting [ inc=32.22266 62584 ° argLat=83.63023 3328 ° ω=57.83270 18914 ° dlon=82.48282 4052 ° lonAN=-142.48282 4052 ° Ω=111.89567 8587 ° ]
'ROOT(ⒺOrbit Orientation;[inc;argLat;ω;dlon;lonAN;Ω];[1_°;1_°;1_°;1_°;1_°;1_°])'
```

---

#### Time in Elliptic 1

Zeit von `ν0` bis `ν`: exzentrische Anomalie `cos(Ea)=(ecc+cos ν)/(1+ecc·cos ν)`; mittlere Anomalie
`M=Ea−ecc·sin(Ea)` (in Grad über `180/π`); Umlaufzeit `P=2π√(a³/ⒸGM♁)`; `Δt=(M−M0)/360·P`.
(Der Zweig von `acos()` gilt für `ν` in 0…180°.)

* Berechnung von `[Ea0_°;Ea_°;M0_°;M_°;P_s;Δt_s]` aus `a`, `ecc`, `ν0`, `ν`:
```rpl
a=7500_km  ecc=0.1  ν0=30_°  ν=90_°
@ Expecting [ Ea0=27.24802 84436 ° Ea=84.26082 95227 ° M0=24.62477 94313 ° M=78.55997 14413 ° P=6 464.02307 884 s Δt=968.43979 4205 s ]
'ROOT(ⒺTime in Elliptic 1;[Ea0;Ea;M0;M;P;Δt];[1_°;1_°;1_°;1_°;1_s;1_s])'
```

#### Time in Elliptic 2

Wahre Anomalie nach `Δt`: `M=M0+Δt/P·360`; Kepler-Gleichung `Ea=M+ecc·sin(Ea)` (in Grad, gelöst mit `Root(...)`);
dann `ν` aus `Ea` über `→Polar(ℝ→ℂ(...))` (richtiger Quadrant).

* Berechnung von `[Ea0_°;M0_°;P_s;M_°;Ea_°;ν_°]` aus `a`, `ecc`, `ν0`, `Δt`:
```rpl
a=7500_km  ecc=0.1  ν0=90_°  Δt=1200_s
@ Expecting [ Ea0=84.26082 95227 ° M0=78.55997 14413 ° P=6 464.02307 884 s M=145.39141 5997 ° Ea=148.39413 3722 ° ν=151.28053 6894 ° ]
'ROOT(ⒺTime in Elliptic 2;[Ea0;M0;P;M;Ea;ν];[1_°;1_°;1_s;1_°;1_°;1_°])'
```

#### Elliptic Position

Bei der wahren Anomalie `ν`: Radius `r=a(1−ecc²)/(1+ecc·cos ν)`; Bahnneigungswinkel
`fpa=atan(ecc·sin ν/(1+ecc·cos ν))`; Geschwindigkeit `v=√(ⒸGM♁(2/r−1/a))` (Vis-Viva-Gleichung).

* Berechnung von `[r_km;fpa_°;v_m/s]` aus `a`, `ecc`, `ν`:
```rpl
a=7500_km  ecc=0.1  ν=225_°
@ Expecting [ r=7 989.97666 837 km fpa=-4.35131 59135 9 ° v=6 828.49836 178 m/s ]
'ROOT(ⒺElliptic Position;[r;fpa;v];[1_km;1_°;1_m/s])'
```

---

#### Luni Solar Perturbations

Säkulare Raten (°/Tag) von aufsteigendem Knoten und Perigäum durch Mond/Sonne, nahezu kreisförmige Bahn,
`n` Umläufe/Tag: `dΩ=−k·cos(inc)/n`, `dω=k'·(4−5·sin²inc)/n`.

* Berechnung von `[dΩM_°/d;dΩS_°/d;dωM_°/d;dωS_°/d]` aus `inc`, `n`:
```rpl
inc=51.6_°  n=15.5
@ Expecting [ dΩM=-1.35450 29015 1⁳⁻⁴ °/d dΩS=-6.17140 37524 4⁳⁻⁵ °/d dωM=1.01304 35959 9⁳⁻⁴ °/d dωS=4.61564 24195 9⁳⁻⁵ °/d ]
'ROOT(ⒺLuni Solar Perturbations;[dΩM;dΩS;dωM;dωS];[1_°/d;1_°/d;1_°/d;1_°/d])'
```

#### J2 Perturbations

Säkulare Raten (°/Tag) durch die Abplattung der Erde (`J₂`), `a` in km:
`dΩ=−2.06474E14·a^(−7/2)·cos(inc)·(1−ecc²)^(−2)`, `dω` mit `(4−5·sin²inc)`.

* Berechnung von `[dΩJ2_°/d;dωJ2_°/d]` aus `a`, `inc`, `ecc`:
```rpl
a=7500_km  inc=28.5_°  ecc=0.1
@ Expecting [ dΩJ2=-5.06732 85721 1 °/d dωJ2=8.25009 83471 3 °/d ]
'ROOT(ⒺJ2 Perturbations;[dΩJ2;dωJ2];[1_°/d;1_°/d])'
```

#### Atmospheric Drag

Abnahme je Umlauf für eine Kreisbahn (`v=√(ⒸGM♁/a)`): `Δa=−2π·Cd·Ad·ρa·a²/msat`;
`ΔP`, `Δv` ebenso; grobe Lebensdauer `Life=−Hs/Δa` (Umläufe). `ρa`, `Hs` aus einem
Atmosphärenmodell in der Höhe `H`.

* Berechnung von `[a_km;v_m/s;Δa_m;ΔP_s;Δv_m/s;Life]` aus `H`, `Cd`, `Ad`, `ρa`, `msat`, `Hs`:
```rpl
H=400_km  Cd=2.67  Ad=8_m↑2  ρa=2.62E-12_kg/m³  msat=1000_kg  Hs=58.2_km
@ Expecting [ a=6 778.1 km v=7 668.57870 369 m/s Δa=-16.15467 97044 m ΔP=-1.98543 00923 9⁳⁻² s Δv=9.13850 73063 3⁳⁻³ m/s Life=3 602.67124 232 ]
'ROOT(ⒺAtmospheric Drag;[a;v;Δa;ΔP;Δv;Life];[1_km;1_m/s;1_m;1_s;1_m/s;1_1])'
```

---

### Geocentric / Trajectory

Übergänge in der Bahnebene zwischen zwei geozentrischen Kreisbahnen (Radien aus Höhen über
`ⒸReq♁`). Geschwindigkeiten aus der Vis-Viva-Gleichung; die Gesamtkosten sind die Summe der beiden Manöver.

Die Variablen des Abschnitts Geocentric / Trajectory sind:

* `Δinc`: Winkel der Bahnebenenänderung
* `Δt`: Flugzeit entlang des Hyperbelbogens
* `Δθ`: Vorhaltewinkel zu einem koorbitalen Ziel
* `ΔV`: Geschwindigkeitsänderung (Dim.: Geschwindigkeit)
* `ΔV1`: Geschwindigkeitsänderung des ersten Manövers (Dim.: Geschwindigkeit)
* `ΔV2`: Geschwindigkeitsänderung des zweiten Manövers (Dim.: Geschwindigkeit)
* `ΔVA`: Abflugmanöver bei A (Dim.: Geschwindigkeit)
* `ΔVB`: Ankunftsmanöver bei B (Dim.: Geschwindigkeit)
* `ΔVT`: Gesamte Geschwindigkeitsänderung des Übergangs (Dim.: Geschwindigkeit)
* `ΔVtli`: Manöver für den translunaren Einschuss (Dim.: Geschwindigkeit)
* `ΔVtot`: Gesamte Geschwindigkeitsänderung (Dim.: Geschwindigkeit)
* `θ`: Winkel zwischen den beiden Bahnebenen
* `ν`: Wahre Anomalie bei Ankunft
* `ν0`: Anfängliche wahre Anomalie
* `Ωf`: Endgültige Rektaszension des aufsteigenden Knotens
* `Ωi`: Anfängliche Rektaszension des aufsteigenden Knotens
* `a`: Große Halbachse (negativ für eine Hyperbel)
* `a1`: x-Komponente der Einheitsnormalen der Anfangsbahnebene
* `a2`: y-Komponente der Einheitsnormalen der Anfangsbahnebene
* `a3`: z-Komponente der Einheitsnormalen der Anfangsbahnebene
* `ad`: Große Halbachse der Übergangsellipse zum Wiedereintritt
* `aph`: Große Halbachse der Phasenbahn
* `atx`: Große Halbachse der Übergangsbahn
* `AtoM`: Verhältnis von Fläche zu Masse (Dim.: Fläche/Masse, in SI: m^2/kg)
* `b1`: x-Komponente der Einheitsnormalen der Endbahnebene
* `b2`: y-Komponente der Einheitsnormalen der Endbahnebene
* `b3`: z-Komponente der Einheitsnormalen der Endbahnebene
* `CR`: Strahlungsdruckkoeffizient
* `cx`: x-Komponente des Vektors der Knotenlinie
* `cy`: y-Komponente des Vektors der Knotenlinie
* `cz`: z-Komponente des Vektors der Knotenlinie
* `dHmin`: Mindestanhebung der Friedhofsbahn über GEO
* `dmoon`: Entfernung Erde–Mond
* `Ea`: Exzentrische Anomalie
* `ecc`: Exzentrizität (nicht `e`, das der Eulerschen Zahl vorbehalten ist)
* `Fh`: Hyperbolische exzentrische Anomalie bei `ν`
* `Fh0`: Hyperbolische exzentrische Anomalie bei `ν0`
* `fpa`: Bahnneigungswinkel (Flugbahnwinkel)
* `H`: Bahnhöhe über dem Äquatorradius
* `H1`: Anfängliche Bahnhöhe
* `HA`: Höhe der Ausgangsbahn (innere Bahn)
* `HB`: Höhe der Zielbahn (äußere Bahn)
* `Hp`: Höhe der Parkbahn
* `hp`: Perigäumshöhe nach dem Wiedereintrittsmanöver
* `incf`: Endgültige Bahnneigung
* `inci`: Anfängliche Bahnneigung
* `latN1`: Breite des ersten Knotens
* `latN2`: Breite des zweiten Knotens
* `lonN1`: Länge des ersten Knotens
* `lonN2`: Länge des zweiten Knotens
* `M`: Mittlere Anomalie
* `Nrev`: Anzahl der Phasenumläufe
* `P`: Umlaufzeit
* `Pph`: Umlaufzeit der Phasenbahn
* `Ptgt`: Umlaufzeit der Zielbahn
* `r`: Bahnradius
* `r1`: Anfänglicher Bahnradius
* `rA`: Radius der Ausgangsbahn (innere Bahn)
* `rB`: Radius der Zielbahn (äußere Bahn)
* `rgeo`: Radius der geostationären Bahn
* `rgrave`: Radius der Friedhofsbahn
* `rp`: Perigäumsradius
* `TOF`: Flugzeit
* `tof`: Flugzeit (translunarer Übergang)
* `v1`: Kreisbahngeschwindigkeit auf der Anfangsbahn (Dim.: Geschwindigkeit)
* `va`: Geschwindigkeit im Apogäum der Phasenbahn (Dim.: Geschwindigkeit)
* `varr`: Geozentrische Ankunftsgeschwindigkeit am Mond (Dim.: Geschwindigkeit)
* `Vbo`: Brennschlussgeschwindigkeit (Dim.: Geschwindigkeit)
* `vcg`: Kreisbahngeschwindigkeit im GEO (Dim.: Geschwindigkeit)
* `vdo`: Geschwindigkeit nach dem Wiedereintrittsmanöver (Dim.: Geschwindigkeit)
* `Vesc`: Fluchtgeschwindigkeit (Dim.: Geschwindigkeit)
* `VfB`: Kreisbahngeschwindigkeit auf der Zielbahn (Dim.: Geschwindigkeit)
* `vgr`: Kreisbahngeschwindigkeit beim Radius der Friedhofsbahn (Dim.: Geschwindigkeit)
* `Vi`: Kreisbahngeschwindigkeit (Dim.: Geschwindigkeit)
* `ViA`: Kreisbahngeschwindigkeit auf der Ausgangsbahn (Dim.: Geschwindigkeit)
* `vinf`: Hyperbolische Überschussgeschwindigkeit (Dim.: Geschwindigkeit)
* `vp`: Geschwindigkeit im Perigäum der Übergangsbahn (Dim.: Geschwindigkeit)
* `vtli`: Geschwindigkeit nach dem translunaren Einschuss (Dim.: Geschwindigkeit)
* `VtxA`: Geschwindigkeit der Übergangsbahn bei A (Dim.: Geschwindigkeit)
* `VtxB`: Geschwindigkeit der Übergangsbahn bei B (Dim.: Geschwindigkeit)

#### Hohmann Transfer

Koplanarer Übergang minimaler Energie: `atx=(rA+rB)/2`; Manöver `ΔVA=VtxA−ViA`, `ΔVB=VfB−VtxB`;
`ΔVT=ΔVA+ΔVB`.

![Hohmann transfer](img/HohmannTransfer.bmp)

* Berechnung von `[rA_km;rB_km;atx_km;ViA_m/s;VfB_m/s;VtxA_m/s;VtxB_m/s;ΔVA_m/s;ΔVB_m/s;ΔVT_m/s]` aus `HA`, `HB`:
```rpl
HA=200_km  HB=35786.06815021_km
@ Expecting [ rA=6 578.1 km rB=42 164.16815 02 km atx=24 371.13407 51 km ViA=7 784.28323 254 m/s VfB=3 074.65999 204 m/s VtxA=10 238.88177 3 m/s VtxB=1 597.38448 891 m/s ΔVA=2 454.59854 043 m/s ΔVB=1 477.27550 313 m/s ΔVT=3 931.87404 357 m/s ]
'ROOT(ⒺHohmann Transfer;[rA;rB;atx;ViA;VfB;VtxA;VtxB;ΔVA;ΔVB;ΔVT];[1_km;1_km;1_km;1_m/s;1_m/s;1_m/s;1_m/s;1_m/s;1_m/s;1_m/s])'
```

#### One Tangent Burn

Schnellerer Übergang mit einem gewählten `atx` (> dem von Hohmann). Ellipse `ecc=1−rA/atx`; wahre Anomalie
`ν` und Bahnneigungswinkel `fpa` bei B; `ΔVB` nach dem Kosinussatz; Flugzeit nach
Kepler (`Ea`, `M`, `P`).

![Orbit altitude change](img/OrbitAltitudeChange.bmp)

* Berechnung von `[rA_km;rB_km;ecc;ν_°;fpa_°;ViA_m/s;VfB_m/s;VtxA_m/s;VtxB_m/s;ΔVA_m/s;ΔVB_m/s;ΔVT_m/s;Ea_°;M_°;P_s;TOF_s]` aus `HA`, `HB`, `atx`:
```rpl
HA=200_km  HB=35786.06815021_km  atx=30000_km
@ Expecting [ rA=6 578.1 km rB=42 164.16815 02 km ecc=0.78073 ν=157.67032 2313 ° fpa=46.87570 62536 ° ViA=7 784.28323 254 m/s VfB=3 074.65999 204 m/s VtxA=10 387.65858 55 m/s VtxB=2 370.73577 889 m/s ΔVA=2 603.37535 296 m/s ΔVB=2 260.16869 321 m/s ΔVT=4 863.54404 616 m/s Ea=121.28867 343 ° M=83.06197 14539 ° P=51 712.18463 07 s TOF=11 931.43334 34 s ]
'ROOT(ⒺOne Tangent Burn;[rA;rB;ecc;ν;fpa;ViA;VfB;VtxA;VtxB;ΔVA;ΔVB;ΔVT;Ea;M;P;TOF];[1_km;1_km;1_1;1_°;1_°;1_m/s;1_m/s;1_m/s;1_m/s;1_m/s;1_m/s;1_m/s;1_°;1_°;1_s;1_s])'
```

---

#### Simple Plane Change

Die Ebene einer Kreisbahn um `Δinc` bei fester Größe drehen: `ΔV=2·Vi·sin(Δinc/2)`,
mit `Vi=√(ⒸGM♁/r)`. Sehr kostspielig – dort ausführen, wo `Vi` am kleinsten ist.

![Orbit plane change](img/OrbitPlaneChange.bmp)

* Berechnung von `[r_km;Vi_m/s;ΔV_m/s]` aus `H`, `Δinc`:
```rpl
H=600_km  Δinc=8_°
@ Expecting [ r=6 978.1 km Vi=7 557.88484 727 m/s ΔV=1 054.42279 182 m/s ]
'ROOT(ⒺSimple Plane Change;[r;Vi;ΔV];[1_km;1_m/s;1_m/s])'
```

#### Combined Plane Change & Hohmann

Hohmann-Übergang zur geostationären Bahn, bei dem die ganze Bahnebenenänderung `Δinc` in das Apogäumsmanöver eingerechnet wird (nach dem
Kosinussatz): `ΔVB=√(VtxB²+VfB²−2·VtxB·VfB·cos Δinc)`. Günstiger, als beides getrennt auszuführen.

* Berechnung von `[rA_km;rB_km;atx_km;ViA_m/s;VfB_m/s;VtxA_m/s;VtxB_m/s;ΔVA_m/s;ΔVB_m/s;ΔVT_m/s]` aus `HA`, `HB`, `Δinc`:
```rpl
HA=200_km  HB=35786.06815021_km  Δinc=28_°
@ Expecting [ rA=6 578.1 km rB=42 164.16815 02 km atx=24 371.13407 51 km ViA=7 784.28323 254 m/s VfB=3 074.65999 204 m/s VtxA=10 238.88177 3 m/s VtxB=1 597.38448 891 m/s ΔVA=2 454.59854 043 m/s ΔVB=1 825.41190 327 m/s ΔVT=4 280.01044 371 m/s ]
'ROOT(ⒺCombined Plane Change & Hohmann;[rA;rB;atx;ViA;VfB;VtxA;VtxB;ΔVA;ΔVB;ΔVT];[1_km;1_km;1_km;1_m/s;1_m/s;1_m/s;1_m/s;1_m/s;1_m/s;1_m/s])'
```

#### Plane Change Between Orbits

Winkel `θ` zwischen zwei Bahnen (gegeben `inci,Ωi` und `incf,Ωf`) über das Skalarprodukt ihrer
Normalen; die beiden Schnittknoten über das Kreuzprodukt `(cx,cy,cz)`.

* Berechnung von `[a1;a2;a3;b1;b2;b3;θ_°;cx;cy;cz;latN1_°;lonN1_°;latN2_°;lonN2_°]` aus `inci`, `Ωi`, `incf`, `Ωf`:
```rpl
inci=30_°  Ωi=75_°  incf=32_°  Ωf=80_°
@ Expecting [ a1=0.12940 95225 51 a2=0.48296 29131 45 a3=0.86602 54037 84 b1=0.09201 95145 45 b2=0.52186 85998 87 b3=0.84804 80961 56 θ=3.25917 87194 3 ° cx=-4.23756 85933 5⁳⁻² cy=-0.03005 42619 84 cz=2.30927 53535 3⁳⁻² latN1=23.96543 77646 ° lonN1=125.34554 8282 ° latN2=-23.96543 77646 ° lonN2=305.34554 8282 ° ]
'ROOT(ⒺPlane Change Between Orbits;[a1;a2;a3;b1;b2;b3;θ;cx;cy;cz;latN1;lonN1;latN2;lonN2];[1_1;1_1;1_1;1_1;1_1;1_1;1_°;1_1;1_1;1_1;1_°;1_°;1_°;1_°])'
```

---

#### Hyperbolic Time of Flight

Für einen Hyperbelbogen (`a<0`, `ecc>1`) die Zeit zwischen zwei wahren Anomalien über die hyperbolische
exzentrische Anomalie `Fh`: `cosh(Fh)=(ecc+cos ν)/(1+ecc·cos ν)`;
`Δt=√((−a)³/ⒸGM♁)·((ecc·sinh Fh−Fh)−(ecc·sinh Fh0−Fh0))`. `Fh` ist eine reine Zahl.

![Conic sections](img/ConicSections.bmp)

* Berechnung von `[Fh0;Fh;Δt_s]` aus `a`, `ecc`, `ν0`, `ν`:
```rpl
a=-36000_km  ecc=1.1823  ν0=15_°  ν=120_°
@ Expecting [ Fh0=0.07613 86091 05 Fh=1.10023 10489 Δt=5 035.06871 43 s ]
'ROOT(ⒺHyperbolic Time of Flight;[Fh0;Fh;Δt];[1_1;1_1;1_s])'
```

#### Hyperbolic Excess Velocity

Im Unendlichen verbleibende Geschwindigkeit bei einer hyperbolischen Flucht: `vinf²=Vbo²−Vesc²`, mit der
örtlichen Fluchtgeschwindigkeit `Vesc=√(2·ⒸGM♁/r)` und `r=ⒸReq♁+H`.

![Hyperbolic excess velocity v∞](img/HyperbolicVelocityV∞.bmp)

* Berechnung von `[r_km;Vesc_m/s;vinf_m/s]` aus `H`, `Vbo`:
```rpl
H=200_km  Vbo=11500_m/s
@ Expecting [ r=6 578.1 km Vesc=11 008.63892 08 m/s vinf=3 325.63815 096 m/s ]
'ROOT(ⒺHyperbolic Excess Velocity;[r;Vesc;vinf];[1_km;1_m/s;1_m/s])'
```

---

#### Coplanar Phasing

Rendezvous mit einem um `Δθ` vorauslaufenden koorbitalen Ziel: Übergang in eine kleinere Phasenbahn
(Umlaufzeit `Pph=Ptgt·(1−Δθ/(360·Nrev))`, aufgeholt über `Nrev` Umläufe), `aph` aus `Pph` und
`ΔV=2·(v1−va)` (zwei Vis-Viva-Manöver am gemeinsamen Punkt). Auch zur Verlegung einer GEO-Position.

* Berechnung von `[r_km;v1_m/s;Ptgt_s;Pph_s;aph_km;va_m/s;ΔV_m/s]` aus `H`, `Δθ`, `Nrev`:
```rpl
H=400_km  Δθ=20_°  Nrev=3
@ Expecting [ r=6 778.1 km v1=7 668.57870 369 m/s Ptgt=5 553.57908 893 s Pph=5 450.73503 173 s aph=6 694.15933 177 km va=7 620.34738 297 m/s ΔV=96.46264 14344 m/s ]
'ROOT(ⒺCoplanar Phasing;[r;v1;Ptgt;Pph;aph;va;ΔV];[1_km;1_m/s;1_s;1_s;1_km;1_m/s;1_m/s])'
```

#### Controlled Deorbit

Ende der Lebensdauer / Trümmerbeseitigung: Ein einzelnes rückläufiges Manöver in der Höhe `H1` senkt das
Perigäum für den Wiedereintritt auf `hp`. `ad=(r1+rp)/2`, `ΔV=v1−vdo` (Vis-Viva am Manöverpunkt).

* Berechnung von `[r1_km;rp_km;ad_km;v1_m/s;vdo_m/s;ΔV_m/s]` aus `H1`, `hp`:
```rpl
H1=400_km  hp=50_km
@ Expecting [ r1=6 778.1 km rp=6 428.1 km ad=6 603.1 km v1=7 668.57870 369 m/s vdo=7 566.27730 33 m/s ΔV=102.30140 0385 m/s ]
'ROOT(ⒺControlled Deorbit;[r1;rp;ad;v1;vdo;ΔV];[1_km;1_km;1_km;1_m/s;1_m/s;1_m/s])'
```

#### GEO Graveyard Disposal

Einen GEO-Satelliten in die Entsorgungszone („Friedhofsbahn“) anheben. IADC-Mindestanhebung
`dHmin=235+1000·CR·(A/m)` km; dann ein Hohmann-Übergang mit zwei Manövern von `rgeo` nach `rgrave`. Nur
einige m/s – daher Entsorgung oberhalb des GEO statt Wiedereintritt.

* Berechnung von `[rgeo_km;dHmin_km;rgrave_km;atx_km;vcg_m/s;vp_m/s;vgr_m/s;va_m/s;ΔV1_m/s;ΔV2_m/s;ΔVtot_m/s]` aus `CR`, `AtoM`:
```rpl
CR=1.3  AtoM=0.015
@ Expecting [ rgeo=42 164.16815 02 km dHmin=254.5 km rgrave=42 418.66815 02 km atx=42 291.41815 02 km vcg=3 074.65999 204 m/s vp=3 079.28216 642 m/s vgr=3 065.42257 097 m/s va=3 060.80734 518 m/s ΔV1=4.62217 43810 9 m/s ΔV2=4.61522 57856 1 m/s ΔVtot=9.23740 01667 m/s ]
'ROOT(ⒺGEO Graveyard Disposal;[rgeo;dHmin;rgrave;atx;vcg;vp;vgr;va;ΔV1;ΔV2;ΔVtot];[1_km;1_km;1_km;1_km;1_m/s;1_m/s;1_m/s;1_m/s;1_m/s;1_m/s;1_m/s])'
```

#### Translunar Injection

Einschuss aus einer Parkbahn `Hp` auf einen geozentrischen Übergang, dessen Apogäum die Entfernung
des Mondes `dmoon` erreicht (vereinfachte Patched-Conic-Methode). `ΔVtli=vtli−v1`; `tof=π·√(atx³/ⒸGM♁)` (≈5 d);
`varr` ist die geozentrische Geschwindigkeit bei Ankunft.

* Berechnung von `[r1_km;atx_km;v1_m/s;vtli_m/s;ΔVtli_m/s;varr_m/s;tof_s]` aus `Hp`, `dmoon`:
```rpl
Hp=185_km  dmoon='Ⓒa☽'
@ Expecting [ r1=6 563.1 km atx=195 481.05 km v1=7 793.17366 605 m/s vtli=10 928.31355 71 m/s ΔVtli=3 135.13989 107 m/s varr=186.58637 173 m/s tof=430 068.86450 5 s ]
'ROOT(ⒺTranslunar Injection;[r1;atx;v1;vtli;ΔVtli;varr;tof];[1_km;1_km;1_m/s;1_m/s;1_m/s;1_m/s;1_s])'
```

---

### Heliocentric / Stationary

Auf die Sonne bezogene (`☉`) stationäre Bedingungen und Librationspunkte: die Bedingung der Knotenregression für sonnensynchrone Bahnen, die kollinearen Lagrange-Punkte und die Halo-Bahn des JWST am Lagrange-Punkt L2 von Sonne und Erde.

Die Variablen des Abschnitts Heliocentric / Stationary sind:

* `a`: Große Halbachse
* `dSunL2`: Entfernung Sonne–L2
* `dΩsun`: Knotenregressionsrate passend zur Sonne (Dim.: Winkel/Zeit, in SI: °/d)
* `ecc`: Exzentrizität (nicht `e`, das der Eulerschen Zahl vorbehalten ist)
* `H`: Bahnhöhe über dem Äquatorradius
* `inc`: Bahnneigung
* `P`: Umlaufzeit
* `PL2`: Umlaufzeit um die Sonne bei L2
* `rapp`: Erste Näherung der Entfernung von L1/L2 zur Erde
* `rL1`: Entfernung des Punkts L1 von Sonne und Erde zur Erde
* `rL2`: Entfernung des Punkts L2 von Sonne und Erde zur Erde
* `VL2`: Heliozentrische Geschwindigkeit bei L2 (Dim.: Geschwindigkeit)

#### Sun Synchronous Orbit

Bahnneigung, bei der der Knoten über J2 mit der Rate der Sonne (360°/Jahr) präzediert, sodass die
Ortssonnenzeit fest ist: `inc=acos(dΩsun/(coeffJ2·a^(−7/2)·(1−ecc²)^(−2)))`, erfordert `inc>90°`.

* Berechnung von `[a_km;dΩsun_°/d;inc_°;P_s]` aus `H`, `ecc`:
```rpl
H=700_km  ecc=0
@ Expecting [ a=7 078.1 km dΩsun=0.98564 73320 99 °/d inc=98.18778 45391 ° P=5 926.33291 292 s ]
'ROOT(ⒺSun Synchronous Orbit;[a;dΩsun;inc;P];[1_km;1_°/d;1_°;1_s])'
```

#### Collinear Lagrange Points

L1/L2 von Sonne und Erde aus dem Gleichgewicht im rotierenden System (Schwerkraft der Sonne + Schwerkraft der
Erde = Fliehkraft). `rapp=Ⓒa♁·(ⒸGM♁/3ⒸGM☉)^⅓`; `rL1`/`rL2` implizit gelöst. Das JWST befindet sich bei L2.

* Berechnung von `[rapp_km;rL2_km;rL1_km]` (allein aus Konstanten):
```rpl
@ Expecting [ rapp=1 496 558.48134 km rL2=1 501 531.72084 km rL1=1 491 550.96228 km ]
'ROOT(ⒺCollinear Lagrange Points;[rapp;rL2;rL1];[1_km;1500000_km;1500000_km])'
```

#### JWST at Sun Earth L2

Geometrie von L2: `dSunL2=Ⓒa♁+rL2`, Umlaufzeit um die Sonne `PL2=2π√(Ⓒa♁³/(ⒸGM☉+ⒸGM♁))` (≈1 Jahr, sodass
es der Erde folgt), heliozentrische Geschwindigkeit `VL2`. Die reale Halo-Bahn ist eine periodische Dreikörperbahn.

* Berechnung von `[dSunL2_km;PL2_s;VL2_m/s]` aus `rL2`:
```rpl
rL2=1501531.72084_km
@ Expecting [ dSunL2=151 099 402.421 km PL2=31 558 148.6281 s VL2=30 083.68952 19 m/s ]
'ROOT(ⒺJWST at Sun Earth L2;[dSunL2;PL2;VL2];[1_km;1_s;1_m/s])'
```

---

### Heliocentric / Trajectory

Sonnenzentrierte (`☉`) interplanetare Übergänge und Missionsanalyse: heliozentrische Hohmann- und Ein-Tangenten-Übergänge, Abflug- und Ankunftshyperbeln, Swing-by-Manöver, Startfenster und Patched-Conic-Abschlussrechnungen für Missionen.

Die Variablen des Abschnitts Heliocentric / Trajectory sind:

* `Δν`: Änderung der wahren Anomalie beim Übergang
* `ΔVinj`: Einschussmanöver auf die Abflughyperbel (Dim.: Geschwindigkeit)
* `φ`: Phasenwinkel beim Abflug (Vorhaltewinkel des Ziels)
* `ν`: Wahre Anomalie bei Ankunft
* `ωt`: Mittlere Winkelgeschwindigkeit des Zielplaneten (Dim.: Winkel/Zeit, in SI: °/s)
* `ρa`: Luftdichte in der Abstiegshöhe (Dim.: Masse/Volumen, in SI: kg/m^3)
* `a`: Große Halbachse der Ankunftshyperbel (negativ)
* `abe1`: Große Halbachse des ersten bielliptischen Übergangs
* `abe2`: Große Halbachse des zweiten bielliptischen Übergangs
* `acap`: Große Halbachse der Einfangbahn
* `Ad`: Widerstandsfläche (Stirnfläche)
* `aEM`: Große Halbachse des Übergangs Erde–Merkur
* `aES`: Große Halbachse des Übergangs Erde–Saturn
* `aEV`: Große Halbachse des Übergangs Erde–Venus
* `amax`: Maximale Verzögerung beim Eintritt (Dim.: Beschleunigung, in SI: m/s^2)
* `amaxg`: Maximale Verzögerung beim Eintritt in g
* `aobj`: Große Halbachse der Bahn des ankommenden Objekts
* `atx`: Große Halbachse der Übergangsbahn
* `atxJ`: Große Halbachse des Übergangs zum Jupitersystem
* `atxS`: Große Halbachse des Übergangs zum Saturnsystem
* `bimp`: Stoßparameter (Zielabstand)
* `C3`: Charakteristische Energie (Dim.: Geschwindigkeit^2, in SI: km^2/s^2)
* `Cd`: Widerstandsbeiwert
* `dgain`: Δv-Ersparnis des bielliptischen Übergangs gegenüber Hohmann (Dim.: Geschwindigkeit)
* `dmiss`: Angestrebter Vorbeiflugabstand
* `dOmega`: Knotenversatz zur Zielebene
* `dSunL2`: Entfernung Sonne–L2
* `dturn`: Hyperbolischer Ablenkwinkel
* `dv1`: Erstes Manöver (Dim.: Geschwindigkeit)
* `dv2`: Zweites Manöver (Dim.: Geschwindigkeit)
* `dv3`: Drittes Manöver (Dim.: Geschwindigkeit)
* `dvBE`: Gesamtes bielliptisches Δv (Dim.: Geschwindigkeit)
* `dVdep`: Einschussmanöver beim Abflug (Dim.: Geschwindigkeit)
* `dVesc`: Fluchtmanöver aus der Parkbahn (Dim.: Geschwindigkeit)
* `dvH`: Gesamtes Hohmann-Δv (Dim.: Geschwindigkeit)
* `dVint`: Abfang-Δv relativ zur Erde (Dim.: Geschwindigkeit)
* `dVtot`: Gesamte Geschwindigkeitsänderung (Dim.: Geschwindigkeit)
* `Ea`: Exzentrische Anomalie
* `ecc`: Exzentrizität (nicht `e`, das der Eulerschen Zahl vorbehalten ist)
* `eccV`: Exzentrizität der Vorbeiflughyperbel an der Venus
* `eobj`: Bahnexzentrizität des ankommenden Objekts
* `fpa`: Bahnneigungswinkel (Flugbahnwinkel)
* `fpaP`: Heliozentrischer Flugbahnwinkel des Planeten
* `fpaSf`: Abgehender Flugbahnwinkel des Raumfahrzeugs
* `fpaSi`: Ankommender Flugbahnwinkel des Raumfahrzeugs
* `gam`: Winkel der Annäherungsasymptote
* `gmars`: Oberflächenschwerebeschleunigung des Mars (Dim.: Beschleunigung, in SI: m/s^2)
* `H`: Höhe der Parkbahn (Abflughyperbel)
* `Hp`: Höhe der Parkbahn
* `Hs`: Skalenhöhe der Atmosphäre
* `JD0`: Julianisches Bezugsdatum
* `LST`: Ortssternzeit
* `lonE`: Östliche Länge des Startplatzes
* `MOI`: Einschussmanöver in die Marsumlaufbahn (Dim.: Geschwindigkeit)
* `MOIsat`: Einschussmanöver in die Saturnumlaufbahn (Dim.: Geschwindigkeit)
* `msat`: Masse des Raumfahrzeugs
* `OmegaT`: Rektaszension des aufsteigenden Knotens der Zielbahn
* `P1`: Umlaufzeit des inneren Planeten
* `P2`: Umlaufzeit des äußeren Planeten
* `PL2`: Umlaufzeit um die Sonne bei L2
* `r0`: Radius der Parkbahn
* `rA`: Bahnradius des Abflugplaneten
* `rapo`: Apoapsisradius der Einfangbahn
* `rB`: Bahnradius des Zielplaneten
* `rEar`: Bahnradius der Erde
* `rL2`: Entfernung des Punkts L2 von Sonne und Erde zur Erde
* `rm`: Radius der Einfangbahn am Zielplaneten
* `rMars`: Bahnradius des Mars
* `rmars`: Physischer Radius des Mars
* `rMe`: Bahnradius des Merkur
* `rmoon`: Bahnradius des Zielmonds
* `rp`: Periapsis-/Parkbahnradius
* `rpV`: Periapsisradius des Venus-Vorbeiflugs
* `rSa`: Bahnradius des Saturn
* `rstar`: Radius des fernen Umkehrpunkts beim bielliptischen Übergang
* `rV`: Bahnradius der Venus
* `rX`: Radius, bei dem das Objekt die Erdbahn kreuzt
* `TEI`: Trans-Erde-Einschussmanöver (Dim.: Geschwindigkeit)
* `thf`: Richtungswinkel der abgehenden Relativgeschwindigkeit
* `thi`: Richtungswinkel der ankommenden Relativgeschwindigkeit
* `TMI`: Trans-Mars-Einschussmanöver (Dim.: Geschwindigkeit)
* `TOF`: Flugzeit
* `tofd`: Flugzeit des Übergangs (Abflugphasierung)
* `Tsyn`: Synodische Periode
* `turnV`: Ablenkwinkel beim Venus-Vorbeiflug
* `twait`: Wartezeit bis zum Startfenster
* `Varr`: Heliozentrische Ankunftsgeschwindigkeit (Dim.: Geschwindigkeit)
* `Vcap`: Periapsisgeschwindigkeit der Einfangbahn (Dim.: Geschwindigkeit)
* `Vcirc`: Kreisbahngeschwindigkeit auf der Parkbahn (Dim.: Geschwindigkeit)
* `VcsA`: Kreisbahngeschwindigkeit des Abflugplaneten (Dim.: Geschwindigkeit)
* `VcsB`: Kreisbahngeschwindigkeit des Zielplaneten (Dim.: Geschwindigkeit)
* `vEarth`: Heliozentrische Geschwindigkeit der Erde (Dim.: Geschwindigkeit)
* `Ventry`: Eintrittsgeschwindigkeit in die Atmosphäre (Dim.: Geschwindigkeit)
* `vfly`: Vorbeifluggeschwindigkeit (Begegnungsgeschwindigkeit) (Dim.: Geschwindigkeit)
* `Vhyp`: Hyperbolische Ankunftsgeschwindigkeit in der Periapsis (Dim.: Geschwindigkeit)
* `vinf`: Hyperbolische Überschussgeschwindigkeit (Dim.: Geschwindigkeit)
* `vinfA`: Überschussgeschwindigkeit bei Ankunft (Dim.: Geschwindigkeit)
* `vinfD`: Überschussgeschwindigkeit beim Abflug (Dim.: Geschwindigkeit)
* `vinfEar`: Überschussgeschwindigkeit bei Ankunft an der Erde (Dim.: Geschwindigkeit)
* `vinfMars`: Überschussgeschwindigkeit beim Abflug vom Mars (Dim.: Geschwindigkeit)
* `vinfMe`: Überschussgeschwindigkeit am Merkur (Dim.: Geschwindigkeit)
* `vinfSa`: Überschussgeschwindigkeit am Saturn (Dim.: Geschwindigkeit)
* `vinfV`: Überschussgeschwindigkeit an der Venus (Dim.: Geschwindigkeit)
* `VL2`: Heliozentrische Geschwindigkeit bei L2 (Dim.: Geschwindigkeit)
* `Vmoon`: Kreisbahngeschwindigkeit des Mondes (Dim.: Geschwindigkeit)
* `Vo`: Periapsisgeschwindigkeit auf der Abflughyperbel (Dim.: Geschwindigkeit)
* `vobj`: Heliozentrische Geschwindigkeit des ankommenden Objekts (Dim.: Geschwindigkeit)
* `Vpark`: Kreisbahngeschwindigkeit der Parkbahn (Dim.: Geschwindigkeit)
* `Vplanet`: Heliozentrische Geschwindigkeit des Planeten (Dim.: Geschwindigkeit)
* `Vpln`: Heliozentrische Geschwindigkeit des Planeten beim Vorbeiflug (Dim.: Geschwindigkeit)
* `VPx`: Geschwindigkeit des Planeten, x-Komponente (Dim.: Geschwindigkeit)
* `VPy`: Geschwindigkeit des Planeten, y-Komponente (Dim.: Geschwindigkeit)
* `vr`: Radiale Geschwindigkeitskomponente (Dim.: Geschwindigkeit)
* `Vrfx`: Abgehende Relativgeschwindigkeit, x-Komponente (Dim.: Geschwindigkeit)
* `Vrfy`: Abgehende Relativgeschwindigkeit, y-Komponente (Dim.: Geschwindigkeit)
* `Vrix`: Ankommende Relativgeschwindigkeit, x-Komponente (Dim.: Geschwindigkeit)
* `Vriy`: Ankommende Relativgeschwindigkeit, y-Komponente (Dim.: Geschwindigkeit)
* `VSf`: Abgehende heliozentrische Geschwindigkeit des Raumfahrzeugs (Dim.: Geschwindigkeit)
* `VSfx`: Abgehende Geschwindigkeit des Raumfahrzeugs, x-Komponente (Dim.: Geschwindigkeit)
* `VSfy`: Abgehende Geschwindigkeit des Raumfahrzeugs, y-Komponente (Dim.: Geschwindigkeit)
* `VSi`: Ankommende heliozentrische Geschwindigkeit des Raumfahrzeugs (Dim.: Geschwindigkeit)
* `VSix`: Ankommende Geschwindigkeit des Raumfahrzeugs, x-Komponente (Dim.: Geschwindigkeit)
* `VSiy`: Ankommende Geschwindigkeit des Raumfahrzeugs, y-Komponente (Dim.: Geschwindigkeit)
* `Vsun`: Örtliche Fluchtgeschwindigkeit aus dem Sonnensystem (Dim.: Geschwindigkeit)
* `vt`: Tangentiale Geschwindigkeitskomponente (Dim.: Geschwindigkeit)
* `vterm`: Sinkgeschwindigkeit im Endanflug (Endgeschwindigkeit) (Dim.: Geschwindigkeit)
* `VtxA`: Übergangsgeschwindigkeit beim Abflug (Dim.: Geschwindigkeit)
* `VtxB`: Übergangsgeschwindigkeit bei Ankunft (Dim.: Geschwindigkeit)

#### Heliocentric Hohmann Transfer

Heliozentrischer Übergang minimaler Energie zwischen den Planetenbahnen `rA` und `rB`: Übergang
`atx=(rA+rB)/2`, Kreisbahngeschwindigkeiten der Planeten `Vcs=√(ⒸGM☉/r)`, Übergangsgeschwindigkeiten nach
Vis-Viva und `vinf=|Vtx−Vcs|` an jedem Ende (speist die Abflug- und Ankunftshyperbeln). `TOF=π·√(atx³/ⒸGM☉)`.

![Heliocentric Hohmann Earth→Mars](img/HohmannTransferEarthToMars.bmp)

* Berechnung von `[atx_au;VcsA_m/s;VcsB_m/s;VtxA_m/s;VtxB_m/s;vinfD_m/s;vinfA_m/s;TOF_s]` aus `rA`, `rB`:
```rpl
rA='Ⓒa♁'  rB='Ⓒa♂'
@ Expecting [ atx=1.26183 97204 9 au VcsA=29 784.69182 97 m/s VcsB=24 129.38801 33 m/s VtxA=32 729.38296 23 m/s VtxB=21 480.49129 1 m/s vinfD=2 944.69113 264 m/s vinfA=2 648.89672 221 m/s TOF=22 366 007.4343 s ]
'ROOT(ⒺHeliocentric Hohmann Transfer;[atx;VcsA;VcsB;VtxA;VtxB;vinfD;vinfA;TOF];[1_au;1_m/s;1_m/s;1_m/s;1_m/s;1_m/s;1_m/s;1_s])'
```

#### One Tangent Interplanetary Transfer

Übergang schneller als Hohmann mit einem gewählten `atx`: `ecc=1−rA/atx`, wahre Anomalie bei Ankunft
`ν=acos((atx(1−ecc²)/rB−1)/ecc)`, exzentrische Anomalie `Ea` und `TOF` aus der Kepler-Gleichung.

![One-tangent interplanetary transfer](img/OneTangentBurnEarthToMars.bmp)

* Berechnung von `[ecc;ν_°;Ea_°;TOF_s]` aus `rA`, `rB`, `atx`:
```rpl
rA='Ⓒa♁'  rB='Ⓒa♂'  atx=1.3_au
@ Expecting [ ecc=0.23076 92307 69 ν=146.41173 0654 ° Ea=138.21050 0084 ° TOF=16 813 447.6987 s ]
'ROOT(ⒺOne Tangent Interplanetary Transfer;[ecc;ν;Ea;TOF];[1_1;1_°;1_°;1_s])'
```

#### Departure Phase Angle

Winkel, um den der Zielplanet beim Abflug vorauslaufen muss: `φ=Δν−ωt·tofd`, mit `Δν` der
Änderung der wahren Anomalie beim Übergang und `ωt` der mittleren Winkelgeschwindigkeit des Ziels.

* Berechnung von `[φ_°]` aus `Δν`, `ωt`, `tofd`:
```rpl
Δν=146.488_°  ωt=0.5240_°/d  tofd=194.77_d
@ Expecting [ φ=44.42852 ° ]
'ROOT(ⒺDeparture Phase Angle;[φ];[1_°])'
```

---

#### Departure Hyperbola & Injection

Aus einer Parkbahn `H` und der erforderlichen Überschussgeschwindigkeit `vinf`: Periapsisgeschwindigkeit
`Vo=√(vinf²+2·ⒸGM♁/r0)`, Einschuss `ΔVinj=Vo−√(ⒸGM♁/r0)` und charakteristische Energie
`C3=vinf²`.

![Departure hyperbola](img/HyperbolicParameters.bmp)

* Berechnung von `[r0_km;Vo_m/s;Vcirc_m/s;ΔVinj_m/s;C3_km²/s²]` aus `vinf`, `H`:
```rpl
vinf=3683_m/s  H=200_km
@ Expecting [ r0=6 578.1 km Vo=11 608.38575 72 m/s Vcirc=7 784.28323 254 m/s ΔVinj=3 824.10252 47 m/s C3=13.56448 9 km↑2/s↑2 ]
'ROOT(ⒺDeparture Hyperbola & Injection;[r0;Vo;Vcirc;ΔVinj;C3];[1_km;1_m/s;1_m/s;1_m/s;1_km²/s²])'
```

#### Arrival Hyperbola

Annäherungshyperbel am Zielplaneten aus `vinf` und einem angestrebten Vorbeiflugabstand `dmiss`:
Stoßparameter `bimp=dmiss·sin(gam)`, `a=−ⒸGM♂/vinf²` (<0), `ecc=√(1+bimp²/a²)` (>1),
größte Annäherung `rp=a(1−ecc)`, Ablenkwinkel `dturn=2·asin(1/ecc)`.

![Arrival hyperbola](img/HyperbolicTrajectory.bmp)

* Berechnung von `[bimp_km;a_km;ecc;rp_km;dturn_°]` aus `vinf`, `dmiss`, `gam`:
```rpl
vinf=2438.2_m/s  dmiss=18500_km  gam=150.451_°
@ Expecting [ bimp=9 123.60278 285 km a=-7 204.31927 146 km ecc=1.61362 55894 7 rp=4 420.75465 968 km dturn=76.59173 79349 ° ]
'ROOT(ⒺArrival Hyperbola;[bimp;a;ecc;rp;dturn];[1_km;1_km;1_1;1_km;1_°])'
```

---

#### Gravity Assist Swing By

Planetenvorbeiflug: Die Geschwindigkeit des Raumfahrzeugs relativ zum Planeten behält ihren Betrag
`vinf`, dreht sich aber um den hyperbolischen Ablenkwinkel `dturn=−2·asin(1/ecc)`. Die ankommenden
Geschwindigkeiten in X und Y bezogen auf die Geschwindigkeit des Planeten zerlegen, drehen und wieder
zusammensetzen. `thi`/`fpaSf` benötigen `arg(→Polar(ℝ→ℂ(x;y)))` für den richtigen Quadranten.

* Berechnung von `[…19 unknowns…]` aus `Vpln`, `fpaP`, `VSi`, `fpaSi`, `dmiss`:
```rpl
Vpln=12740_m/s  fpaP=2.40_°  VSi=9470_m/s  fpaSi=39.2_°  dmiss=-2500000_km
@ Expecting [ VPx=12 728.82485 55 m/s VPy=533.49582 851 m/s VSix=7 338.72430 803 m/s VSiy=5 985.31749 624 m/s Vrix=-5 390.10054 743 m/s Vriy=5 451.82166 773 m/s vinf=7 666.52094 552 m/s thi=134.67382 8918 ° bimp=-1 777 801.72599 km a=-2 155 429.39553 km ecc=1.29626 29999 3 dturn=-100.96826 292 ° thf=33.70556 59978 ° Vrfx=6 377.78044 473 m/s Vrfy=4 254.34601 401 m/s VSfx=19 106.60530 02 m/s VSfy=4 787.84184 252 m/s VSf=19 697.35504 09 m/s fpaSf=14.06782 26183 ° ]
'ROOT(ⒺGravity Assist Swing By;[VPx;VPy;VSix;VSiy;Vrix;Vriy;vinf;thi;bimp;a;ecc;dturn;thf;Vrfx;Vrfy;VSfx;VSfy;VSf;fpaSf];[1_m/s;1_m/s;1_m/s;1_m/s;1_m/s;1_m/s;1_m/s;1_°;1_km;1_km;1_1;1_°;1_°;1_m/s;1_m/s;1_m/s;1_m/s;1_m/s;1_°])'
```

---

#### Patched Conic Mission Capstone

Vollständiges interplanetares Δv-Budget: heliozentrischer Hohmann-Übergang → `vinfD`/`vinfA` → Abflughyperbel
(`TMI` aus einer Parkbahn) + Einfang bei Ankunft (`MOI` in `rm`). `dVtot=TMI+MOI`.

* Berechnung von `[atx_au;VcsA_m/s;VtxA_m/s;vinfD_m/s;VcsB_m/s;VtxB_m/s;vinfA_m/s;r0_km;Vo_m/s;TMI_m/s;Varr_m/s;MOI_m/s;dVtot_m/s;TOF_s]` aus `rA`, `rB`, `Hp`, `rm`:
```rpl
rA='Ⓒa♁'  rB='Ⓒa♂'  Hp=200_km  'ⒸReq♂+500_km' →NUM 'rm' STO
@ Expecting [ atx=1.26183 97204 9 au VcsA=29 784.69182 97 m/s VtxA=32 729.38296 23 m/s vinfD=2 944.69113 264 m/s VcsB=24 129.38801 33 m/s VtxB=21 480.49129 1 m/s vinfA=2 648.89672 221 m/s r0=6 578.1 km Vo=11 395.67184 31 m/s TMI=3 611.38861 055 m/s Varr=5 385.28963 704 m/s MOI=2 069.81903 47 m/s dVtot=5 681.20764 526 m/s TOF=22 366 007.4343 s ]
'ROOT(ⒺPatched Conic Mission Capstone;[atx;VcsA;VtxA;vinfD;VcsB;VtxB;vinfA;r0;Vo;TMI;Varr;MOI;dVtot;TOF];[1_au;1_m/s;1_m/s;1_m/s;1_m/s;1_m/s;1_m/s;1_km;1_m/s;1_m/s;1_m/s;1_m/s;1_m/s;1_s])'
```

#### Synodic Period & Launch Window

Zeit zwischen Startfenstern zu einem Planeten: `Tsyn=1/|1/P1−1/P2|`, mit Umlaufzeiten aus mittleren
Entfernungen. Erde–Mars ≈ 780 d.

* Berechnung von `[P1_d;P2_d;Tsyn_d]` aus `rA`, `rB`:
```rpl
rA='Ⓒa♁'  rB='Ⓒa♂'
@ Expecting [ P1=365.25689 8384 d P2=686.97168 7142 d Tsyn=779.94906 1999 d ]
'ROOT(ⒺSynodic Period & Launch Window;[P1;P2;Tsyn];[1_d;1_d;1_d])'
```

#### Bi Elliptic vs Hohmann

Einen Hohmann-Übergang (`dvH`) mit einem bielliptischen Übergang über einen fernen Umkehrpunkt `rstar` (`dvBE`) vergleichen.
Der bielliptische gewinnt (`dgain>0`) bei Radienverhältnissen über ≈11,94, um den Preis einer viel längeren Dauer.

![Bi-elliptic](img/BiEllipticTransfer.bmp)

* Berechnung von `[atx_au;dvH_m/s;abe1_au;abe2_au;dv1_m/s;dv2_m/s;dv3_m/s;dvBE_m/s;dgain_m/s]` aus `rA`, `rB`, `rstar`:
```rpl
rA='Ⓒa♁'  rB='Ⓒa♆'  rstar=50_au
@ Expecting [ atx=15.52381 00949 au dvH=15 707.85453 85 m/s abe1=25.5 au abe2=40.02381 00949 au dv1=11 922.21894 83 m/s dv2=2 815.53461 655 m/s dv3=639.54282 2258 m/s dvBE=15 377.29638 71 m/s dgain=330.55815 1368 m/s ]
'ROOT(ⒺBi Elliptic vs Hohmann;[atx;dvH;abe1;abe2;dv1;dv2;dv3;dvBE;dgain];[1_au;1_m/s;1_au;1_au;1_m/s;1_m/s;1_m/s;1_m/s;1_m/s])'
```

#### Solar System Escape

Δv zum Verlassen des Sonnensystems aus der Bahn eines Planeten: `vinf=Vsun−Vplanet` (mit
`Vsun=√(2ⒸGM☉/rA)`), dann `dVesc` aus einer Parkbahn und `C3=vinf²`. Der Oberth-Effekt
bewirkt `dVesc≪vinf`.

* Berechnung von `[Vsun_m/s;Vplanet_m/s;vinf_m/s;r0_km;Vo_m/s;dVesc_m/s;C3_km²/s²]` aus `rA`, `Hp`:
```rpl
rA='Ⓒa♁'  Hp=200_km
@ Expecting [ Vsun=42 121.91513 66 m/s Vplanet=29 784.69182 97 m/s vinf=12 337.22330 7 m/s r0=6 578.1 km Vo=16 534.72738 86 m/s dVesc=8 750.44415 603 m/s C3=152.20707 8926 km↑2/s↑2 ]
'ROOT(ⒺSolar System Escape;[Vsun;Vplanet;vinf;r0;Vo;dVesc;C3];[1_m/s;1_m/s;1_m/s;1_km;1_m/s;1_m/s;1_km²/s²])'
```

---

#### Interception Of Incoming Object

Objekt auf der Bahn `(aobj,eobj)`, das die Erdbahn `rX` kreuzt: Geschwindigkeit nach Vis-Viva, tangentialer
Anteil `vt=√(ⒸGM☉·aobj·(1−eobj²))/rX`, `fpa=atan(vr/vt)` und `dVint` (Kosinussatz) = die
Relativgeschwindigkeit zur Erde, die ein Abfangfahrzeug aufbringen muss.

* Berechnung von `[vobj_m/s;vEarth_m/s;vt_m/s;vr_m/s;fpa_°;dVint_m/s]` aus `aobj`, `eobj`, `rX`:
```rpl
aobj=2_au  eobj=0.6  rX='Ⓒa♁'
@ Expecting [ vobj=36 478.64856 44 m/s vEarth=29 784.69182 97 m/s vt=33 697.53210 93 m/s vr=13 970.25879 59 m/s fpa=22.51782 53582 ° dVint=14 507.87544 33 m/s ]
'ROOT(ⒺInterception Of Incoming Object;[vobj;vEarth;vt;vr;fpa;dVint];[1_m/s;1_m/s;1_m/s;1_m/s;1_°;1_m/s])'
```

#### Asteroid Belt Injection Orbit

Hohmann-Übergang Erde→Asteroidengürtel (`rB`≈2,77 AE): v∞ bei Abflug und Ankunft, Einschuss `dVdep`
aus einer Parkbahn, `TOF`.

* Berechnung von `[atx_au;vinfD_m/s;vinfA_m/s;r0_km;Vo_m/s;dVdep_m/s;TOF_s]` aus `rA`, `rB`, `Hp`:
```rpl
rA='Ⓒa♁'  rB=2.766_au  Hp=200_km
@ Expecting [ atx=1.883 au vinfD=6 314.21403 121 m/s vinfA=4 857.88002 653 m/s r0=6 578.1 km Vo=12 690.91918 34 m/s dVdep=4 906.63595 091 m/s TOF=40 771 590.5155 s ]
'ROOT(ⒺAsteroid Belt Injection Orbit;[atx;vinfD;vinfA;r0;Vo;dVdep;TOF];[1_au;1_m/s;1_m/s;1_km;1_m/s;1_m/s;1_s])'
```

#### To Mercury Through Venus

Warum der Weg über die Venus führt: Ein direkter Übergang Erde→Merkur kommt mit `vinfMe`≈9,6 km/s an (teuer
einzufangen), während Erde→Venus mit nur `vinfV`≈2,7 km/s ankommt, und ein naher Venus-Vorbeiflug (`rpV`)
kann die Relativgeschwindigkeit um bis zu `turnV` drehen, um Energie in Richtung Merkur abzubauen.

* Berechnung von `[aEM_au;vinfMe_m/s;aEV_au;vinfV_m/s;eccV;turnV_°]` aus `rEar`, `rV`, `rMe`, `rpV`:
```rpl
rEar='Ⓒa♁'  rV='Ⓒa♀'  rMe='Ⓒa☿'  'ⒸReq♀+300_km' →NUM 'rpV' STO
@ Expecting [ aEM=0.69354 90449 46 au vinfMe=9 611.49352 042 m/s aEV=0.86166 29016 63 au vinfV=2 706.64286 924 m/s eccV=1.14324 00188 6 turnV=122.02062 6488 ° ]
'ROOT(ⒺTo Mercury Through Venus;[aEM;vinfMe;aEV;vinfV;eccV;turnV];[1_au;1_m/s;1_au;1_m/s;1_1;1_°])'
```

---

#### Saturn Injection Orbit

Ankunft Erde→Saturn (`vinfSa`), dann Einfang in der Periapsis `rp` in eine Ellipse, deren
Apoapsis einen Mond erreicht (`rapo`): `MOIsat=Vhyp−Vcap`. Sehr elliptischer Einfang ⇒ mäßige Abbremsung.

* Berechnung von `[aES_au;vinfSa_m/s;Vhyp_m/s;acap_km;Vcap_m/s;MOIsat_m/s]` aus `rEar`, `rSa`, `rp`, `rapo`:
```rpl
rEar='Ⓒa♁'  rSa='Ⓒa♄'  'ⒸReq♄+2000_km' →NUM 'rp' STO  rapo=1221870_km
@ Expecting [ aES=5.29127 80886 9 au vinfSa=5 438.86510 887 m/s Vhyp=35 329.92349 79 m/s acap=642 069 km Vcap=34 051.88845 62 m/s MOIsat=1 278.03504 169 m/s ]
'ROOT(ⒺSaturn Injection Orbit;[aES;vinfSa;Vhyp;acap;Vcap;MOIsat];[1_au;1_m/s;1_m/s;1_km;1_m/s;1_m/s])'
```

#### Path to Jupiter Satellites

Hohmann-Übergang innerhalb des Systems von einer niedrigen Jupiterbahn `rp` zu einem Galileischen Mond `rmoon`: `dVtot=dv1+dv2`.
Riesiges Δv (Jupiter ist massereich). Io/Ganymed/Kallisto: `rmoon` tauschen.

* Berechnung von `[atxJ_km;Vpark_m/s;dv1_m/s;Vmoon_m/s;dv2_m/s;dVtot_m/s;TOF_s]` aus `rp`, `rmoon`:
```rpl
'ⒸReq♃+400_km' →NUM 'rp' STO  rmoon=670900_km
@ Expecting [ atxJ=371 396 km Vpark=41 978.30942 45 m/s dv1=14 441.96956 84 m/s Vmoon=13 741.56926 59 m/s dv2=7 695.71042 355 m/s dVtot=22 137.67999 2 m/s TOF=63 174.30581 96 s ]
'ROOT(ⒺPath to Jupiter Satellites;[atxJ;Vpark;dv1;Vmoon;dv2;dVtot;TOF];[1_km;1_m/s;1_m/s;1_m/s;1_m/s;1_m/s;1_s])'
```

#### Path to Saturn Satellites

Hohmann-Übergang innerhalb des Systems zu einem Saturnmond `rmoon` (standardmäßig Titan). Enceladus/Rhea: `rmoon` tauschen.

* Berechnung von `[atxS_km;Vpark_m/s;dv1_m/s;Vmoon_m/s;dv2_m/s;dVtot_m/s;TOF_s]` aus `rp`, `rmoon`:
```rpl
'ⒸReq♄+2000_km' →NUM 'rp' STO  rmoon=1221870_km
@ Expecting [ atxS=642 069 km Vpark=24 684.22817 m/s dv1=9 367.66028 623 m/s Vmoon=5 572.36440 777 m/s dv2=3 837.03823 527 m/s dVtot=13 204.69852 15 m/s TOF=262 403.97839 8 s ]
'ROOT(ⒺPath to Saturn Satellites;[atxS;Vpark;dv1;Vmoon;dv2;dVtot;TOF];[1_km;1_m/s;1_m/s;1_m/s;1_m/s;1_m/s;1_s])'
```

---

#### From Mars to Earth

Rückübergang Mars→Erde (heliozentrischer Hohmann-Übergang) + Trans-Erde-Einschuss `TEI` aus einer
Mars-Parkbahn `rp`. Symmetrisch zum Hinflug.

* Berechnung von `[atx_au;vinfMars_m/s;vinfEar_m/s;Vo_m/s;TEI_m/s;TOF_s]` aus `rMars`, `rEar`, `rp`:
```rpl
rMars='Ⓒa♂'  rEar='Ⓒa♁'  'ⒸReq♂+500_km' →NUM 'rp' STO
@ Expecting [ atx=1.26183 97204 9 au vinfMars=2 648.89672 221 m/s vinfEar=2 944.69113 264 m/s Vo=5 385.28963 704 m/s TEI=2 069.81903 47 m/s TOF=22 366 007.4343 s ]
'ROOT(ⒺFrom Mars to Earth;[atx;vinfMars;vinfEar;Vo;TEI;TOF];[1_au;1_m/s;1_m/s;1_m/s;1_m/s;1_s])'
```

#### Mars Landing

EDL am Mars: Schwerebeschleunigung `gmars=ⒸGM♂/rmars²`, maximale Eintrittsverzögerung (Allen-Eggers)
`amax=Ventry²·sin(fpa)/(2e·Hs)` (unabhängig vom ballistischen Koeffizienten), Sinkgeschwindigkeit im Endanflug
`vterm=√(2·msat·gmars/(ρa·Cd·Ad))` (`ρa` aus `ρ♂DayAtm`). Diese Abfolge aus Eintritt, Abstieg und
Landung fliegt ein Raumfahrzeug der Klasse **Mars 2020 (Perseverance)** bei der
Ankunft – Hyperschalleintritt, Spitzen-g, dann Endabstieg –, wie im Krater Jezero.

* Berechnung von `[gmars_m/s^2;amax_m/s^2;amaxg;vterm_m/s]` aus `Ventry`, `fpa`, `Hs`, `ρa`, `Cd`, `Ad`, `msat`, `rmars`:
```rpl
Ventry=6000_m/s  fpa=12_°  Hs=11.1_km  ρa=0.015_kg/m³  Cd=1.5  Ad=10_m↑2  msat=1000_kg  rmars='(ⒸReq♂^2*ⒸRp♂)^(1/3)'
@ Expecting [ gmars=3.72782 18628 2 m/s↑2 amax=124.03205 9402 m/s↑2 amaxg=12.64775 01901 vterm=182.03349 7841 m/s ]
'ROOT(ⒺMars Landing;[gmars;amax;amaxg;vterm];[1_m/s^2;1_m/s^2;1_1;1_m/s])'
```

#### Launch Window from a Site

Warten, bis die Erdrotation den Startplatz in die Zielbahnebene bringt: Ortssternzeit
`LST=θs(JD0;lonE)`, Wartezeit `twait=(OmegaT−LST)/360.98565°·d`. Umkehrung von **Orbit Orientation**:
Mit `OmegaT` = RAAN Ω jener Simulation (und ihrem Startplatz) liefert `twait`=0,125 d ihren Brennschlusszeitpunkt
(JD 2451838.125). Dieselbe Wartezeitlogik legt den täglichen Startzeitpunkt von einer Startrampe fest – etwa
für einen Start von Cape Canaveral in das Fenster von **Mars 2020 (Perseverance)**.

* Berechnung von `[LST_°;dOmega_°;twait_d]` aus `JD0`, `lonE`, `OmegaT`:
```rpl
JD0=2451838.0  lonE=-142.483_°  OmegaT=111.89550263874_°
@ Expecting [ LST=66.77229 67179 ° dOmega=45.12320 59208 ° twait=0.12499 99990 88 d ]
'ROOT(ⒺLaunch Window from a Site;[LST;dOmega;twait];[1_°;1_°;1_d])'
```

#### Comet Interceptor

Warten am Punkt L2 von Sonne und Erde (`dSunL2`,`VL2`), dann Abfangen eines neu entdeckten Objekts, das bei
`rX` kreuzt: Begegnungsgeschwindigkeit (Vorbeifluggeschwindigkeit) `vfly=|v_obj−v_L2|`. Verbindet die Geometrie von L2 mit dem ankommenden Objekt.

* Berechnung von `[dSunL2_km;PL2_s;VL2_m/s;vobj_m/s;vt_m/s;vr_m/s;fpa_°;vfly_m/s]` aus `rL2`, `aobj`, `eobj`, `rX`:
```rpl
rL2=1501531.72084_km  aobj=2_au  eobj=0.6  rX='Ⓒa♁'
@ Expecting [ dSunL2=151 099 402.421 km PL2=31 558 148.6281 s VL2=30 083.68952 19 m/s vobj=36 478.64856 44 m/s vt=33 697.53210 93 m/s vr=13 970.25879 59 m/s fpa=22.51782 53582 ° vfly=14 430.10703 61 m/s ]
'ROOT(ⒺComet Interceptor;[dSunL2;PL2;VL2;vobj;vt;vr;fpa;vfly];[1_km;1_s;1_m/s;1_m/s;1_m/s;1_m/s;1_°;1_m/s])'
```

---

## Math

Mathematische Simulationen, die zu keinem physikalischen Fachgebiet gehören.

### Probability

Die 30 Variablen im Abschnitt Probability sind:

* `λ`: Rate der Exponentialverteilung, Skala der Weibull-Verteilung, Mittelwert der Poisson-Verteilung
* `μ`: Mittelwert der Verteilung – ein Parameter für `Norml` und `Logis`, anderswo berechnet
* `μl`: Mittelwert der zugrunde liegenden Normalverteilung (`LgNrm`)
* `σl`: Standardabweichung der zugrunde liegenden Normalverteilung (`LgNrm`)
* `a`: Formparameter der Gammaverteilung, erster Formparameter der Betaverteilung
* `ap`: Formparameter α der Pareto-Verteilung
* `b`: Zweiter Formparameter der Betaverteilung
* `CDF`: Verteilungsfunktion, die Wahrscheinlichkeit, `X` nicht zu überschreiten
* `CDFc`: Komplement von `CDF`, der obere Verteilungsrand
* `df`: Freiheitsgrade der Chi-Quadrat- und der Student-Verteilung
* `dfd`: Freiheitsgrade des Nenners bei Fisher
* `dfn`: Freiheitsgrade des Zählers bei Fisher
* `Ks`: Anzahl der Erfolge in der Grundgesamtheit (`Hyper`)
* `nd`: Anzahl der ohne Zurücklegen gezogenen Elemente (`Hyper`)
* `Np`: Umfang der Grundgesamtheit (`Hyper`)
* `nt`: Anzahl der Versuche (`Binom`)
* `p`: Erfolgswahrscheinlichkeit bei einem Versuch
* `PDF`: Dichte bzw. Wahrscheinlichkeitsfunktion bei diskreten Verteilungen
* `rs`: Anzahl der gesuchten Erfolge (`NegBinom`)
* `s`: Skala der Rayleigh- und der logistischen Verteilung
* `sc`: Skala der Cauchy-, GEV-, Gamma-, gestutzten Normal- und Lévy-Verteilung
* `sh`: Formparameter der Weibull-Verteilung
* `sx`: Standardabweichung der Verteilung – ein Parameter für `Norml`, anderswo berechnet
* `X`: Der Punkt, an dem die Verteilung ausgewertet wird
* `x0`: Lageparameter der Cauchy-, GEV-, gestutzten Normal- und Lévy-Verteilung
* `xi`: Formparameter der GEV-Verteilung, der bestimmt, um welche Extremwertfamilie es sich handelt
* `Xmax`: Obere Grenze des Trägers
* `Xmin`: Untere Grenze des Trägers
* `xm`: Skala der Pareto-Verteilung und der kleinste Wert, den sie annehmen kann
* `xp`: Modalwert der asymmetrischen Dreieckverteilung

Ein weiterer Name erscheint in den Formeln, aber nie im Löser-Menü:
`Jx`, der Summationsindex der diskreten Verteilungen.

Wahrscheinlichkeitsverteilungen, als von Root gelöste Gleichungssysteme geschrieben. Jeder
Eintrag stellt dieselben drei Größen bereit – `PDF` die Dichte, `CDF` die
Verteilungsfunktion, `CDFc` ihr Komplement `1-CDF`, also den oberen Verteilungsrand –
zusammen mit den Parametern der Verteilung und, soweit vorhanden, ihrem Mittelwert `μ` und
ihrer Standardabweichung `sx`.

**Die Umkehrung braucht keinen eigenen Eintrag.** Man gibt `CDF` vor und fragt nach `X`, und der
Löser liefert das Quantil. Deshalb erscheint hier kein `CDF⁻¹`: Ein solcher Eintrag würde
ein Root in ein Root setzen, was der Löser nicht kann.

Er kann jedoch bei manchen Startwerten No solution? melden, während er bei anderen mit derselben
Verteilung und denselben Parametern Erfolg hat, weil eine Verteilungsfunktion an beiden Enden flach
ist und die Suche dort steckenbleiben kann; dann den Startwert verschieben und es erneut versuchen.
Wo das Quantil zuverlässig sein muss, stattdessen den Bereich Probability der Funktionsbibliothek
verwenden, dessen Einträge mit Bisektion arbeiten statt zu suchen und daher nicht steckenbleiben
können.

**Namensgebung.** `sx` statt σ, `ap` statt α, `sh` statt k, `sc` statt γ: Diese vier Namen werden
zu eingebauten Konstanten aufgelöst – σ ist die Stefan-Boltzmann-Konstante – und würden
stillschweigend die Konstante statt des eingegebenen Werts liefern.

**Mittelwert und Standardabweichung** werden berechnet, nicht eingegeben, außer wo sie zugleich
Parameter der Verteilung sind (`Norml`, `Logis`). Die Cauchy-Verteilung liefert für beide Ⓒ?, da
sie keines von beiden hat: Ihre Momente konvergieren nicht.

**Zuerst `AllVars` einschalten.** Es handelt sich um Systeme aus mehreren Gleichungen, und
standardmäßig zeigt das Löser-Menü nur die Variablen der ersten – bei `Norml` sind das `PDF`, `sx`,
`μ` und `X`, während `CDF` und `CDFc` fehlen und nicht erreichbar sind. Die Einstellung `AllVars` im
Menü `UserInterfaceModes` lässt das Menü jede Variable des Systems anzeigen. Der Befehl
AllEquationVariables tut dasselbe von der Befehlszeile aus. Ohne sie springt NextEq von einer
Gleichung des Systems zur nächsten, wodurch dieselben Variablen Bildschirm für Bildschirm erreichbar
werden.

**Vorsicht bei Werten, die von einer früheren Rechnung übrig sind.** Der Löser nimmt die erste
Gleichung, in der alle Variablen außer der Unbekannten bereits definiert sind, sodass ein veraltetes
`PDF` gegenüber dem gerade eingegebenen `CDF` bevorzugt wird. Fragt man nach `X`, während noch
`PDF=0.3989` im Speicher ist, erhält man null – was richtig ist, da die Normalverteilungsdichte bei
null ihr Maximum erreicht, aber nicht die Frage, die man stellen wollte. `CDF` steht in jedem System
an erster Stelle, damit es gewinnt, wenn beide definiert sind; im Zweifel die Größe löschen, die man
nicht verwendet.

#### Norml

Normalverteilung mit dem Mittelwert `μ` und der Standardabweichung `sx`. In geschlossener Form
über die Fehlerfunktion: `CDF=0.5·(1+erf((X-μ)/(sx·√2)))`.

![Normal Distribution](img/Norml_Distribution.bmp)

* Berechnung von `[PDF;CDF;CDFc]` aus `μ`, `sx`, `X`:
```rpl
μ=0  sx=1  X=1.645
@ Expecting [ PDF=0.10311 08110 92 CDF=0.95001 50944 61 CDFc=0.04998 49055 39 ]
'ROOT(ⒺNorml;[PDF;CDF;CDFc];[1;0.5;0.5])'
```

* Um das Quantil zu erhalten, `CDF` vorgeben und nach `X` fragen:
```rpl
μ=0  sx=1  CDF=0.95
@ Expecting [ X=1.64485 36269 5 ]
'ROOT(ⒺNorml;[X];[1])'
```

#### LgNrm

Lognormalverteilung: `LN(X)` ist normalverteilt mit dem Mittelwert `μl` und der Standardabweichung
`σl`. Ihr eigener Mittelwert und ihre eigene Standardabweichung unterscheiden sich von ihren Parametern,
weshalb beide angegeben werden: `μ=EXP(μl+σl²/2)`.

![Lognormal Distribution](img/LgNrm_Distribution.bmp)

* Berechnung von `[PDF;CDF;CDFc;μ;sx]` aus `μl`, `σl`, `X`:
```rpl
μl=0  σl=1  X=2
@ Expecting [ PDF=0.15687 40192 79 CDF=0.75589 14042 14 CDFc=0.24410 85957 86 μ=1.64872 12707 sx=2.16119 74159 ]
'ROOT(ⒺLgNrm;[PDF;CDF;CDFc;μ;sx];[1;0.5;0.5;1;1])'
```

#### Expon

Exponentialverteilung mit der Rate `λ`, auf `X≥0`. Mittelwert und Standardabweichung sind beide
`1/λ`. Auch das Quantil hat eine geschlossene Form, `X=-LN(1-CDF)/λ`, schneller als das
Lösen.

![Exponential Distribution](img/Expon_Distribution.bmp)

* Berechnung von `[PDF;CDF;CDFc;μ;sx]` aus `λ`, `X`:
```rpl
λ=2  X=0.5
@ Expecting [ PDF=0.73575 88823 43 CDF=0.63212 05588 29 CDFc=0.36787 94411 71 μ=0.5 sx=0.5 ]
'ROOT(ⒺExpon;[PDF;CDF;CDFc;μ;sx];[1;0.5;0.5;1;1])'
```

#### Weibl

Weibull-Verteilung mit dem Formparameter `sh` und der Skala `λ`, auf `X≥0`. Sie geht für `sh=1` in die
Exponentialverteilung und für `sh=2` in die Rayleigh-Verteilung über. Ihre Momente verwenden die
Gammafunktion: `μ=λ·Γ(1+1/sh)`.

![Weibull Distribution](img/Weibl_Distribution.bmp)

* Berechnung von `[PDF;CDF;CDFc;μ;sx]` aus `sh`, `λ`, `X`:
```rpl
sh=2  λ=3  X=3
@ Expecting [ PDF=0.24525 29607 81 CDF=0.63212 05588 29 CDFc=0.36787 94411 71 μ=2.65868 07763 6 sx=1.38975 41255 3 ]
'ROOT(ⒺWeibl;[PDF;CDF;CDFc;μ;sx];[1;0.5;0.5;1;1])'
```

#### Rayleigh

Rayleigh-Verteilung mit der Skala `s`, auf `X≥0`. Die Verteilung des Betrags eines zweidimensionalen
Vektors, dessen Komponenten unabhängig und zentriert normalverteilt mit gleicher Varianz sind – daher
ihre Verwendung für Windgeschwindigkeiten und den Betrag eines komplexen Rauschens.

![Rayleigh Distribution](img/Rayleigh_Distribution.bmp)

* Berechnung von `[PDF;CDF;CDFc;μ;sx]` aus `s`, `X`:
```rpl
s=2  X=2
@ Expecting [ PDF=0.30326 53298 56 CDF=0.39346 93402 87 CDFc=0.60653 06597 13 μ=2.50662 82746 3 sx=1.31027 27551 2 ]
'ROOT(ⒺRayleigh;[PDF;CDF;CDFc;μ;sx];[1;0.5;0.5;1;1])'
```

#### Logis

Logistische Verteilung mit dem Lageparameter `μ` und der Skala `s`. Symmetrisch wie die
Normalverteilung, aber mit schwereren Verteilungsrändern, und ihre Verteilungsfunktion ist elementar:
`CDF=1/(1+EXP(-(X-μ)/s))`. Hier ist `μ` zugleich Parameter und Mittelwert; die Standardabweichung ist
`sx=s·π/√3`.

![Logistic Distribution](img/Logis_Distribution.bmp)

* Berechnung von `[PDF;CDF;CDFc;sx]` aus `μ`, `s`, `X`:
```rpl
μ=0  s=1  X=2
@ Expecting [ PDF=0.10499 35854 04 CDF=0.88079 70779 78 CDFc=0.11920 29220 22 sx=1.81379 93642 3 ]
'ROOT(ⒺLogis;[PDF;CDF;CDFc;sx];[1;0.5;0.5;1])'
```

#### Pareto

Pareto-Verteilung mit dem Minimum `xm` und dem Exponenten `ap`, auf `X≥xm`. Das ist das
Potenzgesetz: Die Dichte fällt wie `X^-(ap+1)`, daher ist der Verteilungsrand schwer, und die Momente
existieren nur oberhalb bestimmter Werte von `ap`. Der Abschnitt sagt, welche, statt eine
bedeutungslose Zahl zu liefern:

* `ap>2` – beide Momente existieren und sind die folgenden Werte.
* `1<ap≤2` – der Mittelwert existiert; das Varianzintegral divergiert, daher ist `sx` unendlich.
* `ap≤1` – schon der Mittelwert ist unendlich, daher gibt es nichts, wovon eine Abweichung gebildet
  werden könnte, und `sx` ist undefiniert. Das ist nicht dasselbe wie unendlich: Eine Monte-Carlo-
  Stichprobe eines unendlichen Mittelwerts wächst, ohne sich je einzupendeln, während eine undefinierte
  Abweichung überhaupt keinen Wert hat, gegen den sie konvergieren könnte.

![Pareto Distribution](img/Pareto_Distribution.bmp)

* Berechnung von `[PDF;CDF;CDFc;μ;sx]` aus `xm`, `ap`, `X`:
```rpl
xm=1  ap=3  X=2
@ Expecting [ PDF=0.1875 CDF=0.875 CDFc=0.125 μ=1.5 sx=0.86602 54037 84 ]
'ROOT(ⒺPareto;[PDF;CDF;CDFc;μ;sx];[1;0.5;0.5;1;1])'
```

#### Cauch

Cauchy-Verteilung mit dem Lageparameter `x0` und der Skala `sc`. Sie hat weder Mittelwert noch
Varianz – beide Integrale divergieren –, daher liefern `μ` und `sx` Ⓒ?, undefiniert. Sie kann nicht an
einer Unsicherheitsfortpflanzung auf Grundlage einer Standardabweichung teilnehmen.

Die Verteilungsfunktion verwendet `UVAL(UBASE(ATAN(...)))`, damit sie nicht von der aktuellen
Winkeleinstellung abhängt: ATAN liefert einen Winkel, den UBASE in Umdrehungen ausdrückt.

![Cauchy Distribution](img/Cauch_Distribution.bmp)

* Berechnung von `[PDF;CDF;CDFc]` aus `x0`, `sc`, `X`:
```rpl
x0=0  sc=1  X=1
@ Expecting [ PDF=0.15915 49430 92 CDF=0.75 CDFc=0.25 ]
'ROOT(ⒺCauch;[PDF;CDF;CDFc];[1;0.5;0.5])'
```

#### UnifCont

Stetige Gleichverteilung auf `[Xmin;Xmax]`. Dichte `1/(Xmax-Xmin)` innerhalb des Intervalls und null
außerhalb.

![Continuous Uniform Distribution](img/UnifCont_Distribution.bmp)

* Berechnung von `[PDF;CDF;CDFc;μ;sx]` aus `Xmin`, `Xmax`, `X`:
```rpl
Xmin=2  Xmax=6  X=3
@ Expecting [ PDF=0.25 CDF=0.25 CDFc=0.75 μ=4 sx=1.15470 05383 8 ]
'ROOT(ⒺUnifCont;[PDF;CDF;CDFc;μ;sx];[1;0.5;0.5;1;1])'
```

#### TriSym

Symmetrische Dreieckverteilung auf `[Xmin;Xmax]` mit dem Maximum in der Mitte. Die Dichte
verschwindet an beiden Enden, daher erscheint darin die halbe Breite `(Xmax-Xmin)/2`, nicht die Mitte.
Ihre Verteilungsfunktion ist in geschlossener Form statt als Integral angegeben: Die Integration einer
Dichte, die auf einem Teil des Bereichs identisch null ist, kostet Genauigkeit.

![Symmetric Triangular Distribution](img/TriSym_Distribution.bmp)

* Berechnung von `[PDF;CDF;CDFc;μ;sx]` aus `Xmin`, `Xmax`, `X`:
```rpl
Xmin=1  Xmax=3  X=2.5
@ Expecting [ PDF=0.5 CDF=0.875 CDFc=0.125 μ=2 sx=0.40824 82904 64 ]
'ROOT(ⒺTriSym;[PDF;CDF;CDFc;μ;sx];[1;0.5;0.5;1;1])'
```

#### Chi2

Chi-Quadrat-Verteilung mit `df` Freiheitsgraden, auf `X≥0`. Ihre Verteilungsfunktion hat keine
elementare Form und wird durch Integration der Dichte gewonnen, daher kostet sie mehr als die anderen:
etwa 90 ms für eine `CDF` und 700 ms für ein Quantil, was der Größenordnung dessen entspricht, was der
Planck-Anteil in `Fluids` bereits kostet.

![Chi-Square Distribution](img/Chi2_Distribution.bmp)

* Berechnung von `[PDF;CDF;CDFc;μ;sx]` aus `df`, `X`:
```rpl
df=4  X=4
@ Expecting [ PDF=0.13533 52832 37 CDF=0.59399 41502 9 CDFc=0.40600 58497 1 μ=4 sx=2.82842 71247 5 ]
'ROOT(ⒺChi2;[PDF;CDF;CDFc;μ;sx];[1;0.5;0.5;1;1])'
```

* Das Quantil, indem man `CDF` vorgibt und nach `X` fragt. Das ist der langsamste Eintrag des
  Abschnitts, etwa 700 ms, da jeder Schritt der Suche die Dichte neu integriert:
```rpl
df=4  CDF=0.95
@ Expecting [ X=9.48772 90367 8 ]
'ROOT(ⒺChi2;[X];[8])'
```

#### Beta

Betaverteilung mit den Formparametern `a` und `b`, auf `[0;1]`. Wie bei der Chi-Quadrat-Verteilung
ist ihre Verteilungsfunktion ein Integral. Sie ist schnell, wenn `a` und `b` ganzzahlig sind, da der
Integrand dann ein Polynom ist, und sonst viel langsamer – ein ungewöhnliches Verhalten, das man kennen
sollte.

![Beta Distribution](img/Beta_Distribution.bmp)

* Berechnung von `[PDF;CDF;CDFc;μ;sx]` aus `a`, `b`, `X`:
```rpl
a=2  b=3  X=0.5
@ Expecting [ PDF=1.5 CDF=0.6875 CDFc=0.3125 μ=0.4 sx=0.2 ]
'ROOT(ⒺBeta;[PDF;CDF;CDFc;μ;sx];[1;0.5;0.5;1;1])'
```

---

#### Phit

Standardnormalverteilung – Mittelwert null, Standardabweichung eins. Der Sonderfall von Norml, auf
dem die statistischen Tabellen beruhen, getrennt geführt, weil er überhaupt keinen Parameter nimmt.

![Standard Normal Distribution](img/Phit_Distribution.bmp)

* Berechnung von `[CDF;PDF;CDFc]` aus `X`:
```rpl
X=1.645
@ Expecting [ CDF=0.95001 50944 61 PDF=0.10311 08110 92 CDFc=0.04998 49055 39 ]
'ROOT(ⒺPhit;[CDF;PDF;CDFc];[0.5;1;0.5])'
```

#### TriRight

Rechte Dreieckverteilung auf `[Xmin;Xmax]` – Dichte linear ansteigend von null bei `Xmin` bis zu
ihrem Maximum bei `Xmax`. Nützlich, wenn eine Größe eher nahe ihrer oberen Grenze liegt.

![Right Triangular Distribution](img/TriRight_Distribution.bmp)

* Berechnung von `[CDF;PDF;CDFc;μ;sx]` aus `Xmin`, `Xmax`, `X`:
```rpl
Xmin=0  Xmax=3  X=2
@ Expecting [ CDF=0.44444 44444 44 PDF=0.44444 44444 44 CDFc=0.55555 55555 56 μ=2 sx=0.70710 67811 87 ]
'ROOT(ⒺTriRight;[CDF;PDF;CDFc;μ;sx];[0.5;1;0.5;1;1])'
```

#### TriLeft

Linke Dreieckverteilung auf `[Xmin;Xmax]` – das Spiegelbild von TriRight, mit einer Dichte, die von
einem Maximum bei `Xmin` auf null bei `Xmax` fällt.

![Left Triangular Distribution](img/TriLeft_Distribution.bmp)

* Berechnung von `[CDF;PDF;CDFc;μ;sx]` aus `Xmin`, `Xmax`, `X`:
```rpl
Xmin=0  Xmax=3  X=1
@ Expecting [ CDF=0.55555 55555 56 PDF=0.44444 44444 44 CDFc=0.44444 44444 44 μ=1 sx=0.70710 67811 87 ]
'ROOT(ⒺTriLeft;[CDF;PDF;CDFc;μ;sx];[0.5;1;0.5;1;1])'
```

#### TriAsym

Asymmetrische Dreieckverteilung auf `[Xmin;Xmax]` mit dem Maximum bei `xp`. Die Dreipunktschätzung
der Projektplanung: ein Minimum, ein Maximum und ein wahrscheinlichster Wert. TriSym, TriRight und
TriLeft sind ihre Sonderfälle.

![Asymmetric Triangular Distribution](img/TriAsym_Distribution.bmp)

* Berechnung von `[CDF;PDF;CDFc;μ;sx]` aus `Xmin`, `Xmax`, `xp`, `X`:
```rpl
Xmin=0  Xmax=3  xp=1  X=1
@ Expecting [ CDF=0.33333 33333 33 PDF=0.66666 66666 67 CDFc=0.66666 66666 67 μ=1.33333 33333 3 sx=0.62360 95644 62 ]
'ROOT(ⒺTriAsym;[CDF;PDF;CDFc;μ;sx];[0.5;1;0.5;1;1])'
```

#### UShape

Arcussinus-Verteilung auf `[Xmin;Xmax]` – U-förmig, mit an beiden Enden divergierender Dichte und
einem Minimum in der Mitte. Sie beschreibt eine Größe, die die meiste Zeit nahe ihren Extremen
verbringt, etwa die zu zufälligen Zeitpunkten erfasste Position eines harmonischen Oszillators.

Ihre Verteilungsfunktion verwendet UVAL(UBASE(ASIN(...))), damit das Ergebnis nicht von der
aktuellen Winkeleinstellung abhängt, genau wie Cauch beim Arcustangens.

![U-Shaped Distribution](img/UShape_Distribution.bmp)

* Berechnung von `[CDF;PDF;CDFc;μ;sx]` aus `Xmin`, `Xmax`, `X`:
```rpl
Xmin=0  Xmax=1  X=0.25
@ Expecting [ CDF=0.33333 33333 33 PDF=0.73510 51938 96 CDFc=0.66666 66666 67 μ=0.5 sx=0.35355 33905 93 ]
'ROOT(ⒺUShape;[CDF;PDF;CDFc;μ;sx];[0.5;1;0.5;1;1])'
```

#### GEV

Verallgemeinerte Extremwertverteilung mit dem Lageparameter `x0`, der Skala `sc` und dem
Formparameter `xi` – die Grenzverteilung eines Maximums und das Werkzeug der Wahl für Hochwasser,
Windlasten und Rekordtemperaturen. Der Formparameter bestimmt die Familie: Positives `xi` ergibt
Fréchet, negatives Weibull und null Gumbel, das das System als eigenen Zweig behandelt, da die
allgemeine Formel durch `xi` teilt.

Der Mittelwert existiert nur für `xi` unter 1 und die Standardabweichung nur für `xi` unter einhalb;
bei `xi=0.5` divergiert die Varianz bereits, und die beiden letzten Gleichungen liefern dann nichts
statt eines Fehlers.

![Generalized Extreme Value Distribution](img/GEV_Distribution.bmp)

* Berechnung von `[CDF;PDF;CDFc;μ;sx]` aus `x0`, `sc`, `xi`, `X`:
```rpl
x0=0  sc=1  xi=0.2  X=1
@ Expecting [ CDF=0.66906 26526 68 PDF=0.22406 77286 51 CDFc=0.33093 73473 32 μ=0.82114 85686 27 sx=1.82867 04356 7 ]
'ROOT(ⒺGEV;[CDF;PDF;CDFc;μ;sx];[0.5;1;0.5;1;1])'
```

* Der Gumbel-Fall `xi=0`, bei dem der Mittelwert die Euler-Konstante ist und die
  Standardabweichung `sc·π/√6`:
```rpl
x0=0  sc=1  xi=0  X=1
@ Expecting [ CDF=0.69220 06275 55 PDF=0.25464 63800 44 CDFc=0.30779 93724 45 μ=0.57721 56649 02 sx=1.28254 98301 6 ]
'ROOT(ⒺGEV;[CDF;PDF;CDFc;μ;sx];[0.5;1;0.5;1;1])'
```

#### Gamma

Wartezeit bis zum `a`-ten Ereignis eines Poisson-Prozesses mit dem mittleren Abstand `sc` – die
Summe von `a` exponentialverteilten Wartezeiten. Formparameter `a` und Skala `sc` sind beide positiv,
und `a` muss nicht ganzzahlig sein. Chi2 ist der Sonderfall `a=df/2`, `sc=2`, und Expon der Fall `a=1`.

Wie Chi2 hat sie keine geschlossene Form: Die Verteilungsfunktion wird durch Integration gewonnen,
mit etwa demselben Aufwand – eine Zehntelsekunde für einen Wert, eine Sekunde für ein Quantil.

![Gamma Distribution](img/Gamma_Distribution.bmp)

* Berechnung von `[CDF;PDF;CDFc;μ;sx]` aus `a`, `sc`, `X`:
```rpl
a=2  sc=3  X=3
@ Expecting [ CDF=0.26424 11176 57 PDF=0.12262 64803 9 CDFc=0.73575 88823 43 μ=6 sx=4.24264 06871 2 ]
'ROOT(ⒺGamma;[CDF;PDF;CDFc;μ;sx];[0.5;0.5;0.5;1;1])'
```

* Die Umkehrung, hier der Median, erhalten durch Vorgabe von CDF und Frage nach X:
```rpl
a=2  sc=3  CDF=0.5
@ Expecting [ X=5.03504 09700 5 PDF=0.10443 92303 83 CDFc=0.5 μ=6 sx=4.24264 06871 2 ]
'ROOT(ⒺGamma;[X;PDF;CDFc;μ;sx];[5;0.1;0.5;1;1])'
```

#### NormTrunc

Die Normalverteilung mit dem Lageparameter `x0` und der Skala `sc`, beschränkt auf das Intervall von
`Xmin` bis `Xmax` und darüber neu normiert. Das ist die Verteilung, die die NIST Uncertainty Machine für
eine Größe verwendet, die als normalverteilt bekannt, aber physikalisch begrenzt ist – eine
Konzentration, die nicht negativ werden kann, ein Transmissionsgrad, der eins nicht überschreiten kann.

Zu beachten: `x0` und `sc` sind die Parameter der Ausgangs-Normalverteilung, nicht Mittelwert und
Standardabweichung der gestutzten: Die Stutzung verschiebt den Mittelwert zur Mitte des Intervalls und
verringert die Streuung, und es sind μ und sx, die die tatsächlichen Werte melden. Im folgenden Beispiel
ist die Ausgangsverteilung auf null zentriert mit Einheitsbreite, doch das Abschneiden bei −1 und 2
verschiebt den Mittelwert auf 0,23 und senkt die Standardabweichung auf 0,72.

![Truncated Normal Distribution](img/NormTrunc_Distribution.bmp)

* Berechnung von `[CDF;PDF;CDFc;μ;sx]` aus `x0`, `sc`, `Xmin`, `Xmax`, `X`:
```rpl
x0=0  sc=1  Xmin=-1  Xmax=2  X=0
@ Expecting [ CDF=0.41698 87514 29 PDF=0.48735 02384 7 CDFc=0.58301 12485 71 μ=0.22963 71790 91 sx=0.72094 55868 59 ]
'ROOT(ⒺNormTrunc;[CDF;PDF;CDFc;μ;sx];[0.5;0.5;0.5;0.5;0.5])'
```

* Das 95. Perzentil, das deutlich unter den 1,645 der Ausgangsverteilung liegt:
```rpl
x0=0  sc=1  Xmin=-1  Xmax=2  CDF=0.95
@ Expecting [ X=1.52459 66827 8 PDF=0.15244 22014 83 CDFc=0.05 μ=0.22963 71790 91 sx=0.72094 55868 59 ]
'ROOT(ⒺNormTrunc;[X;PDF;CDFc;μ;sx];[1;0.1;0.05;0.5;0.5])'
```

---

#### Student

Studentsche t-Verteilung mit `df` Freiheitsgraden – die Verteilung eines Stichprobenmittelwerts, wenn
die Varianz aus der Stichprobe selbst geschätzt wird, und der Grund, warum eine kleine Stichprobe breitere
Intervalle braucht als eine große. Mit wachsendem `df` nähert sie sich der Normalverteilung; bei `df=1`
ist sie die Cauchy-Verteilung, ganz ohne Mittelwert.

Die Verteilungsfunktion ist die regularisierte unvollständige Betafunktion, also geschlossen und
sofort verfügbar. Der Mittelwert existiert nur für `df` über 1 und die Standardabweichung nur über 2;
darunter liefern die beiden Einträge Ⓒ?.

![Student t Distribution](img/Student_Distribution.bmp)

* Berechnung von `[CDF;PDF;CDFc;μ;sx]` aus `df`, `X`:
```rpl
df=4  X=1
@ Expecting [ CDF=0.81304 95168 5 PDF=0.21466 25258 4 CDFc=0.18695 04831 5 μ=0 sx=1.41421 35623 7 ]
'ROOT(ⒺStudent;[CDF;PDF;CDFc;μ;sx];[0.5;0.5;0.5;0;1])'
```

* Das 97,5. Perzentil, der kritische Wert des zweiseitigen Tests bei 5 Prozent:
```rpl
df=4  CDF=0.975
@ Expecting [ X=2.77644 51052 ]
'ROOT(ⒺStudent;[X];[2])'
```

#### Fisher

Fishersche F-Verteilung mit `dfn` Freiheitsgraden im Zähler und `dfd` im Nenner – das Verhältnis
zweier unabhängiger Schätzungen derselben Varianz und die Verteilung hinter der Varianzanalyse.

Auch ihre Verteilungsfunktion ist die regularisierte unvollständige Betafunktion. Der Mittelwert
existiert nur für `dfd` über 2 und die Standardabweichung nur über 4.

![Fisher F Distribution](img/Fisher_Distribution.bmp)

* Berechnung von `[CDF;PDF;CDFc;μ;sx]` aus `dfn`, `dfd`, `X`:
```rpl
dfn=4  dfd=6  X=1
@ Expecting [ CDF=0.5248 PDF=0.41472 CDFc=0.4752 μ=1.5 sx=2.12132 03435 6 ]
'ROOT(ⒺFisher;[CDF;PDF;CDFc;μ;sx];[0.5;0.5;0.5;1;1])'
```

* Das 95. Perzentil, der kritische Wert des Tests:
```rpl
dfn=4  dfd=6  CDF=0.95
@ Expecting [ X=4.53367 69502 8 ]
'ROOT(ⒺFisher;[X];[4])'
```

#### Levy

Lévy-Verteilung mit dem Lageparameter `x0` und der Skala `sc`, auf `X>x0`. Sie ist die stabile
Verteilung mit dem Index einhalb und eine der wenigen, deren Verteilungsfunktion in geschlossener Form
exakt ist: `CDF=erfc(√(sc/(2·(X-x0))))`.

Ihr Verteilungsrand ist so schwer, dass **keines der beiden Momente existiert**: Sowohl `μ` als auch
`sx` sind unendlich, und der Abschnitt sagt das mit der Konstanten für unendlich, statt eine Zahl zu
liefern. Das Ziehen von Stichproben zeigt dasselbe – ein laufender Mittelwert, der steigt, ohne sich je
einzupendeln.

![Levy Distribution](img/Levy_Distribution.bmp)

* Berechnung von `[PDF;CDF;CDFc]` aus `x0`, `sc`, `X`:
```rpl
x0=0  sc=1  X=1
@ Expecting [ PDF=0.24197 07245 19 CDF=0.31731 05078 63 CDFc=0.68268 94921 37 ]
'ROOT(ⒺLevy;[PDF;CDF;CDFc];[0.5;0.5;0.5])'
```

* Um den Median zu erhalten, `CDF` vorgeben und nach `X` fragen:
```rpl
x0=0  sc=1  CDF=0.5
@ Expecting [ X=2.19810 93383 2 ]
'ROOT(ⒺLevy;[X];[2])'
```


### Discrete distributions

Bei diesen sieben Verteilungen ist PDF die Wahrscheinlichkeits**masse** bei X, keine Dichte: die
Wahrscheinlichkeit, dass die Variable genau diesen Wert annimmt. CDF summiert die Masse bis IP(X),
sodass sich ein nicht ganzzahliges X wie die Treppenfunktion verhält, und CDFc ist der obere
Verteilungsrand.

Sie benötigen keine numerische Integration. Die Summen sind exakt und schnell – ein Poisson-Rand aus
hundertzwanzig Termen kostet etwa sechzehn Millisekunden.

Das Quantil ist hier jedoch **nicht** verfügbar: `CDF` vorzugeben und nach X zu fragen, scheitert bei
jeder dieser Verteilungen, und es ist kein Mangel einer einzelnen von ihnen. Die Verteilungsfunktion
einer diskreten Verteilung ist eine Treppe, flach zwischen den ganzen Zahlen, daher ist ihre Ableitung
fast überall null, und der Löser hat nichts, dem er folgen könnte; er meldet Divide by zero.

**Stattdessen die Funktionsbibliothek verwenden.** Ihr Bereich Probability enthält eine
Quantilfunktion je Verteilung – ⓁBernoulliQ, ⓁBinomQ, ⓁPoissQ, ⓁGeomQ, ⓁHyperQ, ⓁNegBinomQ und
ⓁUnifDisQ –, die die Masse direkt summieren und die ganze Zahl in wenigen Millisekunden liefern. Die
Parameter kommen zuerst auf den Stack und die Wahrscheinlichkeit zuletzt, daher lautet das
95. Perzentil von zwanzig Versuchen mit drei Zehnteln `20 0.3 0.95 ⓁBinomQ`. Siehe
Wahrscheinlichkeitsfunktionen für die Konvention, der sie folgen, und für die Grenzfälle.

Poiss und NegBinom, deren Träger kein oberes Ende hat, beenden die Summation jenseits von Mittelwert
plus vierzig Standardabweichungen, wo die Verteilungsfunktion bereits auf jede angezeigte Stelle eins
ist; Hyper hört bei nd auf, jenseits dessen jede Ziehung ein Erfolg ist. Ohne diese Absicherungen
verbringt ein Löser, der in Richtung großer X abwandert, Minuten mit Fakultäten, die ohnehin
überlaufen.

#### Bernoulli

Ein einzelner Versuch mit der Erfolgswahrscheinlichkeit p. Der Baustein von Binom und die einfachste
Verteilung des Abschnitts.

![Bernoulli Distribution](img/Bernoulli_Distribution.bmp)

* Berechnung von `[CDF;PDF;CDFc;μ;sx]` aus `p`, `X`:
```rpl
p=0.3  X=0
@ Expecting [ CDF=0.7 PDF=0.7 CDFc=0.3 μ=0.3 sx=0.45825 75694 96 ]
'ROOT(ⒺBernoulli;[CDF;PDF;CDFc;μ;sx];[0.5;0.5;0.5;0.5;0.5])'
```

#### Binom

Anzahl der Erfolge in `nt` unabhängigen Versuchen mit jeweils der Wahrscheinlichkeit `p`. Die Masse
verwendet COMB, und die Verteilungsfunktion summiert sie, daher sind beide exakt.

![Binomial Distribution](img/Binom_Distribution.bmp)

* Berechnung von `[CDF;PDF;CDFc;μ;sx]` aus `nt`, `p`, `X`:
```rpl
nt=20  p=0.3  X=8
@ Expecting [ CDF=0.88666 85371 23 PDF=0.11439 67397 05 CDFc=0.11333 14628 77 μ=6. sx=2.04939 01531 9 ]
'ROOT(ⒺBinom;[CDF;PDF;CDFc;μ;sx];[0.5;0.5;0.5;1;1])'
```

#### Poiss

Anzahl der Ereignisse in einem festen Intervall, wenn sie unabhängig mit der mittleren Rate `λ`
auftreten. Mittelwert und Varianz sind beide `λ`, das Kennzeichen dieser Verteilung.

![Poisson Distribution](img/Poiss_Distribution.bmp)

* Berechnung von `[CDF;PDF;CDFc;μ;sx]` aus `λ`, `X`:
```rpl
λ=10  X=10
@ Expecting [ CDF=0.58303 97501 93 PDF=0.12511 00357 21 CDFc=0.41696 02498 07 μ=10 sx=3.16227 76601 7 ]
'ROOT(ⒺPoiss;[CDF;PDF;CDFc;μ;sx];[0.5;0.5;0.5;1;1])'
```

#### Geom

Anzahl der Versuche bis einschließlich zum ersten Erfolg, wobei jeder Versuch mit der
Wahrscheinlichkeit `p` gelingt. Der Träger beginnt bei eins, nicht bei null. Ihre Verteilungsfunktion
ist elementar, `1-(1-p)^X`, daher ist keine Summe nötig.

![Geometric Distribution](img/Geom_Distribution.bmp)

* Berechnung von `[CDF;PDF;CDFc;μ;sx]` aus `p`, `X`:
```rpl
p=0.3  X=3
@ Expecting [ CDF=0.657 PDF=0.147 CDFc=0.343 μ=3.33333 33333 3 sx=2.78886 67551 1 ]
'ROOT(ⒺGeom;[CDF;PDF;CDFc;μ;sx];[0.5;0.5;0.5;1;1])'
```

#### Hyper

Anzahl der Erfolge, wenn `nd` Elemente **ohne Zurücklegen** aus einer Grundgesamtheit von `Np` mit
`Ks` Erfolgen gezogen werden – der Unterschied zu Binom, das mit Zurücklegen zieht.
Qualitätskontrolle und Kartenspiele.

![Hypergeometric Distribution](img/Hyper_Distribution.bmp)

* Berechnung von `[CDF;PDF;CDFc;μ;sx]` aus `Np`, `Ks`, `nd`, `X`:
```rpl
Np=50  Ks=10  nd=5  X=1
@ Expecting [ CDF=0.74189 99792 33 PDF=0.43133 71972 29 CDFc=0.25810 00207 67 μ=1 sx=0.85714 28571 43 ]
'ROOT(ⒺHyper;[CDF;PDF;CDFc;μ;sx];[0.5;0.5;0.5;1;1])'
```

#### UnifDis

Diskrete Gleichverteilung auf den ganzen Zahlen von `Xmin` bis `Xmax`, alle gleich wahrscheinlich –
ein fairer Würfel ist `Xmin=1`, `Xmax=6`. Die Standardabweichung ist nicht die von UnifCont über
demselben Intervall: `Xmax-Xmin+1` gleich wahrscheinliche Werte zu zählen ist nicht dasselbe, wie die
Wahrscheinlichkeit stetig zwischen ihnen zu verteilen.

![Discrete Uniform Distribution](img/UnifDis_Distribution.bmp)

* Berechnung von `[CDF;PDF;CDFc;μ;sx]` aus `Xmin`, `Xmax`, `X`:
```rpl
Xmin=1  Xmax=6  X=3
@ Expecting [ CDF=0.5 PDF=0.16666 66666 67 CDFc=0.5 μ=3.5 sx=1.70782 51276 6 ]
'ROOT(ⒺUnifDis;[CDF;PDF;CDFc;μ;sx];[0.5;0.5;0.5;1;1])'
```

#### NegBinom

Anzahl der Misserfolge vor dem `rs`-ten Erfolg, wobei jeder Versuch mit der Wahrscheinlichkeit `p`
gelingt – das Spiegelbild von Binom, das die Versuche festlegt und die Erfolge zählt. Es ist die
Verteilung, die die NIST Uncertainty Machine für überdispersierte Zählungen anbietet, bei denen die
Varianz den Mittelwert übersteigt und Poisson nicht genügt.

Der Träger beginnt bei null und hat kein oberes Ende, daher wird die Summe wie oben beschrieben
begrenzt. Mit `rs=1` geht sie in die ab null gezählte geometrische Verteilung über.

![Negative Binomial Distribution](img/NegBinom_Distribution.bmp)

* Berechnung von `[CDF;PDF;CDFc;μ;sx]` aus `rs`, `p`, `X`:
```rpl
rs=3  p=0.5  X=2
@ Expecting [ CDF=0.5 PDF=0.1875 CDFc=0.5 μ=3. sx=2.44948 97427 8 ]
'ROOT(ⒺNegBinom;[CDF;PDF;CDFc;μ;sx];[0.5;0.5;0.5;1;1])'
```

---


## Navigation

Der Abschnitt `Navigation` berechnet Routen, Positionen und Entfernungen auf der Erdoberfläche. Er
dient gleichermaßen der Luft-, See- und Landnavigation: Ein Großkreis ist die kürzeste Route für ein
Flugzeug, ein Schiff oder einen Reisenden.

Die Gleichungen verwenden eine kugelförmige Erde. Sie sind auf der Kugel exakt und liegen innerhalb
von etwa 0,5 % des Ergebnisses für das Ellipsoid (WGS-84).

**Konventionen.** Breiten sind nach Norden positiv. **Längen sind nach Osten positiv**, wie bei
GPS-Koordinaten: Westliche Längen sind negativ. Rechtweisende Kurse werden im Uhrzeigersinn von
rechtweisend Nord gemessen, von 0° bis 360°. Winkel können in jeder Winkeleinheit eingegeben werden,
zum Beispiel `'33_°+57_arcmin'` für 33°57′.

**Erdradius.** Der Radius `Rs` der Kugel ist eine Variable. Mit `Rs='(10800_nmi)/Ⓒπ'` ist eine
Bogenminute eines Großkreises genau eine Seemeile, die Konvention der unten genannten
Navigationsquellen. Der mittlere Radius nach WGS-84, `(2a+b)/3`, beträgt 6 371 008,8 m.

**Ergebnisse und Zwischenschritte.** Jeder Eintrag berechnet einige Hauptergebnisse, die unten
zuerst aufgeführt sind. Die übrigen Variablen sind Zwischenschritte: Sie halten jede Gleichung kurz
genug für die Anzeige auf dem Bildschirm des Lösers und ermöglichen es, die Rechnung nachzuvollziehen.
Ein Kurs ist zum Beispiel die Richtung eines Vektors, dessen Nordkomponente `x` und dessen Ostkomponente
`y` ist; `180°+(-y)∠(-x)` liefert diese Richtung zwischen 0° und 360°. Am einfachsten verwendet man
einen Eintrag, indem man nach allen seinen Variablen einschließlich der Zwischenschritte löst.

Die 41 Variablen im Abschnitt Navigation sind:

*Positionen, Kurse und Entfernungen*

* `φ1`, `λ1`: Breite und Länge des Abflugpunkts
* `φ2`, `λ2`: Breite und Länge des Ziels
* `φP`, `λP`: Breite und Länge der aktuellen Position
* `φv`, `λv`: Breite und Länge des nördlichen Scheitelpunkts, des Punkts größter Breite des Großkreises
* `D`: Großkreisentfernung vom Abflugpunkt zum Ziel (Dim.: Länge, in SI: m)
* `Dv`: Großkreisentfernung vom Abflugpunkt zum Scheitelpunkt (Dim.: Länge, in SI: m)
* `TC1`: Rechtweisender Anfangskurs beim Abflug
* `TC2`: Rechtweisender Endkurs bei Ankunft
* `XTD`: Querablage: wie weit die aktuelle Position von der Route entfernt ist, positiv rechts davon (Dim.: Länge, in SI: m)
* `ATD`: Strecke entlang der Route: wie weit die aktuelle Position entlang der Route liegt (Dim.: Länge, in SI: m)
* `Rs`: Radius der Erdkugel (Dim.: Länge, in SI: m)
* `TC`: Rechtweisender Kurs bzw. Kurs über Grund: die tatsächlich über Grund verfolgte Richtung (bei einem Schiff: Kurs über Grund)
* `TH`: Rechtweisender Steuerkurs: die Richtung, in die das Flugzeug oder Schiff zeigt
* `V`: Eigengeschwindigkeit durch die Luft oder das Wasser: wahre Eigengeschwindigkeit eines Flugzeugs, Fahrt eines Schiffs (Dim.: Geschwindigkeit)
* `GS`: Geschwindigkeit über Grund (bei einem Schiff: Fahrt über Grund) (Dim.: Geschwindigkeit)
* `WD`: Richtung, **aus** der der Wind kommt. Eine Strömung, die nach `set` setzt, wirkt wie ein Wind aus `set+180°`
* `WS`: Windgeschwindigkeit oder Driftgeschwindigkeit der Strömung (Dim.: Geschwindigkeit)
* `WCA`: Luvwinkel (Windkorrekturwinkel), `TH-TC`: negativ, wenn der Steuerkurs links vom Kurs über Grund liegt

*Zwischenschritte*

* `θ`: Mittelpunktswinkel zwischen Abflugpunkt und Ziel; `D` ist der Bogen `Rs·θ`
* `θ1P`: Mittelpunktswinkel zwischen dem Abflugpunkt und der aktuellen Position
* `θv`: Mittelpunktswinkel zwischen dem Abflugpunkt und dem Scheitelpunkt
* `θXT`, `θAT`: Mittelpunktswinkel quer zur und entlang der Route
* `Δφ`, `Δλ`: Breiten- und Längenunterschied
* `Δλv`: Längenunterschied vom Abflugpunkt zum Scheitelpunkt
* `hav`: Haversinus des Mittelpunktswinkels, `SIN(θ/2)²`
* `x1`: Nordkomponente des Anfangskurses
* `x2`: Nordkomponente des Endkurses
* `xP`: Nordkomponente des Kurses zur aktuellen Position
* `TC1P`: Rechtweisender Kurs vom Abflugpunkt zur aktuellen Position
* `gN`, `gE`: Nord- und Ostkomponente des Vektors der Geschwindigkeit über Grund
* `wN`, `wE`: Nord- und Ostkomponente des Winds, in die Richtung zeigend, aus der er kommt
* `aN`, `aE`: Nord- und Ostkomponente des Vektors der Eigengeschwindigkeit

* Quellen:
  [1] Ed Williams, *Aviation Formulary V1.47*, https://edwilliams.org/avform147.htm ;
  [2] N. Bowditch, *The American Practical Navigator*, NGA Pub. 9 (2017), Kapitel 12, *The Sailings* ;
  [3] FAA, *Pilot's Handbook of Aeronautical Knowledge*, FAA-H-8083-25C, Kapitel 16, *Navigation* ;
  [4] N. Bowditch, *The American Practical Navigator*, NGA Pub. 9 (2024), Kapitel 10, *Dead Reckoning*, §1008.

#### Great Circle

Der Großkreis ist die kürzeste Route zwischen zwei Punkten einer Kugel.

![Great circle route](img/GreatCircleRoute.bmp)

* Hauptergebnisse: die Entfernung `D` zwischen Abflugpunkt `(φ1;λ1)` und Ziel
  `(φ2;λ2)`, der beim Abflug zu steuernde rechtweisende Anfangskurs `TC1` und der
  rechtweisende Endkurs `TC2` bei Ankunft. Auf einem Großkreis ändert sich der Kurs entlang
  der ganzen Route, daher unterscheiden sich `TC1` und `TC2`, außer entlang eines Meridians
  oder des Äquators.
* Zwischenschritte: Der Mittelpunktswinkel `θ` ergibt sich aus dem Haversinus `hav`, der
  auch für kurze Entfernungen genau bleibt; jeder Kurs ergibt sich aus seiner Nordkomponente
  `x1` bzw. `x2`.

* Berechnung von `[D;TC1;TC2]` (Entfernung; rechtweisender Anfangs- und Endkurs) von Los Angeles (LAX, 33°57′N, 118°24′W) nach New York (JFK, 40°38′N, 73°47′W) [1]:
```rpl
φ1='33_°+57_arcmin' λ1='-(118_°+24_arcmin)' φ2='40_°+38_arcmin' λ2='-(73_°+47_arcmin)' Rs='(10800_nmi)/Ⓒπ'
@ Expecting [ Δφ=6.68333 33333 3 ° Δλ=44.61666 66667 ° hav=0.09410 47864 82 θ=35.72876 83542 ° D=2 143.72610 125 nmi x1=0.23851 69937 16 TC1=65.89216 65527 ° x2=3.92920 42824 5⁳⁻² TC2=93.85816 38167 ° ]
'ROOT(ⒺGreat Circle;[Δφ;Δλ;hav;θ;D;x1;TC1;x2;TC2];[1_°;1_°;0;1_°;1_nmi;0;1_°;0;1_°])'
```

* Berechnung von `[D;TC1;TC2]` von 22°S, 116°E nach 20°S, 31°E [2, §1208, Beispiele 1 und 3]. Hinweis: Der in [2] abgedruckte Endkurs von 287,4° rührt von einem Rechenfehler im Buch her; die dort angegebene Formel ergibt 289,35°.
```rpl
φ1=-22_° λ1=116_° φ2=-20_° λ2=31_° Rs='(10800_nmi)/Ⓒπ'
@ Expecting [ Δφ=2 ° Δλ=-85 ° hav=0.39797 05023 5 θ=78.22558 092 ° D=4 693.53485 52 nmi x1=-0.28643 54215 54 TC1=252.98680 2724 ° x2=-0.32437 66098 13 TC2=289.35065 3611 ° ]
'ROOT(ⒺGreat Circle;[Δφ;Δλ;hav;θ;D;x1;TC1;x2;TC2];[1_°;1_°;0;1_°;1_nmi;0;1_°;0;1_°])'
```

#### Great Circle Vertex

Der Scheitelpunkt ist der Punkt größter Breite eines Großkreises. Er gibt an, wie weit eine
Großkreisroute in Richtung Pol führt, was in hohen Breiten, im Eis oder bei schlechtem Wetter von
Bedeutung ist.

* Hauptergebnisse: die Breite `φv` und die Länge `λv` des Scheitelpunkts sowie die
  Entfernung `Dv` vom Abflugpunkt dorthin, für einen Großkreis, der `(φ1;λ1)` mit dem
  rechtweisenden Anfangskurs `TC1` verlässt.
* Zwischenschritte: `φv` folgt aus der Clairautschen Beziehung, da `COS(φ)·SIN(TC)` entlang
  eines Großkreises konstant ist; `Δλv` ist der Längenunterschied zum Scheitelpunkt.
* Die Gleichungen liefern den nördlichen Scheitelpunkt; der südliche liegt bei `-φv`,
  180° Länge entfernt.

* Berechnung von `[φv;λv;Dv]` (Breite und Länge des Scheitelpunkts; Entfernung zum Scheitelpunkt) ab 28°N, 125°W, Anfangskurs 291° [2, §1210, Beispiel 1]:
```rpl
φ1=28_° λ1=-125_° TC1=291_° Rs='(10800_nmi)/Ⓒπ'
@ Expecting [ φv=34.48215 17436 ° Δλv=-39.27119 44547 ° λv=-164.27119 4455 ° θv=33.97965 83431 ° Dv=2 038.77950 059 nmi ]
'ROOT(ⒺGreat Circle Vertex;[φv;Δλv;λv;θv;Dv];[1_°;1_°;1_°;1_°;1_nmi])'
```

#### Great Circle Destination

Die *direkte* Aufgabe: Wo kommt man nach einer gegebenen Strecke entlang eines
Großkreises an?

* Hauptergebnisse: die Breite `φ2` und die Länge `λ2`, die nach einer Strecke `D` ab
  `(φ1;λ1)` mit dem rechtweisenden Anfangskurs `TC1` erreicht werden.
* Zwischenschritte: `θ` ist die Strecke als Winkel und `Δλ` die Längenänderung.

* Berechnung von `[φ2;λ2]` (Breite und Länge des Ziels) 100 nmi ab LAX auf dem Anfangskurs von LAX nach JFK, 1,150035 Radiant [1]:
```rpl
φ1='33_°+57_arcmin' λ1='-(118_°+24_arcmin)' TC1=1.150035_r D=100_nmi Rs='(10800_nmi)/Ⓒπ'
@ Expecting [ θ=1.66666 66666 7 ° φ2=34.61697 31196 ° Δλ=1.84860 92394 8 ° λ2=-116.55139 0761 ° ]
'ROOT(ⒺGreat Circle Destination;[θ;φ2;Δλ;λ2];[1_°;1_°;1_°;1_°])'
```

#### Cross Track Error

Wie weit ist die aktuelle Position von der geplanten Route entfernt?

![Cross-track distance](img/CrossTrackDistance.bmp)

* Hauptergebnisse: die Querablage `XTD` zwischen der aktuellen Position `(φP;λP)` und dem
  Großkreis, der `(φ1;λ1)` mit dem Anfangskurs `TC1` verlässt, positiv rechts von der Route;
  und die bereits entlang der Route zurückgelegte Strecke `ATD`. `TC1` kann aus den
  Gleichungen von `Great Circle` stammen.
* Zwischenschritte: die Entfernung `θ1P` und der Kurs `TC1P` vom Abflugpunkt zur aktuellen
  Position, berechnet wie bei `Great Circle`; dann die Winkel `θXT` und `θAT` quer zur und
  entlang der Route.

* Berechnung von `[XTD;ATD]` (Querablage und Strecke entlang der Route) auf der Route von LAX nach JFK (Anfangskurs 1,150035 Radiant), von der aktuellen Position 34°30′N, 116°30′W aus [1]:
```rpl
φ1='33_°+57_arcmin' λ1='-(118_°+24_arcmin)' TC1=1.150035_r φP=34.5_° λP=-116.5_° Rs='(10800_nmi)/Ⓒπ'
@ Expecting [ Δφ=0.55 ° Δλ=1.9 ° hav=2.10961 90949 2⁳⁻⁴ θ1P=1.66444 68173 2 ° xP=9.85220 10852 5⁳⁻³ TC1P=70.17227 64696 ° θXT=0.12420 49673 24 ° θAT=1.65980 74133 7 ° XTD=7.45229 80394 5 nmi ATD=99.58844 48023 nmi ]
'ROOT(ⒺCross Track Error;[Δφ;Δλ;hav;θ1P;xP;TC1P;θXT;θAT;XTD;ATD];[1_°;1_°;0;1_°;0;1_°;1_°;1_°;1_nmi;1_nmi])'
```

#### Wind Correction

Das Winddreieck: Welcher Steuerkurs ist zu fliegen oder zu steuern, um einem gegebenen Kurs über
Grund zu folgen? Das Flugzeug bewegt sich durch die Luft, und die Luft bewegt sich über den Boden;
der Vektor der Geschwindigkeit über Grund ist die Summe des Vektors der Eigengeschwindigkeit und des
Winds. Dasselbe Dreieck dient einem Schiff in einer Strömung.

![Wind triangle](img/WindTriangle.bmp)

* Hauptergebnisse: der rechtweisende Steuerkurs `TH` und die Geschwindigkeit über Grund `GS`, die
  nötig sind, um bei der Eigengeschwindigkeit `V` dem rechtweisenden Kurs `TC` zu folgen, bei einem
  Wind der Geschwindigkeit `WS` aus `WD`.
* Zwischenschritte: der Luvwinkel `WCA` zwischen Steuerkurs und Kurs über Grund.
* Bei einer Strömung deren Driftgeschwindigkeit als `WS` und als `WD` die der Setzrichtung
  entgegengesetzte Richtung angeben: Eine nach 170° setzende Strömung wirkt wie ein Wind aus 350°.

* Berechnung von `[WCA;TH;GS]` (Luvwinkel; rechtweisender Steuerkurs; Geschwindigkeit über Grund) für einen rechtweisenden Kurs von 090° bei 120 kt, mit Wind aus 045° mit 40 kt. Das Buch findet mit dem Navigationsrechner 14° links, 076° und 88 kt [3, Abbildungen 16-21 bis 16-23]:
```rpl
TC=90_° V=120_knot WD=45_° WS=40_knot
@ Expecting [ WCA=-13.63302 22254 ° TH=76.36697 77746 ° GS=88.33476 66494 knot ]
'ROOT(ⒺWind Correction;[WCA;TH;GS];[1_°;1_°;1_knot])'
```

* Berechnung von `[WCA;TH;GS]` für den Flug von Chickasha nach Guthrie, rechtweisender Kurs 031° bei 115 kt, Wind aus 360° mit 10 kt. Das Buch gibt 3° links, 028° und 106 kt an [3, Seiten 16-19 und 16-20]:
```rpl
TC=31_° V=115_knot WD=360_° WS=10_knot
@ Expecting [ WCA=-2.56690 27668 6 ° TH=28.43309 72331 ° GS=106.31293 6833 knot ]
'ROOT(ⒺWind Correction;[WCA;TH;GS];[1_°;1_°;1_knot])'
```

* Berechnung von `[WCA;TH;GS]` (zu steuernder Kurs; Fahrt über Grund) für ein Schiff mit 12 kn, das 095° über Grund einhalten muss, in einer nach 170° setzenden Strömung mit 2,5 kn, also einem Wind aus 350°. Das Buch gibt 083,5° und 12,4 kn an [4, Beispiel 2]:
```rpl
TC=95_° V=12_knot WD=350_° WS=2.5_knot
@ Expecting [ WCA=-11.60916 12726 ° TH=83.39083 87274 ° GS=12.40156 4643 knot ]
'ROOT(ⒺWind Correction;[WCA;TH;GS];[1_°;1_°;1_knot])'
```

#### Ground Track

Wohin führt ein Steuerkurs? Kurs und Geschwindigkeit über Grund, die sich aus einem Steuerkurs
und einer Geschwindigkeit durch bewegte Luft oder bewegtes Wasser ergeben.

* Hauptergebnisse: der tatsächlich über Grund verfolgte rechtweisende Kurs `TC` und die
  Geschwindigkeit über Grund `GS` beim Steuerkurs `TH` und der Eigengeschwindigkeit `V`, bei einem
  Wind der Geschwindigkeit `WS` aus `WD`.
* Zwischenschritte: die Nord- und Ostkomponente `gN` und `gE` der Geschwindigkeit über Grund und
  der Luvwinkel `WCA`, hier die zu erwartende Abdrift.

* Berechnung von `[TC;GS]` (Kurs und Fahrt über Grund) für ein Schiff, das 080° mit 10 kn steuert, in einer nach 140° setzenden Strömung mit 2 kn, also einem Wind aus 320°. Das Buch liest auf seiner Zeichnung 089° und 11,2 kn ab [4, Beispiel 1]:
```rpl
TH=80_° V=10_knot WD=320_° WS=2_knot
@ Expecting [ gN=0.20439 28904 31 knot gE=11.13365 27495 knot GS=11.13552 87257 knot TC=88.94827 55646 ° WCA=-8.94827 55646 3 ° ]
'ROOT(ⒺGround Track;[gN;gE;GS;TC;WCA];[1_knot;1_knot;1_knot;1_°;1_°])'
```

#### Wind Finding

Wie ist der Wind? Ein Pilot, der Steuerkurs und Eigengeschwindigkeit kennt und Kurs sowie
Geschwindigkeit über Grund misst (etwa mit einem GPS), kann den Wind ableiten. Dieselbe Rechnung
liefert Setzrichtung und Driftgeschwindigkeit einer Strömung, deren Richtung dann `WD-180°` ist.

* Hauptergebnisse: die Richtung `WD`, aus der der Wind kommt, und seine Geschwindigkeit `WS`.
* Zwischenschritte: die Nord- und Ostkomponente `wN` und `wE` des Winds.

* Berechnung von `[WD;WS]` (Windrichtung und -geschwindigkeit) aus dem Steuerkurs 076,37° und der Eigengeschwindigkeit 120 kt, mit einem Kurs über Grund von 090° und einer Geschwindigkeit über Grund von 88,33 kt; das ist das erste Beispiel von `Wind Correction` in umgekehrter Richtung und liefert wieder den Wind aus 045° mit 40 kt:
```rpl
TH=76.37_° V=120_knot TC=90_° GS=88.33_knot
@ Expecting [ wN=28.27811 98124 knot wE=28.29052 96673 knot WS=40.00007 66122 knot WD=45.01256 93702 ° ]
'ROOT(ⒺWind Finding;[wN;wE;WS;WD];[1_knot;1_knot;1_knot;1_°])'
```

#### Required Heading & Speed

Welcher Steuerkurs und welche Eigengeschwindigkeit sind nötig, um sowohl einen gegebenen Kurs als
auch eine gegebene Geschwindigkeit über Grund einzuhalten, etwa um einen Wegpunkt zu einer festen Zeit
zu erreichen?

* Hauptergebnisse: der rechtweisende Steuerkurs `TH` und die Eigengeschwindigkeit `V`, mit denen
  der rechtweisende Kurs `TC` bei der Geschwindigkeit über Grund `GS` eingehalten wird, bei einem Wind
  der Geschwindigkeit `WS` aus `WD`.
* Zwischenschritte: die Nord- und Ostkomponente `aN` und `aE` des Vektors der Eigengeschwindigkeit
  und der Luvwinkel `WCA`.

* Berechnung von `[TH;V]` (zu steuernder Kurs und Fahrt) für ein Schiff, das 265° mit 15 kn über Grund einhalten muss, in einer nach 185° setzenden Strömung mit 3 kn, also einem Wind aus 005°. Das Buch liest auf seiner Zeichnung 276° und 14,8 kn ab [4, Beispiel 3]:
```rpl
TC=265_° GS=15_knot WD=5_° WS=3_knot
@ Expecting [ aN=1.68124 79530 6 knot aE=-14.68145 32431 knot V=14.77740 38319 knot TH=276.53277 4288 ° WCA=11.53277 42876 ° ]
'ROOT(ⒺRequired Heading & Speed;[aN;aE;V;TH;WCA];[1_knot;1_knot;1_knot;1_°;1_°])'
```


## Aeronautics

Der Abschnitt `Aeronautics` fasst die Rechnungen des Flugbetriebs zusammen. Sein erster Teil,
[Flight Management](#flight management), enthält die Rechnungen des Piloten aus dem Flughandbuch und
dem Wetter: Windkomponenten auf einer Piste, Zeit, Geschwindigkeit und Entfernung, Kraftstoff, Masse
und Schwerpunkt, Höhen, Fluggeschwindigkeiten, Steig- und Sinkflug sowie die Entscheidungspunkte eines
Flugs. Sein zweiter Teil, [Performance](#performance), liefert die Flugleistungen des Flugzeugs aus
seiner Widerstandspolare: Auftrieb und Widerstand, Überziehen, Kurven, Gleitflug, Steigflug,
Reichweite und Flugdauer, Start und Landung.

**Einheiten.** Die Beispiele verwenden die Einheiten der FAA-Handbücher (Knoten, nmi, gal, lb, ft,
inHg); jede Gleichung akzeptiert auch SI-Einheiten.

**Temperaturen.** `°C` und `°F` sind Einheiten mit Nullpunktverschiebung: `20_°C` sind 293,15 K. Eine
Temperatur**differenz**, etwa die Abweichung `ΔISA` von der Standardtemperatur, muss daher in `K`
(oder in `°R` für Fahrenheit-Grade) eingegeben werden: 36 °F über Standard sind `20_K`, während
`36_°F` 275,37 K sind.

**Standardatmosphäre.** Die Höheneinträge verwenden die Troposphäre der Standardatmosphäre, gültig
bis 36 089 ft. Windrichtungen geben an, **woher** der Wind kommt, wie in [Navigation](#navigation),
und für dieselben Größen werden dieselben Namen verwendet: `WD`, `WS`, `GS`, `D`.

Die 84 Variablen im Abschnitt Flight Management sind:

* `WS`: Windgeschwindigkeit (Dim.: Geschwindigkeit)
* `WD`: Richtung, **aus** der der Wind kommt
* `RWY`: Pistenrichtung: Piste 17 ist 170°. Winde von Tower und ATIS sind missweisend,
  wie die Pistenrichtungen; Winde in METAR und TAF sind rechtweisend
* `HW`: Gegenwindkomponente; negativ bei Rückenwind (Dim.: Geschwindigkeit)
* `XW`: Seitenwindkomponente; positiv bei Wind von rechts (Dim.: Geschwindigkeit)
* `D`: Entfernung (Dim.: Länge)
* `GS`: Geschwindigkeit über Grund (Dim.: Geschwindigkeit)
* `ETE`: Voraussichtliche Flugzeit (ETE) (Dim.: Zeit)
* `FFR`: Kraftstoffdurchfluss (Dim.: Volumen/Zeit)
* `Trip`: Kraftstoff für die Strecke (Dim.: Volumen)
* `TRes`: Reservezeit: unter VFR in den Vereinigten Staaten 30 min am Tag und
  45 min bei Nacht [3] (Dim.: Zeit)
* `Rsv`: Reservekraftstoff (Dim.: Volumen)
* `Taxi`: Kraftstoff für Anlassen und Rollen (Dim.: Volumen)
* `FReq`: Für den Flug erforderlicher Kraftstoff (Dim.: Volumen)
* `FOB`: Kraftstoff an Bord (Dim.: Volumen)
* `Extra`: Über den Bedarf hinaus an Bord befindlicher Kraftstoff (Dim.: Volumen)
* `Endur`: Flugdauer, die Flugzeit mit dem Kraftstoff an Bord (Dim.: Zeit)
* `SpR`: Spezifische Reichweite, die je Kraftstoffeinheit geflogene Strecke
  (Dim.: Länge/Volumen)
* `Rng`: Reichweite mit dem Kraftstoff an Bord (Dim.: Länge)
* `ρfuel`: Kraftstoffdichte: 6 lb/gal für AVGAS, 6,8 lb/gal für Jet A und Jet A-1,
  6,5 lb/gal für Jet B [1, Kapitel 10] (Dim.: Masse/Volumen)
* `Wfuel`: Masse des Kraftstoffs an Bord (Dim.: Masse)
* `Wt`: Masse des Flugzeugs (Dim.: Masse)
* `CG`: Schwerpunkt als Hebelarm von der Bezugsebene, nach hinten positiv (Dim.: Länge)
* `Wsh`: Verschobene Masse (Dim.: Masse)
* `Dsh`: Verschiebestrecke, nach vorne negativ (Dim.: Länge)
* `ΔCG`: Änderung des Schwerpunkts (Dim.: Länge)
* `CGn`: Neuer Schwerpunkt (Dim.: Länge)
* `Wch`: Zugeladene Masse, negativ bei Entnahme (Dim.: Masse)
* `Arm`: Hebelarm der zugeladenen oder entnommenen Masse (Dim.: Länge)
* `Wn`: Neue Masse des Flugzeugs (Dim.: Masse)
* `MAC`: Mittlere aerodynamische Flügeltiefe (MAC) (Dim.: Länge)
* `LEMAC`: Hebelarm der Vorderkante der mittleren aerodynamischen Flügeltiefe (Dim.: Länge)
* `PMAC`: Schwerpunkt in Prozent der mittleren aerodynamischen Flügeltiefe
* `QNH`: Höhenmessereinstellung (Dim.: Druck)
* `Hind`: Angezeigte Höhe, abgelesen am auf `QNH` eingestellten Höhenmesser; am Boden die Platzhöhe (Dim.: Länge)
* `ΔHp`: Korrektur von der angezeigten Höhe zur Druckhöhe (Dim.: Länge)
* `Hp`: Druckhöhe, die Höhe in der Standardatmosphäre mit gleichem Druck (Dim.: Länge)
* `OAT`: Außenlufttemperatur (Dim.: Temperatur)
* `Tstd`: Standardtemperatur in der Druckhöhe (Dim.: Temperatur)
* `ΔISA`: Abweichung von der Standardtemperatur, eine Temperaturdifferenz: in K eingeben, niemals in °C oder °F (Dim.: Temperatur)
* `θr`: Temperaturverhältnis `Tstd/OAT`
* `Hd`: Dichtehöhe, die Höhe in der Standardatmosphäre mit gleicher Luftdichte (Dim.: Länge)
* `RH`: Relative Luftfeuchtigkeit als Anteil: 0,8 für 80 %
* `Tc`: Außenlufttemperatur in °C als einfache Zahl
* `fe`, `fHp`: Dampfdruck- und Höhenfaktoren der Feuchtekorrektur
* `ΔHd`: Zunahme der Dichtehöhe durch Luftfeuchtigkeit (Dim.: Länge)
* `Hstn`: Höhe der Station der Höhenmessereinstellung (Dim.: Länge)
* `ΔTA`: Korrektur von der angezeigten zur wahren Höhe, negativ in kalter Luft (Dim.: Länge)
* `TA`: Wahre Höhe über dem mittleren Meeresspiegel (Dim.: Länge)
* `Tdp`: Taupunkt (Dim.: Temperatur)
* `Tdc`: Taupunkt in °C als einfache Zahl
* `Hcb`: Höhe der Basis von Cumuluswolken über Grund (Dim.: Länge)
* `CAS`: Kalibrierte Fluggeschwindigkeit (CAS) (Dim.: Geschwindigkeit)
* `TAS`: Wahre Eigengeschwindigkeit (TAS) (Dim.: Geschwindigkeit)
* `DRat`: Dichteverhältnis, die Luftdichte bezogen auf ihren Standardwert auf Meereshöhe
* `qc`: Staudruck, Gesamtdruck minus statischer Druck (Dim.: Druck)
* `Ps`: Statischer Druck (Dim.: Druck)
* `Mach`: Mach-Zahl
* `IAT`: Angezeigte Lufttemperatur, im Flug abgelesen (Dim.: Temperatur)
* `Kr`: Recovery-Faktor des Temperaturfühlers, 0,7 bis 1
* `Ti`: Angezeigte Lufttemperatur in K als einfache Zahl
* `FPA`: Flugbahnwinkel, im Steigflug positiv, im Sinkflug negativ
* `Grd`: Gradient, der Tangens des Flugbahnwinkels
* `GPct`: Gradient in Prozent
* `Gft`: Gradient in Fuß pro Seemeile
* `VS`: Vertikalgeschwindigkeit, mit dem Vorzeichen von `FPA` (Dim.: Geschwindigkeit)
* `Hcr`: Reiseflughöhe (Dim.: Länge)
* `Htgt`: Zielhöhe am Ende des Sinkflugs (Dim.: Länge)
* `ΔH`: Abzubauende Höhe (Dim.: Länge)
* `DTOD`: Entfernung des Sinkflugbeginns (Top of Descent) vom Ziel (Dim.: Länge)
* `TTOD`: Zeit vom Sinkflugbeginn bis zum Ziel (Dim.: Zeit)
* `GSO`: Geschwindigkeit über Grund beim Weiterflug zum Ziel (Dim.: Geschwindigkeit)
* `GSH`: Geschwindigkeit über Grund beim Rückflug zum Ausgangspunkt (Dim.: Geschwindigkeit)
* `DETP`, `TETP`: Entfernung und Zeit vom Abflug bis zum Punkt gleicher Flugzeit (Dim.: Länge; Zeit)
* `TPNR`, `DPNR`: Zeit und Entfernung vom Abflug bis zum Point of no Return (Dim.: Zeit; Länge)
* `Tbc`: Zeit, in der sich die Peilung einer Station um `ΔBrg` ändert (Dim.: Zeit)
* `ΔBrg`: Änderung der Peilung der Station
* `TSta`, `DSta`: Zeit und Entfernung zur Station (Dim.: Zeit; Länge)
* `Ptire`: Reifendruck der Haupträder (Dim.: Druck)
* `Vhp`: Geschwindigkeit, ab der dynamisches Aquaplaning einsetzen kann (Dim.: Geschwindigkeit)

* Quellen:
  [1] FAA, *Pilot's Handbook of Aeronautical Knowledge*, FAA-H-8083-25C,
  Kapitel 10, *Weight and Balance*, 11, *Aircraft Performance*, und 16,
  *Navigation* ;
  [2] Ed Williams, *Aviation Formulary V1.47*, https://edwilliams.org/avform147.htm ;
  [3] 14 CFR 91.151, *Fuel requirements for flight in VFR conditions* ;
  [4] FAA, *Aircraft Weight and Balance Handbook*, FAA-H-8083-1B ;
  [5] FAA, *Pilot's Handbook of Aeronautical Knowledge*, FAA-H-8083-25C,
  Kapitel 8, *Flight Instruments*, und 12, *Weather Theory* ;
  [6] J. G. Leishman, *Introduction to Aerospace Flight Vehicles*,
  Embry-Riddle Aeronautical University, *Determination of Altitude* und
  *Airspeed* ;
  [7] FAA, *Terminal Procedures Publication*, Legende, Tabellen *Rate of Climb*
  und *Rate of Descent* ;
  [8] E. Davenport, *Equal Time Points*, code7700.com.

### Flight Management

Die Rechnungen des Piloten aus dem Flughandbuch und dem Wetter, in
sieben Untermenüs:
[Runway](#runway),
[Time & Distance](#time & distance),
[Fuel & Endurance](#fuel & endurance),
[Weight & Balance](#weight & balance),
[Altitudes](#altitudes),
[Airspeeds](#airspeeds) und
[Climb & Descent](#climb & descent).

#### Runway

Der Wind auf der Piste und die Gefahr von Aquaplaning auf einer nassen Piste.

Einträge: [Headwind & Crosswind](#headwind & crosswind) und [Hydroplaning Speed](#hydroplaning speed).

#### Headwind & Crosswind

Die Komponenten des Winds längs und quer zu einer Piste, die entscheiden, ob ein Start oder eine
Landung innerhalb des Seitenwinds bleibt, den das Flugzeug bewältigen kann.

![Runway wind](img/RunwayWind.bmp)

* Hauptergebnisse: der Gegenwind `HW`, negativ bei Rückenwind, und der Seitenwind `XW`, positiv
  bei Wind von rechts, für einen Wind der Geschwindigkeit `WS` aus `WD` auf einer Piste mit der
  Richtung `RWY`.
* Umgekehrt gelöst, liefert der Eintrag den stärksten zulässigen Wind aus einer gegebenen Richtung
  für eine gegebene Seitenwindgrenze.

* Berechnung von `[HW;XW]` (Gegenwind; Seitenwind) für einen Wind aus 060° mit 20 kt auf Piste 03 [2]:
```rpl
WS=20_knot WD=60_° RWY=30_°
@ Expecting [ HW=17.32050 80757 knot XW=10. knot ]
'ROOT(ⒺHeadwind & Crosswind;[HW;XW];[1_knot;1_knot])'
```

* Berechnung von `[HW;XW]` für einen Wind aus 140° mit 25 kt auf Piste 17. Das Buch liest auf seinem Seitenwinddiagramm 22 kt und 13 kt ab; der Seitenwind kommt von links [1, Kapitel 11, Beispielaufgabe 10]:
```rpl
WS=25_knot WD=140_° RWY=170_°
@ Expecting [ HW=21.65063 50946 knot XW=-12.5 knot ]
'ROOT(ⒺHeadwind & Crosswind;[HW;XW];[1_knot;1_knot])'
```

* Berechnung von `[WS;HW]` (stärkster Wind; dessen Gegenwindkomponente) für einen nachgewiesenen Seitenwind von 15 kt, bei einem Wind 30° neben der Pistenrichtung:
```rpl
XW=15_knot WD=30_° RWY=0_°
@ Expecting [ WS=30. knot HW=25.98076 21135 knot ]
'ROOT(ⒺHeadwind & Crosswind;[WS;HW];[10_knot;1_knot])'
```

#### Hydroplaning Speed

Auf einer nassen Piste können die Reifen oberhalb einer vom Reifendruck abhängigen Geschwindigkeit
auf einem Wasserfilm aufschwimmen und jede Bremswirkung verlieren.

* Hauptergebnis: die Geschwindigkeit `Vhp`, ab der dynamisches Aquaplaning einsetzen kann, für den
  Reifendruck `Ptire` der Haupträder.

* Berechnung von `Vhp` (Aquaplaninggeschwindigkeit) für Reifen mit 36 psi Druck. Das Buch gibt 54 kt an [1, Kapitel 11]:
```rpl
Ptire=36_psi
@ Expecting Vhp=54. knot
'ROOT(ⒺHydroplaning Speed;Vhp;1_knot)'
```

#### Time & Distance

Zeit, Geschwindigkeit und Entfernung sowie die Zeit bis zu einer Funkstation.

Einträge: [Time Speed & Distance](#time speed & distance) und [Time & Distance to Station](#time & distance to station).

#### Time Speed & Distance

Die mit der Geschwindigkeit über Grund `GS` während der Flugzeit `ETE` geflogene Entfernung `D`.
Nach der jeweils unbekannten der drei Größen auflösen.

* Berechnung von `ETE` (Flugzeit) für 210 nmi bei einer Geschwindigkeit über Grund von 140 kt [1, Kapitel 16]:
```rpl
D=210_nmi GS=140_knot
@ Expecting ETE=1.5 h
'ROOT(ⒺTime Speed & Distance;ETE;1_h)'
```

#### Time & Distance to Station

Beim Queren eines Radials ergibt die Zeit, in der sich die Peilung einer Station ändert, die
Flugzeit zu ihr: die „1-zu-60“-Regel.

* Hauptergebnisse: die Zeit `TSta` und die Entfernung `DSta` zur Station, wenn sich ihre Peilung
  in der Zeit `Tbc` bei der Geschwindigkeit über Grund `GS` um `ΔBrg` ändert.

* Berechnung von `[TSta;DSta]` (Zeit; Entfernung zur Station), wenn sich die Peilung in 2 min um 10° ändert, bei 120 kt. Das Buch gibt 12 min an [1, Kapitel 16]:
```rpl
Tbc=120_s ΔBrg=10_° GS=120_knot
@ Expecting [ TSta=12. min DSta=24. nmi ]
'ROOT(ⒺTime & Distance to Station;[TSta;DSta];[1_min;1_nmi])'
```

#### Fuel & Endurance

Der Kraftstoff für einen Flug, wie lange und wie weit er reicht, und die Punkte, die über
Weiterflug oder Umkehr entscheiden.

Einträge: [Fuel Required](#fuel required), [Endurance & Range](#endurance & range), [Equal Time Point](#equal time point) und [Point of No Return](#point of no return).

#### Fuel Required

Der für einen Flug benötigte Kraftstoff: die Strecke mit dem Kraftstoffdurchfluss `FFR` während
`ETE`, eine Reserve für die Zeit `TRes` und der Kraftstoff für Anlassen und Rollen.

* Hauptergebnisse: der Streckenkraftstoff `Trip`, die Reserve `Rsv`, der erforderliche Kraftstoff
  `FReq` und `Extra`, der über den Bedarf hinaus an Bord befindliche Kraftstoff `FOB`.

* Berechnung von `Trip` (Streckenkraftstoff) für 400 nmi bei 100 kt, also 4 h, bei 5 gal/h [1, Kapitel 16]:
```rpl
FFR=5_gal/h ETE=4_h
@ Expecting Trip=20 gal
'ROOT(ⒺFuel Required;Trip;1_gal)'
```

* Berechnung von `[Trip;Rsv;FReq;Extra]` (Streckenkraftstoff; Reserve; erforderlicher Kraftstoff; zusätzlicher Kraftstoff) für einen Flug von 30 min bei 8 gal/h, mit der VFR-Tagesreserve von 30 min, 1 gal für das Rollen und 38 gal an Bord [1, Kapitel 16; 3]:
```rpl
FFR=8_gal/h ETE=0.5_h TRes=0.5_h Taxi=1_gal FOB=38_gal
@ Expecting [ Trip=4. gal Rsv=4. gal FReq=9. gal Extra=29. gal ]
'ROOT(ⒺFuel Required;[Trip;Rsv;FReq;Extra];[1_gal;1_gal;1_gal;1_gal])'
```

#### Endurance & Range

Wie lange und wie weit der Kraftstoff an Bord reicht.

* Hauptergebnisse: die Flugdauer `Endur` beim Kraftstoffdurchfluss `FFR`, die spezifische
  Reichweite `SpR` bei der Geschwindigkeit über Grund `GS`, die Reichweite `Rng` und die Masse
  `Wfuel` des Kraftstoffs an Bord bei einer Kraftstoffdichte `ρfuel`.

* Berechnung von `[Endur;SpR;Rng;Wfuel]` (Flugdauer; spezifische Reichweite; Reichweite; Kraftstoffmasse) mit 38 gal AVGAS bei 6,9 gal/h und 116 mph. Die Tabelle des Buchs gibt 5,5 h und 635 mi an; die exakten Werte sind 5,51 h und 555,1 nmi, also 638,8 mi [1, Kapitel 11, Beispielaufgabe 6]:
```rpl
FOB=38_gal FFR=6.9_gal/h GS=116_mph ρfuel=6_lb/gal
@ Expecting [ Endur=5.50724 63768 1 h SpR=14.60887 59508 nmi/gal Rng=555.13728 613 nmi Wfuel=228 lb ]
'ROOT(ⒺEndurance & Range;[Endur;SpR;Rng;Wfuel];[1_h;1_nmi/gal;1_nmi;1_lb])'
```

#### Equal Time Point

Der Punkt gleicher Flugzeit ist der Punkt einer Route, von dem aus der Weiterflug zum Ziel ebenso
lange dauert wie die Rückkehr: der Punkt, der nach einem Triebwerksausfall oder einem medizinischen
Notfall über Weiterflug oder Umkehr entscheidet.

![Equal time point and point of no return](img/EqualTimePoint.bmp)

* Hauptergebnisse: die Entfernung `DETP` und die Zeit `TETP` vom Abflug bis zum Punkt gleicher
  Flugzeit, auf einer Route der Länge `D`, mit den Geschwindigkeiten über Grund `GSO` beim Weiterflug
  und `GSH` beim Rückflug.

* Berechnung von `[DETP;TETP]` (Entfernung; Zeit bis zum Punkt gleicher Flugzeit) für eine Überquerung von 1 722 nmi, mit 502 kt beim Weiterflug und 384 kt beim Rückflug. Die Quelle gibt 746 nmi an [8]:
```rpl
D=1722_nmi GSO=502_knot GSH=384_knot
@ Expecting [ DETP=746.32957 1106 nmi TETP=1.48671 22930 4 h ]
'ROOT(ⒺEqual Time Point;[DETP;TETP];[1_nmi;1_h])'
```

#### Point of No Return

Der Point of no Return ist der fernste Punkt, von dem aus das Flugzeug mit dem Kraftstoff an Bord
noch zu seinem Abflugort zurückkehren kann.

![Equal time point and point of no return](img/EqualTimePoint.bmp)

* Hauptergebnisse: die Zeit `TPNR` und die Entfernung `DPNR` vom Abflug bis zum Point of no
  Return, für eine Flugdauer `Endur`, den nutzbaren Kraftstoff ohne Reserve, und die
  Geschwindigkeiten über Grund `GSO` auf dem Hinweg und `GSH` auf dem Rückweg.

* Berechnung von `[TPNR;DPNR]` (Zeit; Entfernung bis zum Point of no Return) mit 5 h nutzbarem Kraftstoff, mit 120 kt auf dem Hinweg und 180 kt auf dem Rückweg. Probe: 3 h hin, dann 360 nmi zurück mit 180 kt in 2 h:
```rpl
Endur=5_h GSO=120_knot GSH=180_knot
@ Expecting [ TPNR=3 h DPNR=360. nmi ]
'ROOT(ⒺPoint of No Return;[TPNR;DPNR];[1_h;1_nmi])'
```

#### Weight & Balance

Der Schwerpunkt, wenn Massen verschoben, zugeladen oder entnommen werden, und seine Lage auf der
mittleren aerodynamischen Flügeltiefe.

Einträge: [Weight Shift](#weight shift), [Weight Change](#weight change) und [CG in % MAC](#cg in % mac).

#### Weight Shift

Das Verschieben einer Masse im Flugzeug verschiebt seinen Schwerpunkt, während die Masse des
Flugzeugs gleich bleibt. Hebelarme werden von der Bezugsebene aus gemessen, nach hinten positiv.

* Hauptergebnisse: die Änderung `ΔCG` und der neue Schwerpunkt `CGn`, wenn eine Masse `Wsh` in
  einem Flugzeug der Masse `Wt` mit dem Schwerpunkt bei `CG` um `Dsh` verschoben wird, nach vorne
  negativ.
* Nach `Wsh` aufgelöst, liefert der Eintrag die Masse, die verschoben werden muss, um den Schwerpunkt
  wieder in eine Grenze zu bringen.

* Berechnung von `[ΔCG;CGn]` (Änderung des Schwerpunkts; neuer Schwerpunkt), wenn 100 lb von Station 30 nach Station 150 verschoben werden, in einem Flugzeug von 8 000 lb mit dem Schwerpunkt bei 77 in [1, Kapitel 10]:
```rpl
Wsh=100_lb Dsh=120_in Wt=8000_lb CG=77_in
@ Expecting [ ΔCG=1.5 in CGn=78.5 in ]
'ROOT(ⒺWeight Shift;[ΔCG;CGn];[1_in;1_in])'
```

* Berechnung von `[ΔCG;Wsh]` (Änderung des Schwerpunkts; zu verschiebende Masse), um den Schwerpunkt eines Flugzeugs von 7 800 lb von 81,5 in auf seine hintere Grenze von 80,5 in zurückzubringen, indem Fracht um 120 in nach vorne verschoben wird [1, Kapitel 10]:
```rpl
Dsh=-120_in Wt=7800_lb CG=81.5_in CGn=80.5_in
@ Expecting [ ΔCG=-1. in Wsh=65. lb ]
'ROOT(ⒺWeight Shift;[ΔCG;Wsh];[1_in;1_lb])'
```

#### Weight Change

Das Zuladen oder Entnehmen einer Masse ändert sowohl die Masse des Flugzeugs als auch seinen
Schwerpunkt.

* Hauptergebnisse: die neue Masse `Wn` und der neue Schwerpunkt `CGn`, wenn eine Masse `Wch`,
  negativ bei Entnahme, beim Hebelarm `Arm` einem Flugzeug der Masse `Wt` mit dem Schwerpunkt bei
  `CG` zugeladen wird.

* Berechnung von `[Wn;CGn]` (neue Masse; neuer Schwerpunkt), wenn bei Station 150 140 lb zu einem Flugzeug von 6 860 lb mit dem Schwerpunkt bei 80 in zugeladen werden [1, Kapitel 10]:
```rpl
Wt=6860_lb CG=80_in Wch=140_lb Arm=150_in
@ Expecting [ Wn=7 000 lb CGn=81.4 in ]
'ROOT(ⒺWeight Change;[Wn;CGn];[1_lb;1_in])'
```

* Berechnung von `[Wn;CGn]`, wenn bei Station 150 100 lb aus einem Flugzeug von 6 100 lb mit dem Schwerpunkt bei 80 in entnommen werden. Das Buch rundet die Änderung des Schwerpunkts auf 1,2 in und findet 78,8 in [1, Kapitel 10]:
```rpl
Wt=6100_lb CG=80_in Wch=-100_lb Arm=150_in
@ Expecting [ Wn=6 000 lb CGn=78.83333 33333 in ]
'ROOT(ⒺWeight Change;[Wn;CGn];[1_lb;1_in])'
```

#### CG in % MAC

Große Flugzeuge geben die Lage ihres Schwerpunkts in Prozent der mittleren aerodynamischen
Flügeltiefe `MAC` an, gezählt von deren Vorderkante `LEMAC`.

![Mean aerodynamic chord](img/MeanAerodynamicChord.bmp)

* Hauptergebnis: `PMAC`, der Schwerpunkt `CG` in Prozent von `MAC`.

* Berechnung von `PMAC` (Schwerpunkt in % MAC) für einen Schwerpunkt bei 161 in, mit der Vorderkante der MAC bei 144 in und einer MAC von 62 in. Das Buch gibt 27,4 % an [4, Kapitel 3]:
```rpl
CG=161_in LEMAC=144_in MAC=62_in
@ Expecting PMAC=27.41935 48387
'ROOT(ⒺCG in % MAC;PMAC;1)'
```

* Berechnung von `CG` für einen Schwerpunkt bei 27,4 % derselben MAC. Das Buch schreibt 160,9 in und schneidet die Stellen ab, statt sie zu runden [4, Kapitel 3]:
```rpl
PMAC=27.4 LEMAC=144_in MAC=62_in
@ Expecting CG=160.988 in
'ROOT(ⒺCG in % MAC;CG;150_in)'
```

#### Altitudes

Druck- und Dichtehöhe, die Standardtemperatur, die Temperaturkorrektur bei Kälte und die Basis
von Cumuluswolken.

Einträge: [Pressure Altitude](#pressure altitude), [ISA Deviation](#isa deviation), [Density Altitude](#density altitude), [Humidity Correction](#humidity correction), [True Altitude](#true altitude) und [Cloud Base](#cloud base).

#### Pressure Altitude

Die Druckhöhe `Hp` ist die Anzeige des Höhenmessers, wenn er auf den Standarddruck von 29,92 inHg
bzw. 1 013,25 hPa eingestellt ist. Sie ist der Ausgangspunkt der Leistungsdiagramme und oberhalb der
Übergangshöhe die Flugfläche.

* Hauptergebnisse: die Korrektur `ΔHp` und die Druckhöhe `Hp` für eine angezeigte Höhe `Hind`,
  abgelesen bei auf `QNH` eingestelltem Höhenmesser. Am Boden ist `Hind` die Platzhöhe.
* Die Faustregel, 1 000 ft je inHg oder etwa 27 ft je hPa, liegt in Meereshöhennähe nahe an dieser
  exakten Formel.

* Berechnung von `[ΔHp;Hp]` (Korrektur; Druckhöhe) für einen Flugplatz in 5 883 ft mit einer Höhenmessereinstellung von 30,10 inHg. Das Buch findet 5 718 ft [1, Kapitel 11, Beispielaufgabe 1]:
```rpl
Hind=5883_ft QNH=30.10_inHg
@ Expecting [ ΔHp=-164.90698 7072 ft Hp=5 718.09301 293 ft ]
'ROOT(ⒺPressure Altitude;[ΔHp;Hp];[1_ft;1_ft])'
```

* Berechnung von `[ΔHp;Hp]` auf Meereshöhe mit einer Höhenmessereinstellung von 28,0 inHg. Die Tabelle des Buchs gibt +1 824 ft an [1, Kapitel 11, Abbildung 11-3]:
```rpl
Hind=0_ft QNH=28.0_inHg
@ Expecting [ ΔHp=1 824.91706 57 ft Hp=1 824.91706 57 ft ]
'ROOT(ⒺPressure Altitude;[ΔHp;Hp];[1_ft;1_ft])'
```

#### ISA Deviation

Die Standardtemperatur `Tstd` in einer Druckhöhe und die Abweichung `ΔISA` der
Außenlufttemperatur `OAT` davon. Leistungsdiagramme werden oft mit `ΔISA` abgelesen.

* `ΔISA` ist eine Temperaturdifferenz: in `K` eingeben, niemals in `°C` oder
  `°F`.

* Berechnung von `[Tstd;OAT]` (Standardtemperatur; Außenlufttemperatur) in 6 000 ft, 36 °F über Standard, also 20 K. Das Ergebnis, 296,26 K, sind 23,11 °C [1, Kapitel 11, Beispielaufgabe 7]:
```rpl
Hp=6000_ft ΔISA=20_K
@ Expecting [ Tstd=276.2628 K OAT=296.2628 K ]
'ROOT(ⒺISA Deviation;[Tstd;OAT];[1_K;1_K])'
```

* Berechnung von `[Tstd;ΔISA]` (Standardtemperatur; Abweichung) auf Meereshöhe bei 22 °C [1, Kapitel 11, Beispielaufgabe 5]:
```rpl
Hp=0_ft OAT=22_°C
@ Expecting [ Tstd=288.15 K ΔISA=7. K ]
'ROOT(ⒺISA Deviation;[Tstd;ΔISA];[1_K;1_K])'
```

#### Density Altitude

Die Dichtehöhe `Hd` ist die Höhe in der Standardatmosphäre, in der die Luft dieselbe Dichte hat.
Sie bestimmt Motorleistung, Auftrieb und Propellerschub: An einem heißen Tag auf einem hoch gelegenen
Flugplatz verhält sich das Flugzeug, als befände es sich viel höher.

* Hauptergebnisse: die Dichtehöhe `Hd` für eine Druckhöhe `Hp` und eine Außenlufttemperatur
  `OAT`, mit der Standardtemperatur `Tstd` und dem Temperaturverhältnis `θr` als Zwischenschritten.
  Die Formel ist in der Troposphäre exakt.
* Die Faustregel `Hd ≈ Hp + 118.6 ft/K·ΔISA` (die FAA rundet sie auf 120 ft je °C) liegt für
  mäßige Abweichungen nahe daran.

* Berechnung von `[Tstd;θr;Hd]` (Standardtemperatur; Temperaturverhältnis; Dichtehöhe) in einer Druckhöhe von 8 000 ft und 18 °C. Die Quelle gibt 10 145 ft an und 10 236 ft nach der Faustregel [2]:
```rpl
Hp=8000_ft OAT=18_°C
@ Expecting [ Tstd=272.3004 K θr=0.93525 81143 74 Hd=10 144.65994 68 ft ]
'ROOT(ⒺDensity Altitude;[Tstd;θr;Hd];[1_K;1;1_ft])'
```

* Berechnung von `[Tstd;θr;Hd]` in einer Druckhöhe von 6 300 m und 32 °C. Das Ergebnis, 26 693,5 ft, sind 8 136 m, wie in der Quelle [6]:
```rpl
Hp=6300_m OAT=32_°C
@ Expecting [ Tstd=247.2 K θr=0.81009 33966 9 Hd=26 693.49310 57 ft ]
'ROOT(ⒺDensity Altitude;[Tstd;θr;Hd];[1_K;1;1_ft])'
```

#### Humidity Correction

Feuchte Luft ist leichter als trockene Luft: Sie erhöht die Dichtehöhe. Diese empirische Korrektur
von Ed Williams liefert die Zunahme `ΔHd`, die zur für trockene Luft berechneten Dichtehöhe
addiert wird.

* Hauptergebnis: `ΔHd` für eine relative Luftfeuchtigkeit `RH`, als Anteil angegeben (0,8 für
  80 %), eine Außenlufttemperatur `OAT` und eine Druckhöhe `Hp`.
* Zwischenschritte: `Tc`, die Temperatur in °C als einfache Zahl, und die Faktoren `fe` und `fHp`
  der Formel.

* Berechnung von `[Tc;fe;fHp;ΔHd]` (Temperatur; Faktoren; Feuchtekorrektur) auf Meereshöhe, 30 °C und 100 % Luftfeuchtigkeit. Die Quelle gibt 565 ft an [2]:
```rpl
Hp=0_ft OAT=30_°C RH=1
@ Expecting [ Tc=30. fe=6.98538 58062 5 fHp=1. ΔHd=565.12469 7111 ft ]
'ROOT(ⒺHumidity Correction;[Tc;fe;fHp;ΔHd];[1;1;1;1_ft])'
```

* Berechnung von `[Tc;fe;fHp;ΔHd]` in 5 000 ft, 40 °C und 80 % Luftfeuchtigkeit. Die Quelle gibt 977 ft an [2]:
```rpl
Hp=5000_ft OAT=40_°C RH=0.8
@ Expecting [ Tc=40. fe=12.16052 37341 fHp=1.20217 14995 ΔHd=977.38190 267 ft ]
'ROOT(ⒺHumidity Correction;[Tc;fe;fHp;ΔHd];[1;1;1;1_ft])'
```

#### True Altitude

In kalter Luft ist die Atmosphäre zusammengedrückt, und das Flugzeug befindet sich tiefer, als sein
Höhenmesser anzeigt: eine Gefahr über Gelände, die von Anflugverfahren korrigiert wird. Dies ist die
von Ed Williams angegebene Form.

* Hauptergebnisse: die Korrektur `ΔTA`, negativ in kalter Luft, und die wahre Höhe `TA` für eine
  angezeigte Höhe `Hind`, mit an einer Station der Höhe `Hstn` eingestelltem Höhenmesser, einer
  Abweichung `ΔISA` von der Standardtemperatur und einer Außenlufttemperatur `OAT`, beide am
  Flugzeug.

* Berechnung von `[ΔTA;TA]` (Korrektur; wahre Höhe) 1 000 ft über einer Station auf Meereshöhe, an der −10 °C herrschen, also −11,98 °C und 25 K unter Standard am Flugzeug. Die ICAO-Tabelle für niedrige Temperaturen, auf Zehner aufgerundet, gibt 100 ft an [2; 5, Kapitel 8]:
```rpl
Hind=1000_ft Hstn=0_ft ΔISA=-25_K OAT=-11.98_°C
@ Expecting [ ΔTA=-95.72309 22388 ft TA=904.27690 7761 ft ]
'ROOT(ⒺTrue Altitude;[ΔTA;TA];[1_ft;1_ft])'
```

#### Cloud Base

Die Basis von Cumuluswolken, wo aufsteigende Luft bis auf ihren Taupunkt abkühlt: Temperatur und
Taupunkt nähern sich um etwa 4,4 °F je 1 000 ft an.

* Hauptergebnis: die Höhe `Hcb` der Wolkenbasis über Grund, für eine Außenlufttemperatur `OAT` und
  einen Taupunkt `Tdp`, beide am Boden gemessen.
* Zwischenschritte: `Tc` und `Tdc`, beide Temperaturen in °C als einfache Zahlen.

* Berechnung von `[Tc;Tdc;Hcb]` (Temperatur; Taupunkt; Wolkenbasis) für 85 °F und einen Taupunkt von 71 °F. Das Buch gibt 3 180 ft an und schneidet die Stellen von 14/4,4 ab [5, Kapitel 12]:
```rpl
OAT=85_°F Tdp=71_°F
@ Expecting [ Tc=29.44444 44444 Tdc=21.66666 66667 Hcb=3 181.81811 111 ft ]
'ROOT(ⒺCloud Base;[Tc;Tdc;Hcb];[1;1;1_ft])'
```

#### Airspeeds

Von der kalibrierten zur wahren Eigengeschwindigkeit, bei geringer Geschwindigkeit und mit der
Kompressibilität der Luft.

Einträge: [True Airspeed](#true airspeed) und [Mach & True Airspeed](#mach & true airspeed).

#### True Airspeed

Die wahre Eigengeschwindigkeit `TAS` aus der kalibrierten Fluggeschwindigkeit `CAS`, bei geringer
Geschwindigkeit (Mach unter 0,3, wo kalibrierte und äquivalente Fluggeschwindigkeit gleich sind). Der
Fahrtmesser misst den Staudruck, der von der Luftdichte abhängt: Je dünner die Luft, desto schneller
das Flugzeug bei gleicher Anzeige.

* Hauptergebnis: `TAS` für eine Druckhöhe `Hp` und eine Außenlufttemperatur `OAT`, mit dem
  Dichteverhältnis `DRat` als Zwischenschritt.
* Die Faustregel addiert 2 % je 1 000 ft. Die Korrektur von angezeigter zu kalibrierter
  Fluggeschwindigkeit stammt aus der Tabelle des Flughandbuchs.

* Berechnung von `[DRat;TAS]` (Dichteverhältnis; wahre Eigengeschwindigkeit) in 4 200 ft und bei 68,4 °F, für eine kalibrierte Fluggeschwindigkeit von 134,9 kt. Die Quelle rundet das Dichteverhältnis auf 0,841 und findet 147,1 kt [6]:
```rpl
Hp=4200_ft OAT=68.4_°F CAS=134.9_knot
@ Expecting [ DRat=0.84200 27064 51 TAS=147.01281 9202 knot ]
'ROOT(ⒺTrue Airspeed;[DRat;TAS];[1;1_knot])'
```

#### Mach & True Airspeed

Die Mach-Zahl und die wahre Eigengeschwindigkeit aus der kalibrierten Fluggeschwindigkeit, mit der
Kompressibilität der Luft, wie es ein Luftdatenrechner tut. Oberhalb von etwa 200 kt ist die Formel
für geringe Geschwindigkeit aus True Airspeed nicht mehr genau.

* Hauptergebnisse: die Mach-Zahl `Mach`, die Außenlufttemperatur `OAT` und die wahre
  Eigengeschwindigkeit `TAS` für eine kalibrierte Fluggeschwindigkeit `CAS`, eine Druckhöhe `Hp` und
  die angezeigte Lufttemperatur `IAT`, gemessen von einem Fühler mit dem Recovery-Faktor `Kr`.
* Zwischenschritte: der Staudruck `qc`, der statische Druck `Ps` und `Ti`, die angezeigte
  Temperatur in K als einfache Zahl.
* Die Gleichung `Mach Number` im Abschnitt Waves berechnet dieselbe Mach-Zahl aus der
  Schallgeschwindigkeit.

* Berechnung von `[qc;Ps;Mach;Ti;OAT;TAS]` (Staudruck; statischer Druck; Mach; Temperaturen; wahre Eigengeschwindigkeit) bei 250 kt, 10 000 ft, mit einer angezeigten Temperatur von 2 °C und einem Recovery-Faktor von 0,8. Die Quelle gibt Mach 0,4523, −6,72 °C und 287,7 kt an [2]:
```rpl
CAS=250_knot Hp=10000_ft IAT=2_°C Kr=0.8
@ Expecting [ qc=104.98222 864 hPa Ps=696.81641 3877 hPa Mach=0.45227 51142 87 Ti=275.15 OAT=266.43015 5408 K TAS=287.67416 9311 knot ]
'ROOT(ⒺMach & True Airspeed;[qc;Ps;Mach;Ti;OAT;TAS];[1_hPa;1_hPa;0.5;1;1_K;1_knot])'
```

#### Climb & Descent

Der Gradient eines Steig- oder Sinkflugs, die Vertikalgeschwindigkeit und der Beginn eines
Sinkflugs.

Einträge: [Climb & Descent Gradient](#climb & descent gradient) und [Top of Descent](#top of descent).

#### Climb & Descent Gradient

Der Gradient einer Flugbahn in seinen drei üblichen Formen und die Vertikalgeschwindigkeit, die
sich daraus bei einer gegebenen Geschwindigkeit über Grund ergibt.

* Hauptergebnisse: der Gradient `Grd`, in Prozent `GPct` und in Fuß pro Seemeile `Gft`, und die
  Vertikalgeschwindigkeit `VS` für einen Flugbahnwinkel `FPA` bei einer Geschwindigkeit über Grund
  `GS`.
* `FPA` und `VS` sind im Steigflug positiv und im Sinkflug negativ: Ein Eintrag dient beiden.
* Die Faustregeln: Ein 3°-Gleitpfad entspricht etwa 318 ft pro Seemeile, und seine
  Vertikalgeschwindigkeit etwa dem Fünffachen der Geschwindigkeit über Grund.

* Berechnung von `[Grd;GPct;Gft;VS]` (Gradient; Prozent; ft/nmi; Vertikalgeschwindigkeit) für einen 3°-Steigflug bei 120 kt. Die FAA-Tabelle gibt 318 ft/nmi und 637 ft/min an [7]:
```rpl
FPA=3_° GS=120_knot
@ Expecting [ Grd=0.05240 77792 83 GPct=5.24077 79283 Gft=318.43571 9498 VS=636.87143 8531 ft/min ]
'ROOT(ⒺClimb & Descent Gradient;[Grd;GPct;Gft;VS];[0.1;1;1;1_ft/min])'
```

* Berechnung von `[Grd;FPA;GPct;VS]` für ein Abflugverfahren, das 200 ft/nmi verlangt, bei 120 kt. Die FAA-Tabelle gibt 3,29 % und 400 ft/min an [7]:
```rpl
Gft=200 GS=120_knot
@ Expecting [ Grd=0.03291 57667 15 FPA=1.88525 38508 1 ° GPct=3.29157 66714 6 VS=399.99999 9708 ft/min ]
'ROOT(ⒺClimb & Descent Gradient;[Grd;FPA;GPct;VS];[0.1;1_°;1;1_ft/min])'
```

* Berechnung von `[Grd;GPct;Gft;VS]` für einen 3°-Sinkflug bei 90 kt. Die FAA-Tabelle gibt 478 ft/min an [7]:
```rpl
FPA=-3_° GS=90_knot
@ Expecting [ Grd=-0.05240 77792 83 GPct=-5.24077 79283 Gft=-318.43571 9498 VS=-477.65357 8899 ft/min ]
'ROOT(ⒺClimb & Descent Gradient;[Grd;GPct;Gft;VS];[0.1;1;1;1_ft/min])'
```

#### Top of Descent

Wo der Sinkflug zu beginnen ist, um eine Zielhöhe entlang eines gegebenen Flugbahnwinkels oder
mit einer gegebenen Vertikalgeschwindigkeit zu erreichen.

![Top of descent](img/TopOfDescent.bmp)

* Hauptergebnisse: die Entfernung `DTOD` des Sinkflugbeginns vor dem Ziel, die
  Vertikalgeschwindigkeit `VS` und die Zeit `TTOD` für einen Sinkflug von `Hcr` auf `Htgt` bei einer
  Geschwindigkeit über Grund `GS` entlang des im Sinkflug negativen Flugbahnwinkels `FPA`. Statt
  `FPA` kann `VS` angegeben werden, um mit einer festen Vertikalgeschwindigkeit zu sinken.
* Die Faustregel 3 nmi je 1 000 ft entspricht einem 3°-Pfad.

* Berechnung von `[Grd;ΔH;DTOD;VS;TTOD]` (Gradient; abzubauende Höhe; Entfernung; Vertikalgeschwindigkeit; Zeit) für einen Sinkflug von 9 500 auf 2 000 ft auf einem 3°-Pfad bei 120 kt. Die Faustregel ergibt 22,5 nmi:
```rpl
Hcr=9500_ft Htgt=2000_ft FPA=-3_° GS=120_knot
@ Expecting [ Grd=-0.05240 77792 83 ΔH=7 500 ft DTOD=23.55263 41621 nmi VS=-636.87143 8531 ft/min TTOD=11.77631 7081 min ]
'ROOT(ⒺTop of Descent;[Grd;ΔH;DTOD;VS;TTOD];[0.1;1_ft;1_nmi;1_ft/min;1_min])'
```

* Berechnung von `[Grd;FPA;ΔH;DTOD;TTOD]` für denselben Sinkflug mit 500 ft/min und 150 kt:
```rpl
Hcr=9500_ft Htgt=2000_ft VS=-500_ft/min GS=150_knot
@ Expecting [ Grd=-0.03291 57667 39 FPA=-1.88525 38521 8 ° ΔH=7 500 ft DTOD=37.5 nmi TTOD=15. min ]
'ROOT(ⒺTop of Descent;[Grd;FPA;ΔH;DTOD;TTOD];[0.1;1_°;1_ft;1_nmi;1_min])'
```

### Performance

Das Flugzeug, wie es ist, aus seiner Widerstandspolare: Auftrieb und Widerstand, Überziehen und
Lastvielfaches, Kurven, Gleitflug, Steigflug, Reichweite und Flugdauer, Start und Landung, in
sieben Untermenüs:
[Lift & Drag](#lift & drag),
[Stall & Load Factor](#stall & load factor),
[Turns](#turns),
[Glide](#glide),
[Climb & Power](#climb & power),
[Range & Endurance](#range & endurance) und
[Takeoff & Landing](#takeoff & landing).

**Masse und Gewicht.** Wie in [Flight Management](#flight management) ist `Wt` die **Masse** des
Flugzeugs in lb oder kg; seine Gewichtskraft ist `(Wt_lb)·Ⓒg`. Auftrieb, Widerstand und Schub
sind Kräfte, in lbf oder N.

**Luftdichte.** Die Einträge, die die Luftdichte `ρa` benötigen, berechnen sie aus dem
Dichteverhältnis `DRat` von [True Airspeed](#true airspeed): `ρa` ist 1,225 kg/m³ mal `DRat`.
`DRat=1` angeben für die Standardluft auf Meereshöhe, die Dichte, bei der das Flughandbuch seine
Überziehgeschwindigkeiten angibt; diese sind dann kalibrierte Fluggeschwindigkeiten. Oder `ρa`
direkt angeben: Die Funktion `ρ♁StdAtm` der Bibliothek liefert sie in der Standardatmosphäre für
eine geometrische Höhe.

**Beiwerte.** Auftriebs- und Widerstandsbeiwert `CL` und `CD` sind einfache Zahlen. Die
Widerstandspolare ist parabolisch: `CD` ist `CD0+Kind·CL²`, der Nullauftriebswiderstand plus der
durch den Auftrieb induzierte Widerstand.

**Quellen.** Das FAA-Handbuch rundet seine Zahlen oft, und einige davon sind falsch; die Beispiele
geben den Buchwert neben dem berechneten an.

Die 78 Variablen im Abschnitt Performance sind:

* `ρa`: Luftdichte (Dim.: Masse/Volumen)
* `qd`: Staudruck, `ρa·TAS²/2` (Dim.: Druck)
* `Lift`: Auftrieb (Dim.: Kraft)
* `nLF`: Lastvielfaches, Auftrieb durch Gewicht: 1 im Horizontalflug
* `Sw`: Flügelfläche (Dim.: Fläche)
* `CL`: Auftriebsbeiwert
* `bw`: Spannweite (Dim.: Länge)
* `AR`: Streckung des Flügels, Spannweite zum Quadrat durch Fläche
* `eO`: Oswald-Faktor, 0,7 bis 0,85 bei den meisten Flugzeugen
* `Kind`: Faktor des induzierten Widerstands der Widerstandspolare
* `CD0`: Nullwiderstandsbeiwert (bei Auftrieb null)
* `CD`: Widerstandsbeiwert
* `LD`: Gleitzahl (Auftrieb zu Widerstand), auch Gleitverhältnis oder Finesse genannt
* `Drag`: Widerstand (Dim.: Kraft)
* `LDmax`: Maximale Gleitzahl
* `CLmd`: Auftriebsbeiwert des geringsten Widerstands, bei `LDmax`
* `Vmd`: Geschwindigkeit des geringsten Widerstands (Dim.: Geschwindigkeit)
* `Vmp`: Geschwindigkeit der geringsten Leistung (Dim.: Geschwindigkeit)
* `Vbrj`: Geschwindigkeit der besten Reichweite eines Strahlflugzeugs in konstanter Höhe (Dim.: Geschwindigkeit)
* `CLmax`: Maximaler Auftriebsbeiwert für die Stellung von Klappen und Fahrwerk
* `Vst`: Überziehgeschwindigkeit (Dim.: Geschwindigkeit)
* `φb`: Querneigung (Hängewinkel)
* `Vstn`: Überziehgeschwindigkeit beim Lastvielfachen `nLF` (Dim.: Geschwindigkeit)
* `nlim`: Grenzlastvielfaches
* `VA`: Manövergeschwindigkeit (Dim.: Geschwindigkeit)
* `Vref`: Bezugsgeschwindigkeit, angegeben für die Masse `Wt0` oder geplant für den
  Start oder die Landung (Dim.: Geschwindigkeit)
* `Wt0`: Bezugsmasse des Flugzeugs (Dim.: Masse)
* `Vadj`: An die Masse `Wt` angepasste Geschwindigkeit (Dim.: Geschwindigkeit)
* `nPU`: Lastvielfaches am tiefsten Punkt eines Abfangbogens
* `Rpu`: Radius des Abfangbogens (Dim.: Länge)
* `TRad`: Kurvenradius (Dim.: Länge)
* `TRate`: Drehrate (Dim.: Winkelgeschwindigkeit)
* `Ttrn`: Zeit für einen Vollkreis (Dim.: Zeit)
* `Hpv`: Pivothöhe über Grund (Dim.: Länge)
* `Dgl`: Gleitstrecke über Grund (Dim.: Länge)
* `Tgl`: Gleitzeit (Dim.: Zeit)
* `CLms`: Auftriebsbeiwert des geringsten Sinkens
* `LDms`: Gleitzahl beim geringsten Sinken
* `Vms`: Geschwindigkeit des geringsten Sinkens (Dim.: Geschwindigkeit)
* `VSms`: Geringste Sinkrate, negativ (Dim.: Geschwindigkeit)
* `Preq`: Leistungsbedarf, Widerstand mal Geschwindigkeit (Dim.: Leistung)
* `ηp`: Propellerwirkungsgrad, 0,8 bis 0,85 im Reiseflug
* `Psh`: Wellenleistung des Motors (Dim.: Leistung)
* `Pav`: Verfügbare Wellenleistung (Dim.: Leistung)
* `Thr`: Schub (Dim.: Kraft)
* `ROC0`: Steigrate auf Meereshöhe (Dim.: Geschwindigkeit)
* `Habs`: Absolute Gipfelhöhe, wo die Steigrate auf null sinkt
  (Dim.: Länge)
* `Hsc`: Dienstgipfelhöhe, wo die Steigrate auf 100 ft/min sinkt
  (Dim.: Länge)
* `Hini`, `Hfin`: Anfangs- und Endhöhe (Dim.: Länge)
* `Tclb`: Steigzeit (Dim.: Zeit)
* `BSFC`: Spezifischer Kraftstoffverbrauch eines Kolbenmotors bezogen auf die Leistung, die
  Kraftstoffmasse je Energieeinheit (Dim.: Masse/Energie)
* `TSFC`: Schubspezifischer Kraftstoffverbrauch eines Strahltriebwerks, in `1/h`: der Wert,
  den die Handbücher in lb/(lbf·h) angeben (Dim.: 1/Zeit)
* `FFm`: Kraftstoffdurchfluss als Masse (Dim.: Masse/Zeit)
* `Wini`, `Wfin`: Anfangs- und Endmasse des Flugzeugs (Dim.: Masse)
* `Vini`, `Vfin`: Anfangs- und Endgeschwindigkeit (Dim.: Geschwindigkeit)
* `Ebat`: Nutzbare Energie der Batterie (Dim.: Energie)
* `ηe`: Wirkungsgrad von der Batterie bis zum Propellerschub
* `fLO`: Abhebegeschwindigkeit bezogen auf die Überziehgeschwindigkeit, etwa 1,2
* `fTD`: Aufsetzgeschwindigkeit bezogen auf die Überziehgeschwindigkeit, etwa 1,3
* `fav`: Anteil der Abhebe- bzw. Aufsetzgeschwindigkeit, bei dem die Kräfte gemittelt werden,
  etwa 0,7
* `μr`: Rollreibungsbeiwert: 0,02 auf einer trockenen befestigten Piste, 0,04 bis 0,06 auf
  kurzem Gras, 0,08 bis 0,12 auf langem oder nassem Gras; 0,4 beim Bremsen auf einer trockenen
  Piste
* `VLO`: Abhebegeschwindigkeit (Dim.: Geschwindigkeit)
* `VTD`: Aufsetzgeschwindigkeit (Dim.: Geschwindigkeit)
* `qLO`, `qTD`: Staudruck bei `fav·VLO` bzw. `fav·VTD` (Dim.: Druck)
* `Rav`: Mittlerer Widerstand, Luftwiderstand plus Rollreibung (Dim.: Kraft)
* `sLO`: Startrollstrecke (Dim.: Länge)
* `sLD`: Landerollstrecke (Dim.: Länge)
* `s0`: Strecke unter Bezugsbedingungen (Dim.: Länge)
* `sWnd`: Für den Wind korrigierte Strecke (Dim.: Länge)
* `xW`: Exponent der Masse: 2 für einen Start, 1 für eine Landung
* `fW`: Massenfaktor
* `Vact`: Tatsächliche Geschwindigkeit, verglichen mit der Bezugsgeschwindigkeit `Vref`
  (Dim.: Geschwindigkeit)
* `fV`: Geschwindigkeitsfaktor
* `sCor`: Für Masse und Geschwindigkeit korrigierte Strecke (Dim.: Länge)

Die Einträge verwenden außerdem `Wt`, `TAS`, `GS`, `DRat`, `FPA`, `VS`, `ΔH`, `HW`,
`Endur`, `Rng` und `Wfuel` mit derselben Bedeutung wie in Flight Management.

* Quellen:
  [1] FAA, *Pilot's Handbook of Aeronautical Knowledge*, FAA-H-8083-25C,
  Kapitel 5, *Aerodynamics of Flight*, und 11, *Aircraft Performance* ;
  [2] J. G. Leishman, *Introduction to Aerospace Flight Vehicles*,
  Embry-Riddle Aeronautical University, Kapitel *Flight Range & Endurance*,
  *Climbing, Ceiling & Gliding*, *Takeoff & Landing Performance*, *Maximum
  Lift, Stalling & Spinning*, *Finite Wing Characteristics*, *Maneuvers &
  Gusts* und *Worked Examples: Airplane Performance* ;
  [3] Ed Williams, *Aviation Formulary V1.47*, https://edwilliams.org/avform147.htm ;
  [4] 14 CFR 23.337, *Limit maneuvering load factors*, vor der Änderung 23-64
  von 2017.

#### Lift & Drag

Auftrieb und Widerstand des Flugzeugs aus seiner Widerstandspolare und die daraus folgenden
Geschwindigkeiten.

Einträge: [Lift](#lift), [Drag Polar](#drag polar) und [Characteristic Speeds](#characteristic speeds).

#### Lift

Der Auftrieb ist gleich dem Gewicht mal dem Lastvielfachen; er ist der Staudruck mal der
Flügelfläche mal dem Auftriebsbeiwert.

* Hauptergebnisse: der Auftriebsbeiwert `CL`, der nötig ist, um die Masse `Wt` mit der wahren
  Eigengeschwindigkeit `TAS` bei der Flügelfläche `Sw` und dem Lastvielfachen `nLF` zu fliegen, 1 im
  Horizontalflug; oder die Geschwindigkeit für ein gegebenes `CL`.
* Zwischenschritte: die Luftdichte `ρa` und der Staudruck `qd`.
* Beim gleichen Auftriebsbeiwert ergibt die doppelte Geschwindigkeit den vierfachen Auftrieb.
* Das Handbuch sagt, dass die Luft in 18 000 ft die halbe Dichte wie auf Meereshöhe hat
  [1, Kapitel 5]: Es ist dort aber der Druck, der sich halbiert. Das Dichteverhältnis der
  Standardatmosphäre beträgt 0,57.

* Berechnung von `[DRat;qd;Lift;CL]` (Dichteverhältnis; Staudruck; Auftrieb; Auftriebsbeiwert) für eine Cessna 172 von 2 100 lb bei 120 kt, in Luft von 0,00216 slug/ft³, mit einem Flügel von 174 ft². Die Quelle gibt 0,272 an [2]:
```rpl
Wt=2100_lb TAS=120_knot ρa=0.00216_slug/ft^3 Sw=174_ft^2 nLF=1
@ Expecting [ DRat=0.90874 95899 83 qd=2 121.23984 487 Pa Lift=2 100. lbf CL=0.27241 86027 28 ]
'ROOT(ⒺLift;[DRat;qd;Lift;CL];[1;1_Pa;1_lbf;0.5])'
```

* Berechnung von `[DRat;qd;Lift;CL]` für ein Verkehrsflugzeug von 16 000 kg bei 253 kt, in Luft von 0,9048 kg/m³, mit einem Flügel von 60 m². Die Quelle gibt 0,341 an [2]:
```rpl
Wt=16000_kg TAS=253_knot ρa=0.9048_kg/m^3 Sw=60_m^2 nLF=1
@ Expecting [ DRat=0.73861 22448 98 qd=7 663.73716 447 Pa Lift=35 273.96194 96 lbf CL=0.34123 12570 94 ]
'ROOT(ⒺLift;[DRat;qd;Lift;CL];[1;1_Pa;1_lbf;0.5])'
```

* Berechnung von `[ρa;Lift;qd;TAS]` (Dichte; Auftrieb; Staudruck; wahre Eigengeschwindigkeit), um dieselbe Cessna mit einem Auftriebsbeiwert von 0,5 bei einem Dichteverhältnis von 0,7385 zu fliegen:
```rpl
Wt=2100_lb DRat=0.7385 Sw=174_ft^2 nLF=1 CL=0.5
@ Expecting [ ρa=0.90466 25 kg/m↑3 Lift=2 100. lbf qd=1 155.73038 918 Pa TAS=98.25654 49074 knot ]
'ROOT(ⒺLift;[ρa;Lift;qd;TAS];[1_kg/m^3;1_lbf;1_Pa;100_knot])'
```

#### Drag Polar

Die parabolische Widerstandspolare: Der Widerstandsbeiwert ist der Nullauftriebswiderstand plus
der durch den Auftrieb induzierte Widerstand, der mit der Streckung des Flügels abnimmt.

![Drag polar](img/DragPolar.bmp)

* Hauptergebnisse: die Streckung `AR`, der Faktor des induzierten Widerstands `Kind`, der
  Widerstandsbeiwert `CD`, die Gleitzahl `LD` und der Widerstand `Drag`, für eine Spannweite `bw`,
  eine Flügelfläche `Sw`, einen Oswald-Faktor `eO`, einen Nullwiderstandsbeiwert `CD0` sowie den
  Auftriebsbeiwert `CL` und den Auftrieb `Lift` aus dem Eintrag Lift.
* Umgekehrt gelöst, liefert ein gemessener Widerstand `CD0`.
* Die Gleichung Drag Force im Abschnitt Forces and Energy liefert den Widerstand eines beliebigen
  Körpers aus seinem Widerstandsbeiwert.

* Berechnung von `[AR;Kind;CD;LD;Drag]` (Streckung; Faktor des induzierten Widerstands; Widerstandsbeiwert; Gleitzahl; Widerstand) für die Cessna 172 aus dem Eintrag Lift: 36 ft Spannweite, `CD0` 0,02 und ein Oswald-Faktor von 0,81. Die Quelle gibt 7,45, 0,0239 und 11,38 an, aus gerundeten Beiwerten [2]:
```rpl
bw=36_ft Sw=174_ft^2 CD0=0.02 eO=0.81 CL=0.272419 Lift=2100_lbf
@ Expecting [ AR=7.44827 58620 7 Kind=0.05276 05549 8 CD=2.39154 72192 2⁳⁻² LD=11.39091 03617 Drag=184.35752 1332 lbf ]
'ROOT(ⒺDrag Polar;[AR;Kind;CD;LD;Drag];[1;0.1;0.1;10;1_lbf])'
```

* Berechnung von `[AR;Kind;LD;CD;CD0]` für ein Flugzeug von 2 105 lb, das im Horizontalflug bei einem Auftriebsbeiwert von 0,315 einen Schub von 245 lbf benötigt, mit einem Flügel von 30 ft mal 5,25 ft und einem Oswald-Faktor von 0,75. Die Quelle gibt `CD0` 0,0293 an [2]:
```rpl
Lift=2105_lbf Drag=245_lbf CL=0.315 bw=30_ft Sw=157.5_ft^2 eO=0.75
@ Expecting [ AR=5.71428 57142 9 Kind=0.07427 23067 76 LD=8.59183 67346 9 CD=0.03666 27078 38 CD0=0.02929 30381 99 ]
'ROOT(ⒺDrag Polar;[AR;Kind;LD;CD;CD0];[1;0.1;10;0.1;0.01])'
```

#### Characteristic Speeds

Die aus der Widerstandspolare folgenden Geschwindigkeiten.

* Hauptergebnisse: die maximale Gleitzahl `LDmax`, erreicht beim Auftriebsbeiwert `CLmd` und
  der Geschwindigkeit des geringsten Widerstands `Vmd`; die Geschwindigkeit der geringsten Leistung
  `Vmp`; die Geschwindigkeit der besten Reichweite eines Strahlflugzeugs in konstanter Höhe `Vbrj`.
* `Vmd` ergibt den weitesten Gleitflug, die beste Reichweite eines Propellerflugzeugs und die
  längste Flugdauer eines Strahlflugzeugs. `Vmp` ergibt die längste Flugdauer eines
  Propellerflugzeugs und die geringste Sinkrate; sie beträgt etwa 76 % von `Vmd`.
* Diese Geschwindigkeiten sind wahre Eigengeschwindigkeiten; mit `DRat=1` kalibrierte
  Fluggeschwindigkeiten.

* Berechnung von `[ρa;LDmax;CLmd;Vmd;Vmp;Vbrj]` (Dichte; maximale Gleitzahl; deren Auftriebsbeiwert; Geschwindigkeiten des geringsten Widerstands, der geringsten Leistung und der besten Reichweite eines Strahlflugzeugs) für ein Flugzeug von 2 550 lb mit einem Flügel von 174 ft², `CD0` 0,0319 und `Kind` 0,0610515, auf Meereshöhe. Die Quelle gibt `Vmp` 58,8 kt an, mit einer Dichte von 0,002378 slug/ft³ [2]:
```rpl
Wt=2550_lb Sw=174_ft^2 CD0=0.0319 Kind=0.0610515 DRat=1
@ Expecting [ ρa=1.225 kg/m↑3 LDmax=11.32991 08712 CLmd=0.72284 83135 81 Vmd=77.38532 25844 knot Vmp=58.80012 96453 knot Vbrj=101.84481 2037 knot ]
'ROOT(ⒺCharacteristic Speeds;[ρa;LDmax;CLmd;Vmd;Vmp;Vbrj];[1_kg/m^3;10;1;100_knot;100_knot;100_knot])'
```

* Berechnung von `[DRat;LDmax;CLmd;Vmd;Vmp;Vbrj]` für ein Strahlflugzeug von 5 000 lb mit einem Flügel von 180 ft², `CD0` 0,018 und `Kind` 0,095, in Luft von 0,001066 slug/ft³. Die Quelle gibt 270 kt für die beste Reichweite an [2]:
```rpl
Wt=5000_lb Sw=180_ft^2 CD0=0.018 Kind=0.095 ρa=0.001066_slug/ft^3
@ Expecting [ DRat=0.44848 47513 53 LDmax=12.09127 08352 CLmd=0.43528 57500 66 Vmd=205.00969 5811 knot Vmp=155.77368 2781 knot Vbrj=269.80793 306 knot ]
'ROOT(ⒺCharacteristic Speeds;[DRat;LDmax;CLmd;Vmd;Vmp;Vbrj];[1;10;1;100_knot;100_knot;100_knot])'
```

#### Stall & Load Factor

Die Überziehgeschwindigkeit, wie sie mit dem Lastvielfachen wächst und sich mit der Masse ändert,
die Manövergeschwindigkeit und das Grenzlastvielfache.

Einträge: [Stall Speed](#stall speed), [Load Factor & Accelerated Stall](#load factor & accelerated stall), [Maneuvering Speed & Weight](#maneuvering speed & weight), [Pull Up](#pull up) und [Limit Load Factor](#limit load factor).

#### Stall Speed

Die Geschwindigkeit, bei der der Flügel im Horizontalflug seinen maximalen Auftriebsbeiwert
erreicht.

* Hauptergebnis: die Überziehgeschwindigkeit `Vst` für die Masse `Wt`, die Flügelfläche `Sw` und
  den maximalen Auftriebsbeiwert `CLmax` der Stellung von Klappen und Fahrwerk.
* Mit `DRat=1` ist die Überziehgeschwindigkeit eine kalibrierte Fluggeschwindigkeit, die des
  Flughandbuchs; mit der Dichte des Tages eine wahre Eigengeschwindigkeit.

* Berechnung von `[ρa;Vst]` (Dichte; Überziehgeschwindigkeit) für ein Flugzeug von 20 000 lb mit einem Flügel von 340 ft² und einem `CLmax` von 1,7, bei einem Dichteverhältnis von 0,7385. Die Quelle gibt 117,6 kt an [2]:
```rpl
Wt=20000_lb Sw=340_ft^2 CLmax=1.7 DRat=0.7385
@ Expecting [ ρa=0.90466 25 kg/m↑3 Vst=117.64203 9787 knot ]
'ROOT(ⒺStall Speed;[ρa;Vst];[1_kg/m^3;100_knot])'
```

* Berechnung von `[ρa;Vst]` für ein Flugzeug von 5 200 lb mit einem Flügel von 160 ft² und einem `CLmax` von 2,1 in Landekonfiguration, auf Meereshöhe. Die Quelle gibt 67,6 kt an [2]:
```rpl
Wt=5200_lb Sw=160_ft^2 CLmax=2.1 DRat=1
@ Expecting [ ρa=1.225 kg/m↑3 Vst=67.61121 65536 knot ]
'ROOT(ⒺStall Speed;[ρa;Vst];[1_kg/m^3;100_knot])'
```

#### Load Factor & Accelerated Stall

In einer Horizontalkurve muss der Auftrieb das Gewicht tragen und das Flugzeug drehen: Das
Lastvielfache wächst mit der Querneigung, und die Überziehgeschwindigkeit mit der Quadratwurzel des
Lastvielfachen.

* Hauptergebnisse: das Lastvielfache `nLF` für die Querneigung `φb` und die
  Überziehgeschwindigkeit `Vstn` bei diesem Lastvielfachen, aus der Überziehgeschwindigkeit `Vst` im
  Horizontalflug.
* 60° Querneigung ergeben 2 G; eine Überziehgeschwindigkeit von 50 kt wird bei 4 G zu 100 kt.

* Berechnung von `[nLF;Vstn]` (Lastvielfaches; Überziehgeschwindigkeit) bei 45° Querneigung, für eine Überziehgeschwindigkeit von 57 kt. Die Tabelle des Handbuchs gibt 68 kt an [1, Kapitel 11]:
```rpl
φb=45_° Vst=57_knot
@ Expecting [ nLF=1.41421 35623 7 Vstn=67.78480 55552 knot ]
'ROOT(ⒺLoad Factor & Accelerated Stall;[nLF;Vstn];[1;100_knot])'
```

* Berechnung von `[φb;Vstn]` (Querneigung; Überziehgeschwindigkeit) für ein Lastvielfaches von 3, bei einer Überziehgeschwindigkeit von 45 kt. Das Handbuch sagt, dass eine Querneigung von 72° 3 G ergibt und die Geschwindigkeit über 75 kt bleiben muss; 72° ergeben 3,24 G [1, Kapitel 5]:
```rpl
nLF=3 Vst=45_knot
@ Expecting [ φb=70.52877 93655 ° Vstn=77.94228 63406 knot ]
'ROOT(ⒺLoad Factor & Accelerated Stall;[φb;Vstn];[45_°;100_knot])'
```

#### Maneuvering Speed & Weight

Unterhalb der Manövergeschwindigkeit überzieht der Flügel, bevor das Lastvielfache seine Grenze
erreicht. Alle bei einem gegebenen Auftriebsbeiwert geflogenen Geschwindigkeiten (Überziehen, Manöver,
bestes Gleiten, Anflug) ändern sich mit der Quadratwurzel der Masse.

* Hauptergebnisse: die Manövergeschwindigkeit `VA` für eine Überziehgeschwindigkeit `Vst` und ein
  Grenzlastvielfaches `nlim`; und die Geschwindigkeit `Vadj` bei der Masse `Wt`, aus der für die
  Masse `Wt0` angegebenen Geschwindigkeit `Vref`.
* Ein leichteres Flugzeug hat eine geringere Manövergeschwindigkeit.

* Berechnung von `nlim` (Grenzlastvielfaches), wenn die Manövergeschwindigkeit das 1,7-Fache der Überziehgeschwindigkeit ist. Das Handbuch sagt 3 G [1, Kapitel 5]:
```rpl
Vst=60_knot VA=102_knot
@ Expecting nlim=2.89
'ROOT(ⒺManeuvering Speed & Weight;nlim;3)'
```

* Berechnung von `Vadj` (angepasste Geschwindigkeit) bei 2 800 lb, für eine Anfluggeschwindigkeit von 70 kt bei 2 950 lb. Die Tabelle des Handbuchs gibt 68 kt an [1, Kapitel 11]:
```rpl
Vref=70_knot Wt=2800_lb Wt0=2950_lb
@ Expecting Vadj=68.19712 20626 knot
'ROOT(ⒺManeuvering Speed & Weight;Vadj;70_knot)'
```

#### Pull Up

Am tiefsten Punkt eines Abfangbogens oder eines Loopings muss der Auftrieb das Gewicht tragen und
die Bahn krümmen.

* Hauptergebnis: das Lastvielfache `nPU` für die wahre Eigengeschwindigkeit `TAS` und den Radius
  `Rpu`.
* Am höchsten Punkt eines Loopings hilft das Gewicht, die Bahn zu krümmen: Das Lastvielfache ist
  `nPU-2`.

* Berechnung von `nPU` (Lastvielfaches) bei 120 kt auf einem Radius von 1 000 ft:
```rpl
TAS=120_knot Rpu=1000_ft
@ Expecting nPU=2.27498 13056 9
'ROOT(ⒺPull Up;nPU;2)'
```

#### Limit Load Factor

Das Grenzlastvielfache der Normalkategorie nach 14 CFR Part 23 vor dessen Neufassung von 2017: die
Zulassung älterer Leichtflugzeuge.

* Hauptergebnis: das Grenzlastvielfache `nlim` für die Höchstmasse `Wt`: 3,8 oder weniger oberhalb
  von 4 118 lb. Die Nutzkategorie verlangt 4,4, die Kunstflugkategorie 6.

* Berechnung von `nlim` für eine Höchstmasse von 6 000 lb [4]:
```rpl
Wt=6000_lb
@ Expecting nlim=3.6
'ROOT(ⒺLimit Load Factor;nlim;3)'
```

#### Turns

Radius und Drehrate einer Horizontalkurve und die Pivothöhe.

Einträge: [Level Turn](#level turn) und [Pivotal Altitude](#pivotal altitude).

#### Level Turn

Eine koordinierte Kurve in konstanter Höhe: Der waagerechte Anteil des Auftriebs dreht das
Flugzeug.

![Level turn](img/LevelTurn.bmp)

* Hauptergebnisse: das Lastvielfache `nLF`, der Radius `TRad`, die Drehrate `TRate` und die Zeit
  `Ttrn` eines Vollkreises für eine wahre Eigengeschwindigkeit `TAS` und eine Querneigung `φb`.
  `TRate=3_°/s` angeben, um die Querneigung einer Standardkurve zu erhalten.
* Der Radius wächst mit dem Quadrat der Geschwindigkeit; die Drehrate sinkt mit ihr.
* Die Faustregeln teilen das Quadrat der Geschwindigkeit in Knoten durch 11,26 mal den Tangens der
  Querneigung [1, Kapitel 5] oder durch 11,23 [3], für einen Radius in Fuß: Die exakte Konstante ist
  11,294, und die Radien des Handbuchs sind 0,3 % zu groß.

* Berechnung von `[nLF;TRad;TRate;Ttrn]` (Lastvielfaches; Radius; Drehrate; Zeit für 360°) bei 120 kt und 30° Querneigung. Das Handbuch gibt 2 215 ft, 5,25 °/s und 68,6 s an [1, Kapitel 5]:
```rpl
TAS=120_knot φb=30_°
@ Expecting [ nLF=1.15470 05383 8 TRad=2 208.33240 015 ft TRate=5.25488 18154 °/s Ttrn=68.50772 53203 s ]
'ROOT(ⒺLevel Turn;[nLF;TRad;TRate;Ttrn];[1;1_ft;1_°/s;1_s])'
```

* Berechnung von `[φb;nLF;TRad;Ttrn]` (Querneigung; Lastvielfaches; Radius; Zeit) für eine Standardkurve bei 100 kt. Die Quelle gibt 15,4° an [3]:
```rpl
TAS=100_knot TRate=3_°/s
@ Expecting [ φb=15.35884 67547 ° nLF=1.03703 68440 1 TRad=3 223.47938 108 ft Ttrn=120 s ]
'ROOT(ⒺLevel Turn;[φb;nLF;TRad;Ttrn];[10_°;1;1_ft;1_s])'
```

#### Pivotal Altitude

Die Höhe über Grund, in der ein Punkt am Boden unabhängig von der Querneigung hinter der
Flügelspitze stillzustehen scheint: Dort werden Achten um Pylonen geflogen.

* Hauptergebnis: die Pivothöhe `Hpv` für die Geschwindigkeit über Grund `GS`.

* Berechnung von `Hpv` (Pivothöhe) bei einer Geschwindigkeit über Grund von 100 kt. Die Quelle gibt 890 ft an [3]:
```rpl
GS=100_knot
@ Expecting Hpv=885.40368 4504 ft
'ROOT(ⒺPivotal Altitude;Hpv;1_ft)'
```

#### Glide

Die Strecke eines Gleitflugs und die Geschwindigkeit der geringsten Sinkrate.

Einträge: [Glide Distance](#glide distance) und [Minimum Sink](#minimum sink).

#### Glide Distance

Ohne Triebwerk gleitet das Flugzeug entlang einer Bahn, deren Neigung der Kehrwert seiner
Gleitzahl ist: Das Gleitverhältnis ist die Gleitzahl.

![Glide](img/GlideDistance.bmp)

* Hauptergebnisse: der Flugbahnwinkel `FPA`, negativ, die Strecke über Grund `Dgl`, die
  Vertikalgeschwindigkeit `VS` und die Zeit `Tgl` für eine abzubauende Höhe `ΔH`, eine Gleitzahl `LD`,
  eine wahre Eigengeschwindigkeit `TAS` und eine Geschwindigkeit über Grund `GS`.
* Der weiteste Gleitflug liegt bei `LDmax`, geflogen mit der Geschwindigkeit des geringsten
  Widerstands `Vmd` aus Characteristic Speeds. Gegenwind verkürzt ihn.
* Die Zeit ist die Strecke durch die Geschwindigkeit über Grund; die Zeit entlang der Bahn, `ΔH`
  durch `VS`, ist bei einer Gleitzahl von 15 um 0,2 % länger.

* Berechnung von `[FPA;Dgl;VS;Tgl]` (Flugbahnwinkel; Strecke; Vertikalgeschwindigkeit; Zeit) für Air-Transat-Flug 236, den Airbus A330, dem am 24. August 2001 über dem Atlantik der Kraftstoff ausging und den Kapitän Robert Piché im Gleitflug nach Lajes auf den Azoren brachte. Die Quelle modelliert ihn als Gleitflug aus 30 000 ft mit 195 kt bei einer Gleitzahl von 15 und findet etwa 74 nmi und 22,8 min [2]:
```rpl
LD=15 ΔH=30000_ft TAS=195_knot GS=195_knot
@ Expecting [ FPA=-3.81407 48342 9 ° Dgl=74.06047 5162 nmi VS=-1 313.57586 727 ft/min Tgl=22.78783 85114 min ]
'ROOT(ⒺGlide Distance;[FPA;Dgl;VS;Tgl];[-3_°;1_nmi;1_ft/min;1_min])'
```

* Berechnung von `[FPA;Dgl;VS;Tgl]` für ein Segelflugzeug mit einer Gleitzahl von 30, das bei 50 kt gegen einen Gegenwind von 10 kt 3 400 ft verliert:
```rpl
LD=30 ΔH=3400_ft TAS=50_knot GS=40_knot
@ Expecting [ FPA=-1.90915 2433 ° Dgl=13.42963 28294 nmi VS=-168.68729 6563 ft/min Tgl=20.14444 92441 min ]
'ROOT(ⒺGlide Distance;[FPA;Dgl;VS;Tgl];[-3_°;1_nmi;1_ft/min;1_min])'
```

#### Minimum Sink

Die Geschwindigkeit, bei der ein Segelflugzeug oder ein Flugzeug ohne Triebwerk am langsamsten
an Höhe verliert: Es bleibt am längsten in der Luft, fliegt aber nicht am weitesten.

* Hauptergebnisse: der Auftriebsbeiwert `CLms`, die Gleitzahl `LDms`, die Geschwindigkeit `Vms`
  und die Sinkrate `VSms` beim geringsten Sinken, aus der Widerstandspolare `CD0` und `Kind`, der
  Masse `Wt` und der Flügelfläche `Sw`.
* Die Geschwindigkeit des geringsten Sinkens ist die Geschwindigkeit der geringsten Leistung aus
  Characteristic Speeds.

* Berechnung von `[ρa;CLms;LDms;Vms;VSms]` (Dichte; Auftriebsbeiwert; Gleitzahl; Geschwindigkeit; Sinkrate) für das Flugzeug von 2 550 lb aus Characteristic Speeds, Triebwerk aus, auf Meereshöhe:
```rpl
Wt=2550_lb Sw=174_ft^2 CD0=0.0319 Kind=0.0610515 DRat=1
@ Expecting [ ρa=1.225 kg/m↑3 CLms=1.25201 00052 9 LDms=9.81199 06370 5 Vms=58.80012 96453 knot VSms=-603.74295 4129 ft/min ]
'ROOT(ⒺMinimum Sink;[ρa;CLms;LDms;Vms;VSms];[1_kg/m^3;1;10;60_knot;-500_ft/min])'
```

#### Climb & Power

Die Leistung, die das Flugzeug benötigt, Steigrate und Steigwinkel, die es von seinem Triebwerk
erhält, und die Steigzeit.

Einträge: [Power Required](#power required), [Rate & Angle of Climb](#rate & angle of climb) und [Time to Climb & Ceilings](#time to climb & ceilings).

#### Power Required

Die zum Fliegen nötige Leistung ist der Widerstand mal der Geschwindigkeit; das Triebwerk muss
mehr liefern, da der Propeller nicht seine ganze Leistung in Schub umsetzt.

* Hauptergebnisse: der Leistungsbedarf `Preq` für den Widerstand `Drag` bei der wahren
  Eigengeschwindigkeit `TAS` und die Wellenleistung `Psh` bei einem Propellerwirkungsgrad `ηp`.
* Von 100 auf 200 kt wächst der schädliche Widerstand auf das Vierfache und seine Leistung auf das
  Achtfache; der induzierte Widerstand und seine Leistung sinken auf ein Viertel bzw. die Hälfte
  [1, Kapitel 11].

* Berechnung von `[Preq;Psh]` (Leistungsbedarf; Wellenleistung) für eine Cessna 172 mit 183,7 lbf Widerstand bei 120 kt und einem Propellerwirkungsgrad von 0,85. Die Quelle gibt 79,6 hp an [2]:
```rpl
Drag=183.672_lbf TAS=120_knot ηp=0.85
@ Expecting [ Preq=67.63710 80888 hp Psh=79.57306 83397 hp ]
'ROOT(ⒺPower Required;[Preq;Psh];[1_hp;1_hp])'
```

#### Rate & Angle of Climb

Die Überschussleistung ergibt die Steigrate, der Überschussschub den Steigwinkel.

![Climb speeds](img/ClimbSpeeds.bmp)

* Hauptergebnisse: die Vertikalgeschwindigkeit `VS` aus der verfügbaren Leistung `Pav` des
  Triebwerks, dem Propellerwirkungsgrad `ηp` und dem Leistungsbedarf `Preq`; und der Flugbahnwinkel
  `FPA` aus dem Schub `Thr` und dem Widerstand `Drag`.
* Die beste Steigrate, bei der Geschwindigkeit Vy, gewinnt in gegebener Zeit die meiste Höhe; der
  beste Steigwinkel, bei der Geschwindigkeit Vx, auf gegebener Strecke. Bei einem Propellerflugzeug
  liegt Vy etwa bei der Geschwindigkeit der geringsten Leistung.
* Ein Steigflug mit 10° erfordert einen Schub gleich dem Widerstand plus 17 % des Gewichts
  [1, Kapitel 5].

* Berechnung von `VS` (Vertikalgeschwindigkeit) für ein Flugzeug von 2 550 lb mit 180 hp bei 0,8 Propellerwirkungsgrad, das bei seiner Geschwindigkeit der geringsten Leistung 46,9 hp benötigt. Die Quelle gibt 1 257 ft/min an [2]:
```rpl
Pav=180_hp ηp=0.8 Preq=46.8836_hp Wt=2550_lb
@ Expecting VS=1 256.80047 059 ft/min
'ROOT(ⒺRate & Angle of Climb;VS;1000_ft/min)'
```

* Berechnung von `FPA` (Flugbahnwinkel) für ein Flugzeug von 2 000 lb mit 400 lbf Schub und 200 lbf Widerstand:
```rpl
Wt=2000_lb Thr=400_lbf Drag=200_lbf
@ Expecting FPA=5.73917 04772 7 °
'ROOT(ⒺRate & Angle of Climb;FPA;5_°)'
```

#### Time to Climb & Ceilings

Sinkt die Steigrate linear mit der Höhe, von `ROC0` auf Meereshöhe auf null an der absoluten
Gipfelhöhe `Habs`, hat die Steigzeit eine geschlossene Form.

* Hauptergebnisse: die Dienstgipfelhöhe `Hsc`, wo die Steigrate 100 ft/min beträgt, und die Zeit
  `Tclb` für den Steigflug von `Hini` auf `Hfin`.
* Zwei im Flughandbuch in zwei Höhen abgelesene Steigraten ergeben `ROC0` und `Habs`.

* Berechnung von `[Hsc;Tclb]` (Dienstgipfelhöhe; Steigzeit) von 1 000 auf 9 000 ft, für eine Steigrate von 973,5 ft/min auf Meereshöhe und eine absolute Gipfelhöhe von 20 072 ft. Die Quelle gibt 11,2 min an [2]:
```rpl
ROC0=973.5_ft/min Habs=20072.2_ft Hini=1000_ft Hfin=9000_ft
@ Expecting [ Hsc=18 010.34072 93 ft Tclb=11.21227 34995 min ]
'ROOT(ⒺTime to Climb & Ceilings;[Hsc;Tclb];[1_ft;1_min])'
```

* Berechnung von `Hsc` (Dienstgipfelhöhe) für eine Steigrate von 1 235 ft/min auf Meereshöhe und eine absolute Gipfelhöhe von 14 790 ft. Die Quelle gibt 13 593 ft an [2]:
```rpl
ROC0=1235_ft/min Habs=14790.4_ft
@ Expecting Hsc=13 592.79676 11 ft
'ROOT(ⒺTime to Climb & Ceilings;Hsc;1_ft)'
```

#### Range & Endurance

Der Kraftstoffdurchfluss von Kolben- und Strahltriebwerken, die Breguet-Gleichungen für
Reichweite und Flugdauer und die Reichweite eines Elektroflugzeugs.

Einträge: [Fuel Flow](#fuel flow), [Breguet Range Propeller](#breguet range propeller), [Breguet Endurance Propeller](#breguet endurance propeller), [Breguet Jet](#breguet jet), [Jet Range at Constant Altitude](#jet range at constant altitude) und [Battery Range & Endurance](#battery range & endurance).

#### Fuel Flow

Der Kraftstoffdurchfluss aus dem spezifischen Verbrauch des Triebwerks und die Flugdauer mit dem
Kraftstoff an Bord.

* Hauptergebnisse: der Kraftstoffdurchfluss `FFm` als Masse eines Kolbenmotors aus seinem
  spezifischen Verbrauch `BSFC` und seiner Wellenleistung `Psh` oder eines Strahltriebwerks aus seinem
  spezifischen Verbrauch `TSFC` und seinem Schub `Thr`; und die Flugdauer `Endur` mit dem Kraftstoff
  `Wfuel`.
* `TSFC` wird in `1/h` eingegeben: Die 0,5 lb/(lbf·h) der Handbücher sind `0.5_h^-1`.
* Der Eintrag Endurance & Range von Flight Management arbeitet mit einem Kraftstoffvolumen; `ρfuel`
  rechnet um.

* Berechnung von `[FFm;Endur]` (Kraftstoffdurchfluss; Flugdauer) für eine Cessna 172 mit 79,6 hp bei 0,45 lb/(hp·h) und 48 lb Kraftstoff. Die Quelle gibt 35,8 lb/h und 1,34 h an [2]:
```rpl
BSFC=0.45_lb/(hp*h) Psh=79.573_hp Wfuel=48_lb
@ Expecting [ FFm=35.80785 lb/h Endur=1.34048 81890 4 h ]
'ROOT(ⒺFuel Flow;[FFm;Endur];[1_lb/h;1_h])'
```

* Berechnung von `FFm` für ein Strahltriebwerk mit 1 374 lbf Schub bei 0,5 lb/(lbf·h). Die Quelle gibt 687 lb/h an [2]:
```rpl
TSFC=0.5_h^-1 Thr=1373.97_lbf
@ Expecting FFm=686.985 lb/h
'ROOT(ⒺFuel Flow;FFm;1_lb/h)'
```

#### Breguet Range Propeller

Die Reichweite eines Propellerflugzeugs, das mit seiner besten Gleitzahl fliegt, während es
seinen Kraftstoff verbraucht.

* Hauptergebnis: die Reichweite `Rng` aus dem Propellerwirkungsgrad `ηp`, der Gleitzahl `LD`, dem
  spezifischen Verbrauch `BSFC` sowie der Anfangs- und Endmasse `Wini` und `Wfin`.
* Eine Quelle findet 170 nmi für eine Cessna 172, wo die Formel 162 ergibt, und 160,9 nmi über den
  stündlichen Verbrauch [2].

* Berechnung von `Rng` (Reichweite) für ein Flugzeug der Klasse der Cessna 182, von 2 890 auf 2 620 lb, mit einer Gleitzahl von 13,6, einem Propellerwirkungsgrad von 0,8 und 0,45 lb/(hp·h). Die Quelle gibt 889 Landmeilen bzw. 772,5 nmi an [2]:
```rpl
ηp=0.8 LD=13.6 Wini=2890_lb Wfin=2620_lb BSFC=0.45_lb/(hp*h)
@ Expecting Rng=772.76186 4125 nmi
'ROOT(ⒺBreguet Range Propeller;Rng;1_nmi)'
```

#### Breguet Endurance Propeller

Die Flugdauer eines Propellerflugzeugs, das mit konstantem Auftriebsbeiwert fliegt: Die
Geschwindigkeit sinkt mit der Quadratwurzel der Masse, während der Kraftstoff verbrennt.

* Hauptergebnisse: die Endgeschwindigkeit `Vfin` und die Flugdauer `Endur` aus der
  Anfangsgeschwindigkeit `Vini`, der Gleitzahl `LD` bei diesem Auftriebsbeiwert, dem
  Propellerwirkungsgrad `ηp`, dem spezifischen Verbrauch `BSFC` und den Massen `Wini` und `Wfin`.
* Für die längste Flugdauer mit der Geschwindigkeit der geringsten Leistung `Vmp` beginnen, mit der
  Gleitzahl `LDms` aus Minimum Sink.

* Berechnung von `[Vfin;Endur]` (Endgeschwindigkeit; Flugdauer) für dasselbe Flugzeug, ab 117,3 ft/s bei einer Gleitzahl von 11,79. Die Quelle gibt 9,9 h an [2]:
```rpl
Vini=117.309_ft/s ηp=0.8 LD=11.7865 Wini=2890_lb Wfin=2620_lb BSFC=0.45_lb/(hp*h)
@ Expecting [ Vfin=66.17737 52512 knot Endur=9.87589 53051 2 h ]
'ROOT(ⒺBreguet Endurance Propeller;[Vfin;Endur];[1_knot;1_h])'
```

#### Breguet Jet

Die Flugdauer eines Strahlflugzeugs und seine Reichweite im Reisesteigflug: Bei konstanter
Geschwindigkeit und konstantem Auftriebsbeiwert steigt das Strahlflugzeug, während es leichter wird.

* Hauptergebnisse: die Flugdauer `Endur` aus der Gleitzahl `LD`, dem spezifischen Verbrauch `TSFC`
  und den Massen `Wini` und `Wfin`; und die Reichweite `Rng` bei der wahren Eigengeschwindigkeit
  `TAS`.

* Berechnung von `Endur` (Flugdauer) für ein Geschäftsreiseflugzeug von 18 815 auf 13 215 lb, mit einer Gleitzahl von 16,85 und 0,6 lb/(lbf·h). Die Quelle gibt 9,9 h an [2]:
```rpl
LD=16.85 Wini=18815_lb Wfin=13215_lb TSFC=0.6_h^-1
@ Expecting Endur=9.92189 43507 h
'ROOT(ⒺBreguet Jet;Endur;1_h)'
```

* Berechnung von `[Endur;Rng]` (Flugdauer; Reichweite) im Reisesteigflug für das Strahlflugzeug aus Jet Range at Constant Altitude, bei 269,8 kt, von 5 000 auf 4 000 lb. In konstanter Höhe fliegt es 596,5 nmi:
```rpl
LD=10.4713 Wini=5000_lb Wfin=4000_lb TSFC=1_h^-1 TAS=269.808_knot
@ Expecting [ Endur=2.33660 30688 8 h Rng=630.43420 0807 nmi ]
'ROOT(ⒺBreguet Jet;[Endur;Rng];[1_h;1_nmi])'
```

#### Jet Range at Constant Altitude

Die Reichweite eines Strahlflugzeugs, das Höhe und Auftriebsbeiwert beibehält: Es muss langsamer
werden, während es leichter wird.

* Hauptergebnisse: die Endgeschwindigkeit `Vfin` und die Reichweite `Rng` aus der
  Anfangsgeschwindigkeit `Vini`, der Gleitzahl `LD`, dem spezifischen Verbrauch `TSFC` und den Massen
  `Wini` und `Wfin`.
* Für die beste Reichweite mit der Geschwindigkeit `Vbrj` aus Characteristic Speeds beginnen.
* Eine Quelle findet, dass Abwurftanks die Reichweite um 10,4 % erhöhen, wo ihre eigenen Zahlen
  9,8 % ergeben [2].

* Berechnung von `[Vfin;Rng]` (Endgeschwindigkeit; Reichweite) für ein Strahlflugzeug von 5 000 lb, das ab 269,8 kt 1 000 lb Kraftstoff verbrennt, mit einer Gleitzahl von 10,47 und 1 lb/(lbf·h). Die Quelle gibt 596 nmi an [2]:
```rpl
Vini=269.808_knot LD=10.4713 Wini=5000_lb Wfin=4000_lb TSFC=1_h^-1
@ Expecting [ Vfin=241.32361 1549 knot Rng=596.53715 3568 nmi ]
'ROOT(ⒺJet Range at Constant Altitude;[Vfin;Rng];[1_knot;1_nmi])'
```

#### Battery Range & Endurance

Ein Elektroflugzeug wird beim Fliegen nicht leichter: Reichweite und Flugdauer folgen aus der
Energie seiner Batterie.

* Hauptergebnisse: die Flugdauer `Endur` aus der nutzbaren Energie `Ebat`, dem Wirkungsgrad `ηe`
  von der Batterie bis zum Schub und dem Leistungsbedarf `Preq`; und die Reichweite `Rng` aus der
  Gleitzahl `LD` und der Masse `Wt`.
* Der Wirkungsgrad `ηe` ist das Produkt der Wirkungsgrade von Batterie, Motor und Propeller, etwa
  0,95, 0,95 und 0,8.
* Die Energie in `kW*h` eingeben.

* Berechnung von `[Endur;Rng]` (Flugdauer; Reichweite) für ein Elektroflugzeug von 1 300 kg mit 60 kWh, einem Wirkungsgrad von 0,75 und einer Gleitzahl von 15, das bei 68 kt 40 hp benötigt:
```rpl
Ebat=60_(kW*h) ηe=0.75 Preq=40_hp LD=15 Wt=1300_kg
@ Expecting [ Endur=1.50864 98507 9 h Rng=102.92035 2116 nmi ]
'ROOT(ⒺBattery Range & Endurance;[Endur;Rng];[1_h;1_nmi])'
```

#### Takeoff & Landing

Die Rollstrecke bei Start und Landung und wie Wind, Masse und Geschwindigkeit die Strecken des
Flughandbuchs verändern.

Einträge: [Takeoff Ground Roll](#takeoff ground roll), [Landing Ground Roll](#landing ground roll), [Wind on Runway Distances](#wind on runway distances) und [Weight & Speed Corrections](#weight & speed corrections).

#### Takeoff Ground Roll

Eine Schätzung der Rollstrecke bis zum Abheben, mit bei 70 % der Abhebegeschwindigkeit gemittelten
Kräften.

![Takeoff roll](img/TakeoffRoll.bmp)

* Hauptergebnisse: die Überziehgeschwindigkeit `Vst`, die Abhebegeschwindigkeit `VLO`, der mittlere
  Widerstand `Rav` und die Rollstrecke `sLO` für die Masse `Wt`, die Flügelfläche `Sw`, das `CLmax` in
  Startkonfiguration, den Schub `Thr`, die Beiwerte `CL` und `CD` während des Rollens und die
  Rollreibung `μr`.
* `fLO` beträgt üblicherweise 1,2, `fav` 0,7.

* Berechnung von `[ρa;Vst;VLO;qLO;Rav;sLO]` (Dichte; Überziehgeschwindigkeit; Abhebegeschwindigkeit; Staudruck; Widerstand; Rollstrecke) für ein Flugzeug von 6 600 lb mit 1 200 lbf Schub, einem Flügel von 160 ft², einem `CLmax` von 1,6, beim Rollen mit einem `CL` von 0,4 und einem `CD` von 0,0388 auf trockener Piste. Die Quelle findet 3 247 ft, mit der Überziehgeschwindigkeit für 6 000 lb statt 6 600 [2]:
```rpl
Wt=6600_lb Thr=1200_lbf Sw=160_ft^2 CLmax=1.6 CD=0.0388 CL=0.4 μr=0.02 DRat=1 fLO=1.2 fav=0.7
@ Expecting [ ρa=1.225 kg/m↑3 Vst=87.26472 05797 knot VLO=104.71766 4696 knot qLO=871.00176 1176 Pa Rav=221.64648 lbf sLO=3 274.90985 284 ft ]
'ROOT(ⒺTakeoff Ground Roll;[ρa;Vst;VLO;qLO;Rav;sLO];[1_kg/m^3;1_knot;1_knot;1_Pa;1_lbf;1_ft])'
```

#### Landing Ground Roll

Eine Schätzung der Rollstrecke vom Aufsetzen bis zum Stillstand, mit Bremsen und bei 70 % der
Aufsetzgeschwindigkeit gemittelten Kräften.

* Hauptergebnisse: die Überziehgeschwindigkeit `Vst`, die Aufsetzgeschwindigkeit `VTD`, der mittlere
  Widerstand `Rav` und die Rollstrecke `sLD` für die Masse `Wt`, die Flügelfläche `Sw`, das `CLmax` in
  Landekonfiguration, die Beiwerte `CL` und `CD` während des Rollens und die Bremsreibung `μr`.
* `fTD` beträgt üblicherweise 1,3, `fav` 0,7. Spoiler bringen `CL` nahe null und legen das Gewicht
  auf die Räder.

* Berechnung von `[ρa;Vst;VTD;qTD;Rav;sLD]` (Dichte; Überziehgeschwindigkeit; Aufsetzgeschwindigkeit; Staudruck; Widerstand; Rollstrecke) für ein Flugzeug von 5 200 lb mit einem Flügel von 160 ft², einem `CLmax` von 2,1, ausgefahrenen Spoilern und einer Bremsreibung von 0,4. Die Quelle gibt 814,6 ft an [2]:
```rpl
Wt=5200_lb Sw=160_ft^2 CLmax=2.1 CD=0.05 CL=0 μr=0.4 DRat=1 fTD=1.3 fav=0.7
@ Expecting [ ρa=1.225 kg/m↑3 Vst=67.61121 65536 knot VTD=87.89458 15196 knot qTD=613.62541 9049 Pa Rav=2 182.52666 667 lbf sLD=814.85309 5344 ft ]
'ROOT(ⒺLanding Ground Roll;[ρa;Vst;VTD;qTD;Rav;sLD];[1_kg/m^3;1_knot;1_knot;1_Pa;1_lbf;1_ft])'
```

#### Wind on Runway Distances

Gegenwind verkürzt die Start- und Landestrecken, Rückenwind verlängert sie stärker.

* Hauptergebnis: die Strecke `sWnd` für den Gegenwind `HW` aus Headwind & Crosswind, negativ bei
  Rückenwind, aus der Strecke `s0` ohne Wind und der Abhebe- bzw. Aufsetzgeschwindigkeit `Vref`.
* Ein Gegenwind von 10 % der Geschwindigkeit verkürzt die Strecke um 19 %, ein Rückenwind von 10 %
  verlängert sie um 21 % [1, Kapitel 11].

* Berechnung von `sWnd` (Strecke mit Wind) für eine Strecke von 1 000 ft ohne Wind und einen Rückenwind von 10 kt, bei einer Aufsetzgeschwindigkeit von 100 kt. Das Handbuch sagt, dass 10 kt Rückenwind etwa 21 % hinzufügen [1, Kapitel 11], was bei 100 kt zutrifft:
```rpl
s0=1000_ft HW=-10_knot Vref=100_knot
@ Expecting sWnd=1 210 ft
'ROOT(ⒺWind on Runway Distances;sWnd;1_ft)'
```

#### Weight & Speed Corrections

Die Startstrecke wächst mit dem Quadrat der Masse, die Landestrecke proportional zu ihr, und beide
mit dem Quadrat der Geschwindigkeit.

* Hauptergebnisse: der Massenfaktor `fW`, der Geschwindigkeitsfaktor `fV` und die Strecke `sCor`
  aus der Strecke `s0` des Flughandbuchs bei der Masse `Wt0` und der Geschwindigkeit `Vref`, für die
  Masse `Wt` und die Geschwindigkeit `Vact`.
* `xW=2` für einen Start angeben, `xW=1` für eine Landung.
* 10 % mehr Masse beim Start bedeuten 21 % mehr Strecke [1, Kapitel 11].

* Berechnung von `[fW;fV;sCor]` (Massenfaktor; Geschwindigkeitsfaktor; Strecke) für eine Landung von 1 600 ft bei 70 kt, geflogen mit 80 kt. Das Handbuch rechnet mit 20 % mehr, 1 920 ft [1, Kapitel 11]:
```rpl
s0=1600_ft Wt=2400_lb Wt0=2400_lb xW=1 Vact=80_knot Vref=70_knot
@ Expecting [ fW=1 fV=1.30612 24489 8 sCor=2 089.79591 837 ft ]
'ROOT(ⒺWeight & Speed Corrections;[fW;fV;sCor];[1;1;1_ft])'
```
