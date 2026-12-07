function scr_pausa_ativa(_clique = false) {

    var _eng = instance_find(obj_engrenagem, 0);

    if (_eng == noone) {
        return false;
    }

    if (_eng.menu_aberto) {
        return true;
    }

    // Impede interagir com o cenario
    // ao clicar na propria engrenagem
    if (_clique) {

        _eng.atualizar_menu();

        return point_in_rectangle(
            device_mouse_x_to_gui(0),
            device_mouse_y_to_gui(0),
            _eng.engrenagem_x,
            _eng.engrenagem_y,
            _eng.engrenagem_x +
                sprite_get_width(_eng.spr) *
                _eng.engrenagem_s,
            _eng.engrenagem_y +
                sprite_get_height(_eng.spr) *
                _eng.engrenagem_s
        );
    }

    return false;
}