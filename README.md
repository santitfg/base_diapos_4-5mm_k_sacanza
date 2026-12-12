# Holder 3 Kodak Scanza para diapositivas gruesas

Réplica paramétrica en OpenSCAD del **holder 3 ("Slide Adapter 1.9~3.0mm")** del Kodak Scanza.
El alojamiento de esta versión está **abierto en la cara posterior**, así que el grosor del marco
ya no queda limitado por un hueco cerrado. Pensada para diapositivas de **4 a 5 mm**.

## Archivos

| Archivo | Descripción |
|---|---|
| `holder3_diapo_gruesa.scad` | Modelo paramétrico |
| `holder3_abierto.stl` | STL listo para imprimir |
| `preview.png` | Vista previa de la cara posterior |
| `holder3_aligerado.scad` | **Versión aligerada** (ver sección abajo) |
| `holder3_aligerado.stl` | STL de la versión aligerada |
| `preview_aligerado.png` | Vista previa de la versión aligerada |
| `holder3_movil.scad` | **Versión móvil con ajuste XY** (ver sección abajo) |
| `movil_base.stl`, `movil_carro.stl`, `movil_brazo_a.stl`, `movil_brazo_b.stl` | Piezas de la versión móvil |
| `movil_placa.stl` | Las 4 piezas acomodadas para imprimirlas juntas |
| `preview_movil.png`, `preview_movil_detalle.png` | Vistas previas del ensamble |

> **Altura:** todas las versiones usan **5 mm sin tope** (el original mide 6 mm). Con las
> horquillas, el alto total es 8 mm.

## Medidas del holder original (medidas a mano, aprox.)

| Medida | Valor |
|---|---|
| Largo total | 137 mm |
| Ancho total | 65 mm |
| Alto sin tope | 6 mm (las réplicas usan 5 mm) |
| Alto con tope (horquillas) | 9 mm |
| Ranura de entrada del marco (extremo con muesca en U): ancho × alto | 6 × 3.5 mm |
| Ventana de imagen | 40 × 40 mm |
| Ventana → extremo de entrada | 59 mm |
| Ventana → extremo opuesto | 39 mm |
| Ventana → laterales (simétrico) | 12.5 mm |
| Horquillas de posicionamiento (×2, cara posterior) | 9 × 6 mm de huella, 3 mm de alto |

Control: 59 + 40 + 39 = 138 mm frente a 137 medidos. El modelo respeta los 59 mm,
así que del otro lado quedan 38 mm.
Ancho: 12.5 + 40 + 12.5 = 65 mm ✔

### Horquillas
Están en la **cara posterior** (la de la muesca en U), cerca del extremo de entrada. Sobresalen 3 mm
y posicionan el holder dentro del escáner. Tienen forma de horquilla con un pie en el centro:

```
   (extremo de entrada)
     ▐▌     ▐▌    puntas
     ▐███████▌    travesaño, 9 mm
         ▐▌       pie
         ▐▌
   (hacia la ventana)        largo total: 6 mm
```

## Diseño de la réplica

| Elemento | Medida |
|---|---|
| Placa | 137 × 65 × 5 mm |
| Alojamiento de la diapo | 51 × 51 mm (50 + 1 de holgura), 3.5 mm de profundidad, abierto en la cara posterior |
| Piso bajo la diapo (cara frontal) | 1.5 mm |
| Posición del alojamiento | Centrado sobre la ventana: X = 53.5 a 104.5 mm, Y = 7 a 58 mm |
| Ventana | 40 × 40 mm, a 59 mm del extremo de entrada y a 12.5 mm de los laterales |
| Horquillas | 9 × 6 × 3 mm, travesaño, puntas y pie de 1.5 mm |
| Posición de las horquillas | Puntas a 21 mm del extremo de entrada; centros a ±18.5 mm del eje |

