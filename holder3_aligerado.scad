// Holder 3 Kodak Scanza para diapositivas gruesas - VERSIÓN ALIGERADA.
// Lámina de base + paredes perimetrales + paredes del alojamiento +
// nervaduras transversales + bloques bajo las horquillas.
// Misma geometría exterior que holder3_diapo_gruesa.scad (ver README.md).
//
// Ejes:  X = largo (0 = extremo de entrada, a 59 mm de la ventana)
//        Y = ancho
//        Z = alto  (0 = cara frontal sobre la cama; 6 = cara posterior con horquillas)

/* [Diapositiva] */
slide_size   = 50;
slide_margin = 1.0;

/* [Holder original medido] */
L            = 137;
W            = 65;
H_body       = 5;     // alto sin tope (original 6, reducido a 5)
win          = 40;
win_from_end = 59;
win_side     = 12.5;

/* [Aligerado] */
base_t       = 1.5;   // lámina de base (= piso bajo la diapo)
wall_t       = 1.5;   // paredes perimetrales y del alojamiento
rib_t        = 1.5;   // espesor de las nervaduras
// Posiciones X de las nervaduras transversales (fuera del alojamiento)
rib_x        = [8, 40, 117, 130];
// Nervadura longitudinal central (fuera del alojamiento)
rib_center   = true;
pad_margin   = 1.5;   // lo que el bloque bajo la horquilla sobresale de su huella

/* [Horquillas de posicionamiento (cara posterior)] */
fork_w       = 9;
fork_d       = 6;
fork_h       = 3;
fork_t       = 1.5;
fork_x0      = 21;
fork_offset  = 18.5;

// ---- Derivados ----
pocket  = slide_size + slide_margin;            // 51
win_cx  = win_from_end + win / 2;
win_cy  = W / 2;
px0     = win_cx - pocket / 2;                  // 53.5
px1     = win_cx + pocket / 2;                  // 104.5

module fork() {
    translate([0, -fork_w / 2, 0]) {
        cube([2 * fork_t, fork_t, fork_h]);
        translate([0, fork_w - fork_t, 0]) cube([2 * fork_t, fork_t, fork_h]);
        translate([fork_t, 0, 0]) cube([fork_t, fork_w, fork_h]);
        translate([fork_t, (fork_w - fork_t) / 2, 0])
            cube([fork_d - fork_t, fork_t, fork_h]);
    }
}

module fork_pad() {
    translate([-pad_margin, -fork_w / 2 - pad_margin, 0])
        cube([fork_d + 2 * pad_margin, fork_w + 2 * pad_margin, H_body]);
}

module structure() {
    // lámina de base
    cube([L, W, base_t]);
    // paredes perimetrales
    difference() {
        cube([L, W, H_body]);
        translate([wall_t, wall_t, -1]) cube([L - 2 * wall_t, W - 2 * wall_t, H_body + 2]);
    }
    // paredes del alojamiento
    translate([px0 - wall_t, win_cy - pocket / 2 - wall_t, 0])
        cube([pocket + 2 * wall_t, pocket + 2 * wall_t, H_body]);
    // nervaduras transversales
    for (x = rib_x) translate([x - rib_t / 2, 0, 0]) cube([rib_t, W, H_body]);
    // nervadura longitudinal central, a ambos lados del alojamiento
    if (rib_center) {
        translate([0, win_cy - rib_t / 2, 0]) cube([px0, rib_t, H_body]);
        translate([px1, win_cy - rib_t / 2, 0]) cube([L - px1, rib_t, H_body]);
    }
    // bloques macizos bajo las horquillas
    for (s = [-1, 1]) translate([fork_x0, win_cy + s * fork_offset, 0]) fork_pad();
}

difference() {
    structure();
    // alojamiento abierto en la cara posterior
    translate([px0, win_cy - pocket / 2, base_t]) cube([pocket, pocket, H_body]);
    // ventana
    translate([win_from_end, win_side, -1]) cube([win, win, H_body + 2]);
}

for (s = [-1, 1])
    translate([fork_x0, win_cy + s * fork_offset, H_body]) fork();
