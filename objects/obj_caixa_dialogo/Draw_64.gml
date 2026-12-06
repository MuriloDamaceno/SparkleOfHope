if (global.caixa_aberta && global.caixa_texto != "") {

    var _gui_w = display_get_gui_width();
    var _gui_h = display_get_gui_height();

    var _escala = clamp(floor(_gui_h / 200), 1, 6);

    var _hope = false;
    var _lia = false;

    if (variable_global_exists("hope_conversa_ativa")) {
        _hope = global.hope_conversa_ativa;
    }

    if (variable_global_exists("lia_ativa")) {
        _lia = global.lia_ativa;
    }

    // Largura da caixa
    var _largura_extra = 1.35;

    if (_hope || _lia) {
        _largura_extra = 1.80;
    }

    // Altura da caixa
    var _altura_extra = 1.0;

    if (_lia) {
        _altura_extra = 1.4;
    }
    else if (_hope) {
        _altura_extra = 1.3;
    }

    var _box_w = sprite_width * _escala * _largura_extra;
    var _box_h = sprite_height * _escala * _altura_extra;

    var _box_x = floor((_gui_w - _box_w) / 2);

    var _box_y = floor(
        _gui_h - _box_h - 4 * _escala
    );

    // Desenha a caixa
    draw_sprite_ext(
        sprite_index, 0,
        _box_x, _box_y,
        _escala * _largura_extra,
        _escala * _altura_extra,
        0, c_white, 1
    );

    draw_set_font(fnt_dialogo);
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
    draw_set_alpha(1);
    draw_set_color(c_black);

    var _texto = string_copy(
        global.caixa_texto,
        1,
        floor(letras_visiveis)
    );

    var _margem = 16;

    var _largura = sprite_width * _largura_extra
                   - (_margem * 2);

    var _texto_x = _box_x + _margem * _escala;

    var _texto_y = _box_y + 16 * _escala * _altura_extra;

    draw_text_ext_transformed(
        _texto_x,
        _texto_y,
        _texto,
        12,
        _largura,
        _escala, _escala,
        0
    );

    draw_set_color(c_white);
    draw_set_alpha(1);
    draw_set_font(-1);
}