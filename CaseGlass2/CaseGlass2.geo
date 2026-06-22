<<<< EYE LENS DOSE REDUCTION WITH PROTECTIVE EYEWEAR >>>>

<<<< CASE: Glass Plate (thickness = 2 mm) >>>>

Short description:
 The proposed project uses a simplified eye phantom to study the dose
    delivered to the crystalline lens under external irradiation. The eye
    is modelled using simple quadric surfaces, while the lens and retina
    are defined as separate scoring regions. A protective slab is placed
    in front of the eye to represent protective eyewear.

    The project compares the absorbed dose in the eye lens with and without
    protection, and studies the influence of shield thickness, material,
    and incident radiation energy. Although the model is geometrically
    simple, it represents a realistic radiation protection problem.

Comments:
    SURFACE (   1)   large sphere: simplified eye phantom
    SURFACE (   2)   small sphere: crystalline lens
    SURFACE (   3)   small sphere: retina
    SURFACE (   4)   front plane of protective slab
    SURFACE (   5)   back plane of protective slab
    SURFACE (   6)   lateral limits of protective slab in + y
    SURFACE (   7)   lateral limits of protective slab in - y
    SURFACE (   8)   lateral limits of protective slab in + z
    SURFACE (   9)   lateral limits of protective slab in - z

    BODY    (   1)   crystalline lens
    BODY    (   2)   retina
    BODY    (   3)   remaining eye phantom
    BODY    (   4)   protective eyewear slab

Authors:
    Riccardo Fasano
    Francesco Qualizza

Sketch:

   The beam travels along the positive x direction.
   The source is placed in front of the eye, at negative x.
   The anterior side of the eye faces the incoming beam.

   The eye front surface is located at x = 0 cm.
   The eye center is located at x = 1.25 cm.
   The eye radius is 1.25 cm.


Geometry summary:
                                                        +x
    source           anterior         posterior          ->
    *  -->           pole             pole
                       |                 |
                       v                 v
                    .--+-----------------+--.
                   /                         \
                  |     .---.        .---.    |
                  |    | C/L |      | RET |   |
                  |     '---'        '---'    |
                   \                         /
                    '-----------------------'
                       |        |        |
                     x=0    x=1.25   x=2.5

Suggested dimensions:

   Source position:
       x = -100 cm

   Protective slab:
       back face fixed at x = -0.30 cm
       front face variable:
           x = -0.40 cm  -> thickness = 0.10 cm = 1 mm
           x = -0.50 cm  -> thickness = 0.20 cm = 2 mm
           x = -0.80 cm  -> thickness = 0.50 cm = 5 mm
       lateral limits:
           y = +/- 2 cm
           z = +/- 2 cm

   Eye phantom:
       center at x = 1.25 cm
       radius = 1.25 cm
       material 3

   Crystalline lens:
       center at x = 0.40 cm
       radius = 0.40 cm
       material 1

   Posterior retinal scoring volume:
       center at x = 2.20 cm
       radius = 0.30 cm
       material 2

NOTE PENGEOM:
    - La forma ridotta della sfera ha INDICES = (1,1,1,0,-1)
      cioe' x^2+y^2+z^2-1 = 0 (sfera unitaria).
    - X-SCALE, Y-SCALE, Z-SCALE = raggio (in cm).
    - X-SHIFT = posizione del centro (in cm) lungo l'asse del fascio.
    - SIDE POINTER = -1 significa "lato interno" della superficie.
    - Listando un body senza side pointer dentro la definizione di un
      altro body, PENGEOM sottrae il primo dal secondo.

>>>> END OF HEADER >>>>
(Tutto il testo qui sopra e' ignorato da PENELOPE; la geometria
inizia alla prima riga di zeri.)