### Criterios
- **Centrado de la diapo:** lo dan las cuatro paredes del alojamiento. No necesita tope propio.
- **Posición en el escáner:** la dan las horquillas, que replican las originales.
- **Plano focal:** la diapo apoya sobre un piso de 1.5 mm. En el original es 1.25 mm, así que queda
  **0.25 mm más alta**, algo despreciable.
- **Marco de 4–5 mm:** asoma 0.5 a 1.5 mm por la cara posterior, que es el lado donde ya sobresalen
  3 mm las horquillas. Ahí el escáner tiene espacio.
- **Sacar la diapo:** se empuja con el dedo a través de la ventana, desde la cara frontal.

## Versión aligerada (`holder3_aligerado.scad`)

Tiene la misma geometría exterior, el mismo alojamiento y las mismas horquillas, pero el interior es
hueco. Usa aproximadamente la mitad de material que la maciza (medido con 6 mm de alto: 18.3 cm³ contra 39.5 cm³).

| Elemento | Medida |
|---|---|
| Lámina de base (cara frontal) | 1.5 mm, también es el piso bajo la diapo |
| Paredes perimetrales | 1.5 mm de espesor × 5 mm de alto |
| Paredes del alojamiento | 1.5 mm, rodean el hueco de 51 × 51 mm |
| Nervaduras transversales | 1.5 mm, en X = 8, 40, 117 y 130 mm (`rib_x`) |
| Nervadura longitudinal central | 1.5 mm, a ambos lados del alojamiento (`rib_center`) |
| Bloques bajo las horquillas | Macizos de 9 × 12 × 5 mm (huella + 1.5 mm por lado), para que las horquillas apoyen sobre material |

La cara posterior conserva los 5 mm en todo el borde, así que el holder corre igual por las guías del
escáner. Las nervaduras se ajustan cambiando la lista `rib_x` o con `rib_center = false`.

## Versión móvil con ajuste XY (`holder3_movil.scad`)

Permite **correr la diapositiva ±2 mm a lo largo y ±2 mm a lo ancho** mientras el holder está
puesto, operándola desde los **dos extremos**. Nada del mecanismo supera los **5 mm** de alto.

### Cómo funciona
```
 extremo de entrada                                              extremo opuesto
 ┌──┬──────────────────────┬─────────────────────┬──────────────────────┬──┐
 │▓▓│═══ brazo A (túnel) ══╪═╗ ┌───── carro ────┐╔╪══ brazo B (túnel) ═══│▓▓│
 └──┴──────────────────────┴─╨─┴─────────────────┴╨┴─────────────────────┴──┘
  perilla                     perno     diapo      perno                  perilla
```
- **Carro** (naranja en la vista previa): un marco sin piso que abraza la diapo con 8 topes de agarre
  (medias cañas que sobresalen 0.5 mm, dejan 50.0 mm justos). La diapo apoya directamente sobre el
  **piso de 1.2 mm de la base**: el plano focal es el mismo que el del original (1.25 mm) y no cambia
  al mover el carro.
- **Brazos** (azul): uno hacia cada extremo. Corren por **túneles techados** de la base y se unen al
  carro con un **perno a presión** (Ø 2.6 mm) que entra en un agujero de la pared extrema del carro.
  Los túneles sostienen los brazos y los brazos sostienen el carro, así que el conjunto queda cautivo.
- **Perillas**: en cada extremo, la punta del brazo tiene una perilla estriada en una zona abierta
  del túnel.
  - **Empujar o tirar** de la perilla mueve la diapo a lo largo (X).
  - **Correr la perilla de costado** mueve la diapo a lo ancho (Y).
  - Las dos perillas están unidas por el carro: se puede operar desde cualquiera de los dos lados.

