if (global.caixa_aberta && global.caixa_texto != "") {

    var _layout = obter_layout_dialogo();

    draw_set_color(c_white);
    draw_set_alpha(1);
    draw_sprite_stretched(
        sprite_index, 0,
        _layout.x, _layout.y,
        _layout.largura, _layout.altura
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

    draw_text_ext_transformed(
        _layout.texto_x,
        _layout.texto_y,
        _texto,
        12,
        _layout.largura_texto,
        _layout.escala, _layout.escala,
        0
    );

    draw_set_color(c_white);
    draw_set_alpha(1);
    draw_set_font(-1);
}