0000000000000000000000000000000000000000000000000000000000000000
SURFACE (   1)   Sfera occhio  -  centro x=1.25 cm, R=1.25 cm
INDICES=( 1, 1, 1, 0,-1)
X-SCALE=(+1.250000000000000E+00,   0)
Y-SCALE=(+1.250000000000000E+00,   0)
Z-SCALE=(+1.250000000000000E+00,   0)
X-SHIFT=(+1.250000000000000E+00,   0)
0000000000000000000000000000000000000000000000000000000000000000
SURFACE (   2)   Sfera cristallino  -  centro x=0.40 cm, R=0.40 cm
INDICES=( 1, 1, 1, 0,-1)
X-SCALE=(+4.000000000000000E-01,   0)
Y-SCALE=(+4.000000000000000E-01,   0)
Z-SCALE=(+4.000000000000000E-01,   0)
X-SHIFT=(+4.000000000000000E-01,   0)
0000000000000000000000000000000000000000000000000000000000000000
SURFACE (   3)   Sfera retina  -  centro x=2.20 cm, R=0.30 cm
INDICES=( 1, 1, 1, 0,-1)
X-SCALE=(+3.000000000000000E-01,   0)
Y-SCALE=(+3.000000000000000E-01,   0)
Z-SCALE=(+3.000000000000000E-01,   0)
X-SHIFT=(+2.200000000000000E+00,   0)
0000000000000000000000000000000000000000000000000000000000000000
SURFACE (   4)   front plane of protective slab (x = -0.50 cm) (thickness = 2 mm)
INDICES=( 0, 0, 0, 0, 0)
    AXX=(+0.000000000000000E+00,   0)              (DEFAULT=0.0)
    AXY=(+0.000000000000000E+00,   0)              (DEFAULT=0.0)
    AXZ=(+0.000000000000000E+00,   0)              (DEFAULT=0.0)
    AYY=(+0.000000000000000E+00,   0)              (DEFAULT=0.0)
    AYZ=(+0.000000000000000E+00,   0)              (DEFAULT=0.0)
    AZZ=(+0.000000000000000E+00,   0)              (DEFAULT=0.0)
     AX=(+1.000000000000000E+00,   0)              (DEFAULT=0.0)
     AY=(+0.000000000000000E+00,   0)              (DEFAULT=0.0)
     AZ=(+0.000000000000000E+00,   0)              (DEFAULT=0.0)
     A0=(+5.000000000000000E-01,   0)              (DEFAULT=0.0)
0000000000000000000000000000000000000000000000000000000000000000
SURFACE (   5)   back plane of protective slab (x = -0.30 cm) (thickness = 2 mm)
INDICES=( 0, 0, 0, 0, 0)
    AXX=(+0.000000000000000E+00,   0)              (DEFAULT=0.0)
    AXY=(+0.000000000000000E+00,   0)              (DEFAULT=0.0)
    AXZ=(+0.000000000000000E+00,   0)              (DEFAULT=0.0)
    AYY=(+0.000000000000000E+00,   0)              (DEFAULT=0.0)
    AYZ=(+0.000000000000000E+00,   0)              (DEFAULT=0.0)
    AZZ=(+0.000000000000000E+00,   0)              (DEFAULT=0.0)
     AX=(+1.000000000000000E+00,   0)              (DEFAULT=0.0)
     AY=(+0.000000000000000E+00,   0)              (DEFAULT=0.0)
     AZ=(+0.000000000000000E+00,   0)              (DEFAULT=0.0)
     A0=(+3.000000000000000E-01,   0)              (DEFAULT=0.0)
0000000000000000000000000000000000000000000000000000000000000000
SURFACE (   6)   lateral limits of protective slab in + y = +2.0 cm
INDICES=( 0, 0, 0, 0, 0)
    AXX=(+0.000000000000000E+00,   0)              (DEFAULT=0.0)
    AXY=(+0.000000000000000E+00,   0)              (DEFAULT=0.0)
    AXZ=(+0.000000000000000E+00,   0)              (DEFAULT=0.0)
    AYY=(+0.000000000000000E+00,   0)              (DEFAULT=0.0)
    AYZ=(+0.000000000000000E+00,   0)              (DEFAULT=0.0)
    AZZ=(+0.000000000000000E+00,   0)              (DEFAULT=0.0)
     AX=(+0.000000000000000E+00,   0)              (DEFAULT=0.0)
     AY=(+1.000000000000000E+00,   0)              (DEFAULT=0.0)
     AZ=(+0.000000000000000E+00,   0)              (DEFAULT=0.0)
     A0=(-2.000000000000000E+00,   0)              (DEFAULT=0.0)
