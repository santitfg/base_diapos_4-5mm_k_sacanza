// Holder 3 Kodak Scanza para diapositivas gruesas - VERSIÓN MÓVIL (ajuste XY).
// Un carro abraza la diapo y se desplaza ±adj en largo y ancho dentro de la base.
// Se opera desde los dos extremos con brazos que corren por túneles techados.
// Nada del mecanismo supera H (5 mm). Ver README.md.
//
// Piezas (elegir con `part`):
//   "todo"    ensamble de referencia (no imprimir)
//   "placa"   todas las piezas acomodadas para imprimir juntas
//   "base", "carro", "brazo_a", "brazo_b"   piezas sueltas
//
// Ejes:  X = largo (0 = extremo de entrada, a 59 mm de la ventana)
//        Y = ancho
//        Z = alto  (0 = cara frontal; H = cara posterior con horquillas)

part = "todo"; // [todo, placa, base, carro, brazo_a, brazo_b]

/* [Desplazamiento de prueba en "todo"] */
show_dx = 0;   // [-2:0.5:2]
show_dy = 0;   // [-2:0.5:2]

/* [Holder] */
L            = 137;
W            = 65;
H            = 5;     // alto sin tope
win          = 40;    // ventana original
win_from_end = 59;
floor_t      = 1.2;   // piso de la base: la diapo apoya acá (original 1.25 => mismo foco)
wall_t       = 1.5;   // paredes de la base

/* [Diapositiva y carro] */
slide_size   = 50;
slide_clear  = 1.0;   // holgura total del alojamiento del carro
grip         = 0.5;   // cuánto sobresalen los topes de agarre (51 - 2*0.5 = 50 justo)
cw_y         = 1.2;   // paredes laterales del carro
cw_x         = 5;     // paredes extremas del carro (alojan el perno)

/* [Ajuste] */
adj          = 2;     // recorrido ± en X y en Y
clr          = 0.3;   // holgura entre piezas móviles

/* [Brazos] */
arm_w        = 8;
arm_t        = 1.5;
arm_clr      = 0.3;   // holgura vertical en el túnel
pin_d        = 2.6;
pin_fit      = 0.1;   // agujero = pin_d + pin_fit (ajustar para que entre a presión)
knob_l       = 4;     // largo de la perilla en X

/* [Base aligerada] */
rib_t        = 1.5;
rib_x        = [12, 38, 121, 130];

/* [Horquillas (cara posterior)] */
fork_w       = 9;
fork_d       = 6;
fork_h       = 3;
fork_t       = 1.5;
fork_x0      = 21;
fork_offset  = 18.5;
pad_margin   = 1.5;

$fn = 48;
e   = 0.01;

// ---- Derivados ----
cx      = win_from_end + win / 2;        // 79
cy      = W / 2;                         // 32.5
pocket  = slide_size + slide_clear;      // 51
car_x   = pocket + 2 * cw_x;             // 61
car_y   = pocket + 2 * cw_y;             // 53.4
car_h   = H - floor_t;                   // 3.8
rec_x   = car_x + 2 * (adj + clr);       // hueco del carro en la base
rec_y   = car_y + 2 * (adj + clr);
bwin    = win + 2 * adj;                 // ventana de la base, cubre todo el recorrido
tun_w   = arm_w + 2 * (adj + clr);
tun_h   = arm_t + arm_clr;
kz      = knob_l + 2 * (adj + clr);      // zona abierta para la perilla
notch_h = arm_t + 0.1;
hole_d  = pin_d + pin_fit;
pin_top = car_h - 0.2;
knob_h  = car_h - 0.2;                   // perilla queda 0.2 por debajo de H

// brazo A: del extremo X=0 a la pared del carro; brazo B: el otro lado
a_x0 = adj + clr;            a_x1 = cx - pocket / 2;   a_pin = cx - pocket / 2 - cw_x / 2;
b_x0 = cx + pocket / 2;      b_x1 = L - adj - clr;     b_pin = cx + pocket / 2 + cw_x / 2;

echo(str("Carro ", car_x, "x", car_y, "x", car_h, " | hueco base ", rec_x, "x", rec_y,
         " | ventana base ", bwin, " | brazo A ", a_x1 - a_x0, " mm | brazo B ", b_x1 - b_x0, " mm"));
assert(rec_y + 2 * wall_t <= W, "El hueco del carro no entra a lo ancho");

// ================= Horquilla =================
module fork() {
    translate([0, -fork_w / 2, 0]) {
        cube([2 * fork_t, fork_t, fork_h]);
        translate([0, fork_w - fork_t, 0]) cube([2 * fork_t, fork_t, fork_h]);
        translate([fork_t, 0, 0]) cube([fork_t, fork_w, fork_h]);
        translate([fork_t, (fork_w - fork_t) / 2, 0]) cube([fork_d - fork_t, fork_t, fork_h]);
    }
}

