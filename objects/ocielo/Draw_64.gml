draw_self();

draw_set_color(c_black);
draw_set_halign(fa_left);

var ancho = 300;
var separacion = 20;

// mover derecha y abajo
var texto_x = x + 200;  // derecha
var texto_y = y - sprite_height + 110;  // abajo

draw_text_ext(
    texto_x,
    texto_y,
    "para atacar usa space",
    separacion,
    ancho
);