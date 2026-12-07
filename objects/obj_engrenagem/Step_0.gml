atualizar_menu();

var _mx = device_mouse_x_to_gui(0);
var _my = device_mouse_y_to_gui(0);

var _sobre_engrenagem = point_in_rectangle(
    _mx, _my,
    engrenagem_x,
    engrenagem_y,
    engrenagem_x + sprite_get_width(spr) * engrenagem_s,
    engrenagem_y + sprite_get_height(spr) * engrenagem_s
);


// =====================================
// FECHAR COM ESC
// =====================================

if (keyboard_check_pressed(vk_escape)) {

    if (painel_aberto) {

        painel_aberto = false;

    } else {

        menu_aberto = false;
    }

    confirmar_saida = false;
    arrastando_musica = false;
    arrastando_som = false;

    exit;
}


// =====================================
// CLIQUE NA ENGRENAGEM
// =====================================

if (
    mouse_check_button_released(mb_left) &&
    _sobre_engrenagem
) {

    if (!menu_aberto) {

        if (global.caixa_aberta) exit;
        if (global.cutscene_bloqueio) exit;
        if (instance_exists(Obj_inventario)) exit;
    }

    menu_aberto = !menu_aberto;

    painel_aberto = false;
    confirmar_saida = false;

    arrastando_musica = false;
    arrastando_som = false;

    exit;
}


// =====================================
// CONTROLE DO PAINEL DE OPCOES
// =====================================

if (menu_aberto && painel_aberto) {

    // Fecha o painel pelo X
    if (mouse_check_button_released(mb_left)) {

        arrastando_musica = false;
        arrastando_som = false;

        if (point_in_rectangle(
            _mx, _my,
            fechar_x1,
            fechar_y1,
            fechar_x2,
            fechar_y2
        )) {

            painel_aberto = false;
            exit;
        }
    }


    // =====================================
    // INICIA O ARRASTE DAS BARRAS
    // =====================================

    if (mouse_check_button_pressed(mb_left)) {

        if (point_in_rectangle(
            _mx, _my,
            musica_x,
            musica_y,
            musica_x + barra_w,
            musica_y + barra_h
        )) {

            arrastando_musica = true;
        }

        if (point_in_rectangle(
            _mx, _my,
            som_x,
            som_y,
            som_x + barra_w,
            som_y + barra_h
        )) {

            arrastando_som = true;
        }
    }


    // =====================================
    // ALTERA O VOLUME DA MUSICA
    // =====================================

    if (arrastando_musica) {

        global.volume_musica = clamp(
            (_mx - musica_x) / barra_w,
            0, 1
        );

        if (variable_global_exists("music_id")) {

            if (audio_is_playing(global.music_id)) {

                audio_sound_gain(
                    global.music_id,
                    global.volume_musica,
                    0
                );
            }
        }
    }


    // =====================================
    // ALTERA O VOLUME DOS EFEITOS
    // =====================================

    if (arrastando_som) {

        global.volume_sfx = clamp(
            (_mx - som_x) / barra_w,
            0, 1
        );

        // Atualiza o som ambiente da cozinha
        if (variable_global_exists("som_cozinha_id")) {

            if (audio_is_playing(global.som_cozinha_id)) {

                audio_sound_gain(
                    global.som_cozinha_id,
                    global.volume_sfx,
                    0
                );
            }
        }
    }

    exit;
}


// =====================================
// BOTOES DO MENU DE PAUSA
// =====================================

if (menu_aberto && mouse_check_button_released(mb_left)) {

    // Botao de opcoes
    if (point_in_rectangle(
        _mx, _my,
        botao_x,
        opcoes_y,
        botao_x + botao_w,
        opcoes_y + botao_h
    )) {

        painel_aberto = true;
        confirmar_saida = false;

        exit;
    }


    // Botao de voltar ao menu
    if (point_in_rectangle(
        _mx, _my,
        botao_x,
        voltar_y,
        botao_x + botao_w,
        voltar_y + botao_h
    )) {

        if (confirmar_saida) {

            game_restart();

        } else {

            confirmar_saida = true;
        }

        exit;
    }
}