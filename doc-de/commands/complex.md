# Operationen mit komplexen Zahlen

## Re
Realteil einer komplexen Zahl

```rpl
3+4ⅈ Re
@ Expecting 3
```

## Im
Imaginärteil einer komplexen Zahl

```rpl
3+4ⅈ Im
@ Expecting 4
```

## Arg
Argument einer komplexen Zahl

```rpl
3+4ⅈ Arg
@ Expecting 53.13010 23542 °
```

## Conj
Konjugiert komplexe Zahl

```rpl
3+4ⅈ Conj
@ Expecting 3-4ⅈ
```

## RectangularToReal
Real- und Imaginärteil aus einer komplexen Zahl in kartesischer Form entnehmen.

```rpl
3+4ⅈ ℂ→ℝ 2 →List
@ Expecting { re:3 im:4 }
```

Der Befehl kann in algebraischen Ausdrücken verwendet werden und liefert dort automatisch eine Liste mit zwei Ergebnissen:

```rpl
'ℂ→ℝ(3+4ⅈ)'
@ Expecting { re:3 im:4 }
```

## RealToRectangular
Eine komplexe Zahl in kartesischer Form aus Real- und Imaginärteil bilden

```rpl
3 4 ℝ→ℂ
@ Expecting 3+4ⅈ
```

Der Befehl kann in algebraischen Ausdrücken verwendet werden:

```rpl
'ℝ→ℂ(3;4)'
@ Expecting 3+4ⅈ
```

## PolarToReal
Betrag und Argument aus einer komplexen Zahl in Polarform entnehmen.

```rpl
5∡90° Polarℂ→ℝ 2 →List
@ Expecting { mod:5 arg:90 ° }
```

Der Befehl kann in algebraischen Ausdrücken verwendet werden und liefert dort automatisch eine Liste mit zwei Ergebnissen:

```rpl
'Polarℂ→ℝ(5∡90°)'
@ Expecting { mod:5 arg:90 ° }
```

## RealToPolar
Eine komplexe Zahl in Polarform aus Betrag und Argument bilden

```rpl
5 90 ℝ→Polarℂ
@ Expecting 5∡90°
```

Der Befehl kann in algebraischen Ausdrücken verwendet werden:

```rpl
'ℝ→Polarℂ(5;90)'
@ Expecting 5∡90°
```

## ToRectangular
Eine komplexe Zahl oder einen Vektor in kartesische (rechtwinklige) Form umwandeln.

```rpl
5∡90° →Rectangular
@ Expecting 5ⅈ
```

Der Befehl kann in algebraischen Ausdrücken verwendet werden:

```rpl
'→Rectangular(5∡90°)'
@ Expecting 5ⅈ
```

## ToPolar
Eine komplexe Zahl oder einen 2D- bzw. 3D-Vektor in Polarform umwandeln.

```rpl
3+4ⅈ →Polar
@ Expecting 5.∡53.13010 23542°
```

Der Befehl kann in algebraischen Ausdrücken verwendet werden:

```rpl
'→Polar(3+4ⅈ)'
@ Expecting 5.∡53.13010 23542°
```

## ToCylindrical
Einen 3D-Vektor in Zylinderkoordinaten umwandeln

## ToSpherical
Einen 3D-Vektor in Kugelkoordinaten umwandeln.

## To2DVector
\Einen 2D-Vektor aus zwei Komponenten bilden

```rpl
3 4 →V2
@ Expecting [ 3 4 ]
```

Der Befehl kann in algebraischen Ausdrücken verwendet werden:

```rpl
'→V2(3;4)'
@ Expecting [ 3 4 ]
```


## To3DVector
Einen 3D-Vektor aus drei Komponenten bilden

```rpl
3 4 5 →V3
@ Expecting [ 3 4 5 ]
```

Der Befehl kann in algebraischen Ausdrücken verwendet werden:

```rpl
'→V3(3;4;5)'
@ Expecting [ 3 4 5 ]
```


## FromVector
Einen Vektor in seine einzelnen Komponenten zerlegen

```rpl
[ 3 4 ] V→ Depth →List
@ Expecting { 3 4 }
```

Der Befehl liefert eine variable Anzahl von Elementen auf dem Stack

```rpl
[ 3 4 5 6 7 8 ] V→ Depth →List
@ Expecting { 3 4 5 6 7 8 }
```

Der Befehl erhält Darstellungsformen wie Zylinderkoordinaten:

```rpl
[ 2 3 4 ] →Cylindrical V→ Depth →List
@ Expecting { 3.60555 12754 6 56.30993 2474 ° 4 }
```
