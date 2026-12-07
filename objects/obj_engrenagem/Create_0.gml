depth = -900;

spr = spr_engrenagem;
sprite_index = -1;

// Controle dos menus
menu_aberto = false;
painel_aberto = false;
confirmar_saida = false;

// Controle das barras de volume
arrastando_musica = false;
arrastando_som = false;


// =====================================
// DIMENSOES DA INTERFACE
// =====================================

atualizar_menu = function() {

    var _gw = display_get_gui_width();
    var _gh = display_get_gui_height();

    // Engrenagem
    engrenagem_s = (_gh * 0.18) / sprite_get_height(spr);
    engrenagem_x = 0;
    engrenagem_y = _gh * -0.02;

    // Botoes do menu
    botao_w = min(_gh * 0.60, _gw * 0.80);
    botao_h = botao_w / 5.5;

    botao_x = (_gw - botao_w) / 2;

    opcoes_y = _gh * 0.38;
    voltar_y = opcoes_y + botao_h + _gh * 0.025;

    // Painel original de opcoes
    painel_s = min(
        (_gh * 0.90) / 201,
        (_gw * 0.90) / 201
    );

    painel_w = 201 * painel_s;
    painel_h = 201 * painel_s;

    painel_x = (_gw - painel_w) / 2;
    painel_y = (_gh - painel_h) / 2;

    // Barra de musica
    musica_x = painel_x + 110 * painel_s;
    musica_y = painel_y + 68 * painel_s;

    // Barra de efeitos sonoros
    som_x = painel_x + 110 * painel_s;
    som_y = painel_y + 98 * painel_s;

    // Tamanho das barras
    barra_w = 54 * painel_s;
    barra_h = 12 * painel_s;

    // Area clicavel do X
    fechar_x1 = painel_x + 171 * painel_s;
    fechar_y1 = painel_y + 19 * painel_s;

    fechar_x2 = painel_x + 185 * painel_s;
    fechar_y2 = painel_y + 32 * painel_s;
};


// =====================================
// DESENHO DOS BOTOES
// =====================================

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