### Medidas
| Elemento | Medida |
|---|---|
| Base | 137 × 65 × 5 mm, piso 1.2 mm, paredes y nervaduras de 1.5 mm |
| Hueco del carro en la base | 65.6 × 58 mm (carro + 2 × (2 de recorrido + 0.3 de holgura)) |
| Ventana de la base | 44 × 44 mm (40 + recorrido, la imagen nunca queda tapada) |
| Carro | 61 × 53.4 × 3.8 mm; alojamiento 51 × 51; paredes laterales 1.2 mm, extremas 5 mm |
| Topes de agarre | 2 por pared, Ø 2 mm, sobresalen 0.5 mm (`grip`) |
| Túneles | 12.6 mm de ancho × 1.8 mm de alto, techo de 2 mm |
| Brazos | 8 × 1.5 mm; A = 51.2 mm, B = 30.2 mm; perilla de 4 mm de largo y 3.6 mm de alto |
| Perno | Ø 2.6 mm; agujero Ø 2.7 mm (`pin_fit`) |
| Recorrido | ±2 mm en X y en Y (`adj`) |
| Apoyo mínimo de la diapo | 1 mm sobre el borde de la ventana en el extremo del recorrido |

Se verificó en OpenSCAD que, en los 9 puntos extremos del recorrido (±2 / 0 en X e Y), las piezas
no se cruzan: solo apoyan sobre el piso.

### Impresión y armado
1. Imprimir `movil_placa.stl` (o las piezas sueltas). Todas van planas y **sin soportes**: la base con
   la cara frontal sobre la cama, el carro boca abajo tal como está y los brazos con el perno hacia arriba.
2. Pasar cada brazo por su túnel desde el extremo del holder: el brazo **A** (largo) por el extremo de
   entrada y el brazo **B** (corto) por el opuesto, con el perno hacia arriba.
3. Apoyar el carro en el hueco y **presionarlo sobre los dos pernos**. Las ranuras de la parte inferior
   de sus paredes extremas calzan sobre los brazos.
4. Meter la diapo en el carro desde la cara posterior.

### Ajustes finos
- **Perno flojo o duro:** cambiar `pin_fit`. Con 0.1 entra a presión; con 0 queda más duro; con 0.2
  hace falta una gota de pegamento.
- **Diapo floja o dura:** cambiar `grip`.
- **Más recorrido:** subir `adj`. Ojo: a lo ancho el margen es justo. Con `adj = 2`, los rieles
  laterales de la base quedan de 3.5 mm.
- **El carro se mueve solo:** bajar `arm_clr` (holgura vertical en el túnel) a 0.2 para que los brazos
  tengan más fricción.

## Suposiciones a verificar ⚠️

1. **Posición de las horquillas:** se midió en las fotos (21 mm del extremo, ±18.5 mm del eje).
   Conviene confirmarla con calibre, porque define dónde queda el holder dentro del escáner.
2. **Perfil de la horquilla:** la original parece tener un pequeño escalón o enganche lateral (foto de
   canto). Acá se modeló recta, con 3 mm de alto.
3. **Detalles no replicados:** las ranuras longitudinales y los bordes escalonados de la cara posterior,
   la muesca en U y las muescas de entrada. Con el alojamiento abierto ya no hacen falta, salvo que el
   escáner use las ranuras como guía.

## Cómo modificar y exportar

Abrí `holder3_diapo_gruesa.scad` en OpenSCAD y ajustá los parámetros del Customizer
(`slide_margin`, `floor_t`, `fork_x0`, `fork_offset`, etc.). Desde la terminal:

```sh
/Applications/OpenSCAD.app/Contents/MacOS/OpenSCAD -o holder3_abierto.stl holder3_diapo_gruesa.scad
```

## Impresión

- Imprimir con la **cara frontal sobre la cama**, con el alojamiento y las horquillas hacia arriba y
  **sin soportes**.
- Las horquillas son finas (1.5 mm): usar 3 perímetros o más y capa de 0.15 a 0.2 mm.
- Usar material negro mate para evitar reflejos de luz.
- Probar el ajuste con una diapo real antes de imprimir en serie.
