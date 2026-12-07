var _s = (display_get_gui_height() * 0.184)
         / sprite_get_height(spr);

var _x = display_get_gui_height() * 0.20;

draw_sprite_ext(
    spr, 0,
    _x, 0,
    _s, _s,
    0, c_white, 1
);