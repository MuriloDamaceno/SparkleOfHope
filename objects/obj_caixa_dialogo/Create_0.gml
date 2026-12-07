
depth = -1000;

// Esconde o sprite desenhado no cenario
// sem interferir na caixa do Draw GUI
image_alpha = 0;

letras_visiveis = 0;
velocidade_texto = 0.5;
ultimo_texto = "";
som_dialogo_id = -1;

dialogo_estava_aberto = false;

obter_layout_dialogo = function() {
    var _gui_w = display_get_gui_width();
    var _gui_h = display_get_gui_height();
    var _escala = min(clamp(floor(_gui_h / 200), 1, 6), _gui_w / 250);
    var _hope = variable_global_exists("hope_conversa_ativa") && global.hope_conversa_ativa;
    var _lia = variable_global_exists("lia_ativa") && global.lia_ativa;
    var _largura_extra = (_hope || _lia) ? 1.80 : 1.35;
    var _altura_extra = 1.0;

    if (_lia) {
        _altura_extra = 1.4;
    } else if (_hope) {
        _altura_extra = 1.3;
    }

    var _borda_tela = 4 * _escala;
    var _largura = floor(min(
        sprite_get_width(sprite_index) * _escala * _largura_extra,
        _gui_w - 2 * _borda_tela
    ));

    // Mede a fala inteira para manter a caixa parada enquanto as letras aparecem.
    var _margem_texto = ceil(_largura * 0.11);
    var _largura_texto = (_largura - 2 * _margem_texto) / _escala;
    var _fonte_anterior = draw_get_font();
    draw_set_font(fnt_dialogo);
    var _altura_texto = string_height_ext(global.caixa_texto, 12, _largura_texto) * _escala;
    draw_set_font(_fonte_anterior);

    // O painel claro ocupa a parte central da moldura.
    var _altura = ceil(max(
        sprite_get_height(sprite_index) * _escala * _altura_extra,
        _altura_texto / 0.52
    ));
    var _x = floor((_gui_w - _largura) / 2);
    var _y = floor(_gui_h - _altura - _borda_tela);

    return {
        x: _x,
        y: _y,
        largura: _largura,
        altura: _altura,
        texto_x: _x + _margem_texto,
        texto_y: floor(_y + _altura * 0.48 - _altura_texto / 2),
        largura_texto: _largura_texto,
        escala: _escala
    };
};