0000000000000000000000000000000000000000000000000000000000000000
SURFACE (   7)   lateral limits of protective slab in - y = -2.0 cm
INDICES=( 0, 0, 0, 0, 0)
    AXX=(+0.000000000000000E+00,   0)              (DEFAULT=0.0)
    AXY=(+0.000000000000000E+00,   0)              (DEFAULT=0.0)
    AXZ=(+0.000000000000000E+00,   0)              (DEFAULT=0.0)
    AYY=(+0.000000000000000E+00,   0)              (DEFAULT=0.0)
    AYZ=(+0.000000000000000E+00,   0)              (DEFAULT=0.0)
    AZZ=(+0.000000000000000E+00,   0)              (DEFAULT=0.0)
     AX=(+0.000000000000000E+00,   0)              (DEFAULT=0.0)
     AY=(+1.000000000000000E+00,   0)              (DEFAULT=0.0)
     AZ=(+0.000000000000000E+00,   0)              (DEFAULT=0.0)
     A0=(+2.000000000000000E+00,   0)              (DEFAULT=0.0)
0000000000000000000000000000000000000000000000000000000000000000
SURFACE (   8)   lateral limits of protective slab in + z = +2.0 cm
INDICES=( 0, 0, 0, 0, 0)
    AXX=(+0.000000000000000E+00,   0)              (DEFAULT=0.0)
    AXY=(+0.000000000000000E+00,   0)              (DEFAULT=0.0)
    AXZ=(+0.000000000000000E+00,   0)              (DEFAULT=0.0)
    AYY=(+0.000000000000000E+00,   0)              (DEFAULT=0.0)
    AYZ=(+0.000000000000000E+00,   0)              (DEFAULT=0.0)
    AZZ=(+0.000000000000000E+00,   0)              (DEFAULT=0.0)
     AX=(+0.000000000000000E+00,   0)              (DEFAULT=0.0)
     AY=(+0.000000000000000E+00,   0)              (DEFAULT=0.0)
     AZ=(+1.000000000000000E+00,   0)              (DEFAULT=0.0)
     A0=(-2.000000000000000E+00,   0)              (DEFAULT=0.0)
0000000000000000000000000000000000000000000000000000000000000000
SURFACE (   9)   lateral limits of protective slab in - z = -2.0 cm
INDICES=( 0, 0, 0, 0, 0)
    AXX=(+0.000000000000000E+00,   0)              (DEFAULT=0.0)
    AXY=(+0.000000000000000E+00,   0)              (DEFAULT=0.0)
    AXZ=(+0.000000000000000E+00,   0)              (DEFAULT=0.0)
    AYY=(+0.000000000000000E+00,   0)              (DEFAULT=0.0)
    AYZ=(+0.000000000000000E+00,   0)              (DEFAULT=0.0)
    AZZ=(+0.000000000000000E+00,   0)              (DEFAULT=0.0)
     AX=(+0.000000000000000E+00,   0)              (DEFAULT=0.0)
     AY=(+0.000000000000000E+00,   0)              (DEFAULT=0.0)
     AZ=(+1.000000000000000E+00,   0)              (DEFAULT=0.0)
     A0=(+2.000000000000000E+00,   0)              (DEFAULT=0.0)
0000000000000000000000000000000000000000000000000000000000000000
BODY    (   1)   Cristallino (Eye Lens - 156)
MATERIAL(   1)
SURFACE (   2), SIDE POINTER=(-1)
0000000000000000000000000000000000000000000000000000000000000000
BODY    (   2)   Retina (Soft Tissue - 262)
MATERIAL(   2)
SURFACE (   3), SIDE POINTER=(-1)
0000000000000000000000000000000000000000000000000000000000000000
BODY    (   3)   Resto occhio (Water) = sfera occhio - cristallino - retina
MATERIAL(   3)
SURFACE (   1), SIDE POINTER=(-1)         
BODY    (   1)
BODY    (   2)
0000000000000000000000000000000000000000000000000000000000000000
BODY    (   4)   Lens
MATERIAL(   4)
SURFACE (   4), SIDE POINTER=(+1)  
SURFACE (   5), SIDE POINTER=(-1)
SURFACE (   6), SIDE POINTER=(-1) 
SURFACE (   7), SIDE POINTER=(+1)
SURFACE (   8), SIDE POINTER=(-1) 
SURFACE (   9), SIDE POINTER=(+1)          
0000000000000000000000000000000000000000000000000000000000000000
END      0000000000000000000000000000000000000000000000000000000

>>> END OF INPUT DATA >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>









































LIST OF ALLOWED DATA BLOCKS:

