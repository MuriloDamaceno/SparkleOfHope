depth = -900;

spr = spr_engrenagem;
sprite_index = -1;

// Controle do menu
menu_aberto = false;
confirmar_saida = false;

// Posicoes e dimensoes da interface
atualizar_menu = function() {

    var _gw = display_get_gui_width();
    var _gh = display_get_gui_height();

    // Engrenagem
    engrenagem_s = (_gh * 0.18) / sprite_get_height(spr);
    engrenagem_x = 0;
    engrenagem_y = _gh * -0.02;

    // Botoes
    botao_w = min(_gh * 0.60, _gw * 0.80);
    botao_h = botao_w / 5.5;

    botao_x = (_gw - botao_w) / 2;

    opcoes_y = _gh * 0.38;
    voltar_y = opcoes_y + botao_h + _gh * 0.025;

};

// Desenha somente a parte visivel de um sprite
desenhar_botao = function(_spr, _x, _y, _w, _h) {

    var _l = sprite_get_bbox_left(_spr);
    var _t = sprite_get_bbox_top(_spr);

    var _sw = sprite_get_bbox_right(_spr) - _l + 1;
    var _sh = sprite_get_bbox_bottom(_spr) - _t + 1;

    draw_sprite_part_ext(
        _spr, 0,
        _l, _t,
        _sw, _sh,
        _x, _y,
        _w / _sw,
        _h / _sh,
        c_white, 1
    );
};

atualizar_menu();