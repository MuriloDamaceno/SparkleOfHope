// Garante que a cutscene aconteça somente uma vez
if (!variable_global_exists("cutscene_arvore_feita")) {
    global.cutscene_arvore_feita = false;
}

if (global.cutscene_arvore_feita) exit;
if (global.cutscene_bloqueio) exit;
if (global.caixa_aberta) exit;
if (instance_exists(Obj_inventario)) exit;

// Verifica se Celeste existe
if (!instance_exists(obj_jogador)) exit;

// Detecta a aproximação da Celeste
if (point_distance(x, y, obj_jogador.x, obj_jogador.y) <= 8) {

    global.cutscene_arvore_feita = true;
    global.cutscene_bloqueio = true;
    global.indo_para_porta = false;
    global.porta_alvo = noone;

    with (obj_jogador) {

        // Interrompe a movimentação
        has_target = false;

        // Vira de costas
        sprite_index = spr_costas;
        image_xscale = abs(escala);

        // Mantém Celeste parada
        image_speed = 0;
        image_index = 0;

        // Interrompe o som dos passos
        if (passo_som_id != -1) {
            audio_stop_sound(passo_som_id);
            passo_som_id = -1;
        }
    }
}