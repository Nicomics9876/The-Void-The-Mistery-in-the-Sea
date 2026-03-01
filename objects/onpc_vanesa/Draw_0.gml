draw_self();

draw_set_color(c_black);
draw_set_halign(fa_left);

var ancho = 300;
var separacion = 20;

// mover derecha y abajo
var texto_x = x + 100;  // derecha
var texto_y = y - sprite_height + 110;  // abajo

draw_text_ext(
    texto_x,
    texto_y,
    "Detective Void, lo necesitamos.\nHan habido varias desapariciones en el distrito D.13119.\nNecesitamos su ayuda urgentemente.",
    separacion,
    ancho
);