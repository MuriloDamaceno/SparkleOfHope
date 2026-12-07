var _s = (display_get_gui_height() * 0.18)
         / sprite_get_height(spr);

var _x = display_get_gui_height() * 0.20;
var _y = display_get_gui_height() * 0.01;

var _w = sprite_get_width(spr) * _s;
var _h = sprite_get_height(spr) * _s;

var _mx = device_mouse_x_to_gui(0);
var _my = device_mouse_y_to_gui(0);

// Verifica clique na engrenagem
if (mouse_check_button_pressed(mb_left)) {

    if (point_in_rectangle(
        _mx, _my,
        _x, _y,
        _x + _w,
        _y + _h
    )) {

        menu_aberto = !menu_aberto;

        show_debug_message(
            "Menu de opcoes: " + string(menu_aberto)
        );
    }
}