// ================= Base =================
module base() {
    difference() {
        union() {
            cube([L, W, floor_t]);                                            // lámina
            difference() {                                                    // perímetro
                cube([L, W, H]);
                translate([wall_t, wall_t, -1]) cube([L - 2 * wall_t, W - 2 * wall_t, H + 2]);
            }
            translate([cx - rec_x / 2 - wall_t, cy - rec_y / 2 - wall_t, 0])  // marco del hueco
                cube([rec_x + 2 * wall_t, rec_y + 2 * wall_t, H]);
            for (x = [[0, cx - rec_x / 2], [cx + rec_x / 2, L]])              // carcasas de túnel
                translate([x[0], cy - tun_w / 2 - wall_t, 0])
                    cube([x[1] - x[0], tun_w + 2 * wall_t, H]);
            for (x = rib_x) translate([x - rib_t / 2, 0, 0]) cube([rib_t, W, H]);
            for (s = [-1, 1])                                                 // bloques bajo horquillas
                translate([fork_x0 - pad_margin, cy + s * fork_offset - fork_w / 2 - pad_margin, 0])
                    cube([fork_d + 2 * pad_margin, fork_w + 2 * pad_margin, H]);
        }
        // hueco del carro
        translate([cx - rec_x / 2, cy - rec_y / 2, floor_t]) cube([rec_x, rec_y, H]);
        // ventana
        translate([cx - bwin / 2, cy - bwin / 2, -1]) cube([bwin, bwin, H + 2]);
        // túneles de los brazos (techados)
        translate([-1, cy - tun_w / 2, floor_t]) cube([L + 2, tun_w, tun_h]);
        // zonas abiertas de las perillas en los dos extremos
        for (x = [-1, L - kz]) translate([x, cy - tun_w / 2, floor_t]) cube([kz + 1, tun_w, H]);
    }
    for (s = [-1, 1]) translate([fork_x0, cy + s * fork_offset, H]) fork();
}

// ================= Carro =================
// Origen local: esquina inferior del carro, apoyado en Z=0.
module carro() {
    difference() {
        cube([car_x, car_y, car_h]);
        // alojamiento de la diapo (pasante: la diapo apoya en el piso de la base)
        translate([cw_x, cw_y, -1]) cube([pocket, pocket, car_h + 2]);
        // ranuras inferiores por donde entran los brazos + agujeros de perno
        for (px = [0, car_x - cw_x]) {
            translate([px - e, car_y / 2 - (arm_w + 0.4) / 2, -e])
                cube([cw_x + 2 * e, arm_w + 0.4, notch_h + e]);
            translate([px + cw_x / 2, car_y / 2, -1]) cylinder(d = hole_d, h = car_h + 2);
        }
    }
    // topes de agarre: 2 por pared, media caña vertical
    r = 1;
    for (p = [0.3, 0.7]) {
        translate([cw_x + pocket * p, cw_y + grip - r, 0]) cylinder(r = r, h = car_h);
        translate([cw_x + pocket * p, cw_y + pocket - grip + r, 0]) cylinder(r = r, h = car_h);
        translate([cw_x + grip - r, cw_y + pocket * p, 0]) cylinder(r = r, h = car_h);
        translate([cw_x + pocket - grip + r, cw_y + pocket * p, 0]) cylinder(r = r, h = car_h);
    }
}

// ================= Brazos =================
// Origen local: X=0 en el extremo de la perilla, centrado en Y, apoyado en Z=0.
module brazo(len, pin_at) {
    translate([0, -arm_w / 2, 0]) {
        cube([len, arm_w, arm_t]);
        // perilla con estrías
        difference() {
            cube([knob_l, arm_w, knob_h]);
            for (z = [arm_t + 0.6 : 0.8 : knob_h - 0.3])
                translate([-e, -1, z]) rotate([0, 45, 0]) cube([0.4, arm_w + 2, 0.4]);
        }
    }
    translate([pin_at, 0, 0]) cylinder(d = pin_d, h = pin_top);
}
module brazo_a() { brazo(a_x1 - a_x0, a_pin - a_x0); }
module brazo_b() { brazo(b_x1 - b_x0, b_x1 - b_pin); }   // perilla en su X=0, se espeja al montar

// ================= Ensamble =================
module ensamble(dx = 0, dy = 0) {
    color("dimgray") base();
    translate([dx, dy, floor_t]) {
        color("orange") translate([cx - car_x / 2, cy - car_y / 2, 0]) carro();
        color("steelblue") translate([a_x0, cy, 0]) brazo_a();
        color("steelblue") translate([b_x1, cy, 0]) mirror([1, 0, 0]) brazo_b();
    }
}

module placa() {
    base();
    translate([0, -car_y - 8, 0]) carro();
    translate([car_x + 10, -arm_w / 2 - 8, 0]) brazo_a();
    translate([car_x + 10, -arm_w * 1.5 - 16, 0]) brazo_b();
}

if (part == "todo")    ensamble(show_dx, show_dy);
if (part == "placa")   placa();
if (part == "base")    base();
if (part == "carro")   carro();
if (part == "brazo_a") brazo_a();
if (part == "brazo_b") brazo_b();