0000000000000000000000000000000000000000000000000000000000000000
SURFACE (    )   reduced form
INDICES=( 1, 1, 1, 1, 1)
X-SCALE=(+1.000000000000000E+00,   0)              (DEFAULT=1.0)
Y-SCALE=(+1.000000000000000E+00,   0)              (DEFAULT=1.0)
Z-SCALE=(+1.000000000000000E+00,   0)              (DEFAULT=1.0)
  OMEGA=(+0.000000000000000E+00,   0) DEG          (DEFAULT=0.0)
  THETA=(+0.000000000000000E+00,   0) DEG          (DEFAULT=0.0)
    PHI=(+0.000000000000000E+00,   0) RAD          (DEFAULT=0.0)
X-SHIFT=(+0.000000000000000E+00,   0)              (DEFAULT=0.0)
Y-SHIFT=(+0.000000000000000E+00,   0)              (DEFAULT=0.0)
Z-SHIFT=(+0.000000000000000E+00,   0)              (DEFAULT=0.0)
C
0000000000000000000000000000000000000000000000000000000000000000
SURFACE (    )   implicit form
INDICES=( 0, 0, 0, 0, 0)
    AXX=(+0.000000000000000E+00,   0)              (DEFAULT=0.0)
    AXY=(+0.000000000000000E+00,   0)              (DEFAULT=0.0)
    AXZ=(+0.000000000000000E+00,   0)              (DEFAULT=0.0)
    AYY=(+0.000000000000000E+00,   0)              (DEFAULT=0.0)
    AYZ=(+0.000000000000000E+00,   0)              (DEFAULT=0.0)
    AZZ=(+0.000000000000000E+00,   0)              (DEFAULT=0.0)
     AX=(+0.000000000000000E+00,   0)              (DEFAULT=0.0)
     AY=(+0.000000000000000E+00,   0)              (DEFAULT=0.0)
     AZ=(+0.000000000000000E+00,   0)              (DEFAULT=0.0)
     A0=(+0.000000000000000E+00,   0)              (DEFAULT=0.0)
1111111111111111111111111111111111111111111111111111111111111111
  OMEGA=(+0.000000000000000E+00,   0) DEG          (DEFAULT=0.0)
  THETA=(+0.000000000000000E+00,   0) DEG          (DEFAULT=0.0)
    PHI=(+0.000000000000000E+00,   0) RAD          (DEFAULT=0.0)
X-SHIFT=(+0.000000000000000E+00,   0)              (DEFAULT=0.0)
Y-SHIFT=(+0.000000000000000E+00,   0)              (DEFAULT=0.0)
Z-SHIFT=(+0.000000000000000E+00,   0)              (DEFAULT=0.0)
C
0000000000000000000000000000000000000000000000000000000000000000
BODY    (    )   text
MATERIAL(    )
SURFACE (    ), SIDE POINTER=( 1)
BODY    (    )
MODULE  (    )
C
0000000000000000000000000000000000000000000000000000000000000000
MODULE  (    )   text
MATERIAL(    )
SURFACE (    ), SIDE POINTER=( 1)
BODY    (    )
MODULE  (    )
1111111111111111111111111111111111111111111111111111111111111111
  OMEGA=(+0.000000000000000E+00,   0) DEG          (DEFAULT=0.0)
  THETA=(+0.000000000000000E+00,   0) DEG          (DEFAULT=0.0)
    PHI=(+0.000000000000000E+00,   0) RAD          (DEFAULT=0.0)
X-SHIFT=(+0.000000000000000E+00,   0)              (DEFAULT=0.0)
Y-SHIFT=(+0.000000000000000E+00,   0)              (DEFAULT=0.0)
Z-SHIFT=(+0.000000000000000E+00,   0)              (DEFAULT=0.0)
C
0000000000000000000000000000000000000000000000000000000000000000
CLONE   (    )   copies one module and moves it
MODULE  (    )   original module
1111111111111111111111111111111111111111111111111111111111111111
  OMEGA=(+0.000000000000000E+00,   0) DEG          (DEFAULT=0.0)
  THETA=(+0.000000000000000E+00,   0) DEG          (DEFAULT=0.0)
    PHI=(+0.000000000000000E+00,   0) RAD          (DEFAULT=0.0)
X-SHIFT=(+0.000000000000000E+00,   0)              (DEFAULT=0.0)
Y-SHIFT=(+0.000000000000000E+00,   0)              (DEFAULT=0.0)
Z-SHIFT=(+0.000000000000000E+00,   0)              (DEFAULT=0.0)
C
0000000000000000000000000000000000000000000000000000000000000000
INCLUDE
   FILE=(filename.ext)

>>> END OF FILE >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
