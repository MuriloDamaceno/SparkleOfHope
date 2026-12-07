var _gw = display_get_gui_width();
var _gh = display_get_gui_height();

if (imagem_machucado != noone) {

    draw_set_alpha(1);
    draw_set_color(c_white);

    draw_sprite_stretched(
        imagem_machucado,
        0,
        0, 0,
        _gw, _gh
    );
}