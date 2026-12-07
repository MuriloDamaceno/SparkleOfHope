atualizar_menu();

// =====================================
// ENGRENAGEM
// =====================================

draw_sprite_ext(
    spr, 0,
    engrenagem_x,
    engrenagem_y,
    engrenagem_s,
    engrenagem_s,
    0, c_white, 1
);

// =====================================
// MENU ABERTO
// =====================================

if (menu_aberto) {

    var _gw = display_get_gui_width();
    var _gh = display_get_gui_height();

    // Escurece o cenario
    draw_set_color(c_black);
    draw_set_alpha(0.55);

    draw_rectangle(
        0, 0,
        _gw, _gh,
        false
    );

    draw_set_alpha(1);
    draw_set_color(c_white);

    // Desenha novamente a engrenagem
    draw_sprite_ext(
        spr, 0,
        engrenagem_x,
        engrenagem_y,
        engrenagem_s,
        engrenagem_s,
        0, c_white, 1
    );

    // Botao de opcoes
    desenhar_botao(
        spr_botao_opcoes_jogo,
        botao_x,
        opcoes_y,
        botao_w,
        botao_h
    );

    // Botao de voltar ao menu
    desenhar_botao(
        spr_botao_voltar_menu,
        botao_x,
        voltar_y,
        botao_w,
        botao_h
    );

    // Aviso de confirmacao
    if (confirmar_saida) {

        draw_set_font(fnt_dialogo);
        draw_set_halign(fa_center);
        draw_set_valign(fa_middle);

        draw_text_transformed(
            _gw / 2,
            opcoes_y - _gh * 0.08,
            "Clique novamente para confirmar.",
            _gh / 250,
            _gh / 250,
            0
        );

        draw_set_halign(fa_left);
        draw_set_valign(fa_top);
        draw_set_font(-1);
    }
}