/// OBJ_GATILHO_ARVORE - STEP

if (!variable_global_exists("cutscene_arvore_feita")) {
    global.cutscene_arvore_feita = false;
}

if (!variable_global_exists("cutscene_bloqueio")) {
    global.cutscene_bloqueio = false;
}

if (room != rua_beco) exit;
if (global.cutscene_arvore_feita) exit;
if (global.cutscene_bloqueio) exit;
if (global.caixa_aberta) exit;
if (instance_exists(Obj_inventario)) exit;
if (!instance_exists(obj_jogador)) exit;

// Area de ativacao na calcada
if (point_in_rectangle(
    obj_jogador.x,
    obj_jogador.y,
    370, 102,
    380, 125
)) {

    global.cutscene_arvore_feita = true;
    global.cutscene_bloqueio = true;
    global.indo_para_porta = false;
    global.porta_alvo = noone;

    with (obj_jogador) {

        // Cancela a caminhada
        has_target = false;
        target_x = x;
        target_y = y;

        // Vira de costas
        sprite_index = spr_costas;
        image_xscale = abs(escala);

        // Para a animacao
        image_speed = 0;
        image_index = 0;

        // Para o som dos passos
        if (passo_som_id != -1) {
            audio_stop_sound(passo_som_id);
            passo_som_id = -1;
        }
    }
}