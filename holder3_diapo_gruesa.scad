// Réplica del holder 3 (Slide Adapter 1.9~3.0mm) del Kodak Scanza,
// versión abierta en la cara posterior para diapositivas de marco grueso (4-5 mm).
// Ver README.md para las medidas originales y las suposiciones.
//
// Ejes:  X = largo (0 = extremo de entrada, el de la muesca en U, a 59 mm de la ventana)
//        Y = ancho
//        Z = alto  (0 = cara frontal "Slide Adapter", apoyada en la cama de impresión;
//                   6 = cara posterior, donde están las horquillas)

/* [Diapositiva] */
// Lado del marco de la diapositiva (estándar 50x50)
slide_size   = 50;
// Holgura total en el lado de la diapo (se reparte en ambos lados)
slide_margin = 1.0;

/* [Holder original medido] */
L            = 137;   // largo total
W            = 65;    // ancho total
H_body       = 5;     // alto sin tope (original 6, reducido a 5)
win          = 40;    // ventana 40x40
win_from_end = 59;    // del extremo de entrada a la ventana
win_side     = 12.5;  // de los laterales a la ventana (simétrico)

/* [Alojamiento abierto] */
floor_t      = 1.5;   // piso bajo la diapo (cara frontal); original 1.25

/* [Horquillas de posicionamiento (cara posterior)] */
fork_w       = 9;     // ancho del travesaño (Y)
fork_d       = 6;     // largo total con el pie (X)
fork_h       = 3;     // altura sobre la cara posterior (6 + 3 = 9 mm "con tope")
fork_t       = 1.5;   // espesor de travesaño, puntas y pie
fork_x0      = 21;    // del extremo de entrada al borde de las puntas (medido en foto)
fork_offset  = 18.5;  // del eje central al centro de cada horquilla (medido en foto)

$fn = 64;

// ---- Derivados ----
pocket  = slide_size + slide_margin;            // 51
win_cx  = win_from_end + win / 2;               // centro de la ventana en X (79)
win_cy  = W / 2;

echo(str("Alojamiento: ", pocket, "x", pocket, " mm, prof. ", H_body - floor_t,
         " mm, X=", win_cx - pocket / 2, "..", win_cx + pocket / 2));

// Horquilla con pie central, vista en planta:
//
//   X=0  ▐▌     ▐▌   <- puntas (hacia el extremo de entrada)
//        ▐███████▌   <- travesaño (9 mm en Y)
//            ▐▌      <- pie (hacia la ventana)
//   X=6      ▐▌
module fork() {
    translate([0, -fork_w / 2, 0]) {
        cube([2 * fork_t, fork_t, fork_h]);                          // punta
        translate([0, fork_w - fork_t, 0]) cube([2 * fork_t, fork_t, fork_h]);  // punta
        translate([fork_t, 0, 0]) cube([fork_t, fork_w, fork_h]);   // travesaño
        translate([fork_t, (fork_w - fork_t) / 2, 0])
            cube([fork_d - fork_t, fork_t, fork_h]);                 // pie
    }
}

difference() {
    cube([L, W, H_body]);
    // alojamiento abierto en la cara posterior, centrado sobre la ventana
    translate([win_cx - pocket / 2, win_cy - pocket / 2, floor_t])
        cube([pocket, pocket, H_body]);
    // ventana de imagen
    translate([win_from_end, win_side, -1])
        cube([win, win, H_body + 2]);
}

for (s = [-1, 1])
    translate([fork_x0, win_cy + s * fork_offset, H_body]) fork();
