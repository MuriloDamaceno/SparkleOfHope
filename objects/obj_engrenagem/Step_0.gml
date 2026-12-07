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
// CLIQUE NA ENGRENAGEM
// =====================================

if (mouse_check_button_released(mb_left)) {

    if (_sobre_engrenagem) {

        if (!menu_aberto) {

            if (global.caixa_aberta) exit;
            if (global.cutscene_bloqueio) exit;
            if (instance_exists(Obj_inventario)) exit;
        }

        menu_aberto = !menu_aberto;
        confirmar_saida = false;

        exit;
    }

    // =====================================
    // CLIQUES NOS BOTOES
    // =====================================

    if (menu_aberto) {

        // Botao opcoes
        if (point_in_rectangle(
            _mx, _my,
            botao_x,
            opcoes_y,
            botao_x + botao_w,
            opcoes_y + botao_h
        )) {

            confirmar_saida = false;

            show_debug_message("Abriu as opcoes");

            exit;
        }

        // Botao voltar ao menu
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
}

// Fecha com ESC
if (keyboard_check_pressed(vk_escape)) {

    menu_aberto = false;
    confirmar_saida = false;
}