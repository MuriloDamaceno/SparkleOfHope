/// OBJ_CONTROLADOR - DRAW GUI END

window_set_cursor(cr_none);

var _mx = device_mouse_x_to_gui(0);
var _my = device_mouse_y_to_gui(0);
var _sobre = false;


// =====================================
// 1. MENU
// =====================================

if (room == rm_menu) {

    if (global.opcoes_aberta) {

        _sobre = collision_point(
            mouse_x, mouse_y,
            obj_botao_fechar, true, false
        ) != noone;

        with (obj_slider) {

            if (point_in_rectangle(
                mouse_x, mouse_y,
                barra_x0, barra_y0,
                barra_x0 + comprimento,
                barra_y0 + altura_barra
            )) {

                _sobre = true;
            }
        }

    } else {

        _sobre = collision_point(
            mouse_x, mouse_y,
            [
                obj_botao_iniciar,
                obj_botao_opcoes,
                obj_botao_sair
            ],
            true, false
        ) != noone;
    }
}


// =====================================
// 2. ESCOLHAS DO BECO
// =====================================

else if (instance_exists(obj_escolha_animal)) {

    with (obj_escolha_animal) {

        _sobre = point_in_rectangle(
            _mx, _my,
            gato_x, opcoes_y,
            gato_x + opcao_w,
            opcoes_y + opcao_h
        )
        || point_in_rectangle(
            _mx, _my,
            cachorro_x, opcoes_y,
            cachorro_x + opcao_w,
            opcoes_y + opcao_h
        );
    }
}

else if (
    instance_exists(obj_escolha_aproximacao) ||
    instance_exists(obj_escolha_confianca)
) {

    var _escolha =
        instance_find(obj_escolha_aproximacao, 0);

    if (_escolha == noone) {

        _escolha =
            instance_find(obj_escolha_confianca, 0);
    }

    with (_escolha) {

        _sobre = point_in_rectangle(
            _mx, _my,
            esquerda_x, opcoes_y,
            esquerda_x + opcao_w,
            opcoes_y + opcao_h
        )
        || point_in_rectangle(
            _mx, _my,
            direita_x, opcoes_y,
            direita_x + opcao_w,
            opcoes_y + opcao_h
        );
    }
}


// =====================================
// 3. CAIXA DE DIALOGO
// =====================================

else if (global.caixa_aberta) {

    with (obj_caixa_dialogo) {

        var _esc = clamp(
            floor(display_get_gui_height() / 200),
            1, 6
        );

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

        var _larg =
            sprite_width * _esc * _largura_extra;

        var _alt =
            sprite_height * _esc * _altura_extra;

        var _cx = floor(
            (display_get_gui_width() - _larg) / 2
        );

        var _cy = floor(
            display_get_gui_height() -
            _alt - 4 * _esc
        );

        _sobre =
            global.caixa_texto != "" &&
            point_in_rectangle(
                _mx, _my,
                _cx, _cy,
                _cx + _larg,
                _cy + _alt
            );
    }
}


// =====================================
// 4. CENARIO
// =====================================

else if (
    !instance_exists(Obj_inventario) &&
    !global.cutscene_bloqueio
) {

    var _objetos = [
        obj_armario,
        obj_cama,
        obj_relogio,
        obj_porta,
        obj_porta_corredor,
        obj_corredor_mesa,
        obj_corredor_planta,
        obj_corredor_portaCozinha,
        objeto_corredor_armario,
        objeto_corredor_portaBanheiro,
        objeto_corredor_portaPais,
        obj_cozinha_cesto,
        obj_cozinha_geladeira,
        obj_cozinha_pia,
        obj_cozinha_porta,
        obj_cozinha_portaCorredor,
        obj_mae,
        obj_hope
    ];

    _sobre = collision_point(
        mouse_x, mouse_y,
        _objetos, true, false
    ) != noone;

    with (obj_livro) {

        if (
            visible &&
            collision_point(
                mouse_x, mouse_y,
                id, true, false
            ) != noone
        ) {

            _sobre = true;
        }
    }

    if (instance_exists(obj_jogador)) {

        with (obj_ponto_dialogo) {

            if (
                point_distance(
                    x, y,
                    obj_jogador.x,
                    obj_jogador.y
                ) <= 75
                &&
                collision_point(
                    mouse_x, mouse_y,
                    id, true, false
                ) != noone
            ) {

                _sobre = true;
            }
        }

        with (obj_saida_biblioteca) {

            if (
                point_distance(
                    x, y,
                    obj_jogador.x,
                    obj_jogador.y
                ) <= 55
                &&
                collision_point(
                    mouse_x, mouse_y,
                    id, true, false
                ) != noone
            ) {

                _sobre = true;
            }
        }
    }
}


// =====================================
// 5. MOCHILA
// =====================================

if (
    instance_exists(obj_mochila) &&
    global.despedida_etapa == 0
) {

    with (obj_mochila) {

        var _s =
            display_get_gui_height() * 0.184 /
            sprite_get_height(spr);

        if (point_in_rectangle(
            _mx, _my,
            sprite_get_bbox_left(spr) * _s,
            sprite_get_bbox_top(spr) * _s,
            (sprite_get_bbox_right(spr) + 1) * _s,
            (sprite_get_bbox_bottom(spr) + 1) * _s
        )) {

            _sobre = true;
        }
    }
}


// =====================================
// ANIMACAO DO CURSOR
// =====================================

// 0 = apontando
// 1 = mao aberta
// 2 = pressionada

var _quadro = 0;

// =====================================
// CURSOR SOBRE A ENGRENAGEM
// =====================================

if (instance_exists(obj_engrenagem)) {

    with (obj_engrenagem) {

        var _s = (display_get_gui_height() * 0.18)
                 / sprite_get_height(spr);

        var _x = display_get_gui_height() * 0.20;
        var _y = display_get_gui_height() * 0.01;

        var _w = sprite_get_width(spr) * _s;
        var _h = sprite_get_height(spr) * _s;

        if (point_in_rectangle(
            _mx, _my,
            _x, _y,
            _x + _w,
            _y + _h
        )) {

            _sobre = true;
        }
    }
}

if (mouse_check_button(mb_left)) {

    _quadro = 2;

}
else if (_sobre) {

    _quadro = 1;
}

var _altura_gui = display_get_gui_height();


// =====================================
// ESCALA DO CURSOR
// =====================================

if (room == rm_menu || room == Room1) {

    cursor_altura_referencia = _altura_gui;
}

if (!variable_instance_exists(
    id, "cursor_altura_referencia"
)) {

    cursor_altura_referencia = 201;
}

var _escala_cursor =
    _altura_gui /
    max(1, cursor_altura_referencia);


// =====================================
// DESENHA O CURSOR
// =====================================

draw_sprite_ext(
    spr_cursor_mao,
    _quadro,
    _mx,
    _my,
    _escala_cursor,
    _escala_cursor,
    0,
    c_white,
    1
);