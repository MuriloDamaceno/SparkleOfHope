atualizar_menu();

var _gw = display_get_gui_width();
var _gh = display_get_gui_height();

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

    // Desenha a engrenagem novamente
    draw_sprite_ext(
        spr, 0,
        engrenagem_x,
        engrenagem_y,
        engrenagem_s,
        engrenagem_s,
        0, c_white, 1
    );


    // =====================================
    // PAINEL DE OPCOES
    // =====================================

    if (painel_aberto) {

        // Painel original
        draw_sprite_ext(
            spr_painel_opcoes, 0,
            painel_x,
            painel_y,
            painel_s,
            painel_s,
            0, c_white, 1
        );

        // Botao X original
        draw_sprite_ext(
            spr_x_fechar, 0,
            painel_x,
            painel_y,
            painel_s,
            painel_s,
            0, c_white, 1
        );

        // Preenchimento da barra de musica
        draw_set_color(c_white);

        if (global.volume_musica > 0) {

            draw_rectangle(
                musica_x,
                musica_y,
                musica_x + barra_w * global.volume_musica,
                musica_y + barra_h,
                false
            );
        }

        // Preenchimento da barra de som
        if (global.volume_sfx > 0) {

            draw_rectangle(
                som_x,
                som_y,
                som_x + barra_w * global.volume_sfx,
                som_y + barra_h,
                false
            );
        }

        draw_set_color(c_white);
        draw_set_alpha(1);
    }


    // =====================================
    // BOTOES DO MENU DE PAUSA
    // =====================================

    else {

        desenhar_botao(
            spr_botao_opcoes_jogo,
            botao_x,
            opcoes_y,
            botao_w,
            botao_h
        );

        desenhar_botao(
            spr_botao_voltar_menu,
            botao_x,
            voltar_y,
            botao_w,
            botao_h
        );

        // Confirmacao de saida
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
}