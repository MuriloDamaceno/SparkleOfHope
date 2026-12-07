// Tamanho da engrenagem
var _s = (display_get_gui_height() * 0.18)
         / sprite_get_height(spr);

// Posicao ao lado da mochila
var _x = display_get_gui_height() * 0.20;
var _y = display_get_gui_height() * -0.02;


// Desenha a engrenagem
draw_sprite_ext(
    spr, 0,
    _x, _y,
    _s, _s,
    0, c_white, 1
);