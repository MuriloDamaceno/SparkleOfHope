/// OBJ_GATILHO_ARVORE - STEP

if (!variable_global_exists("cutscene_arvore_feita")) {
    global.cutscene_arvore_feita = false;
}

if (!variable_global_exists("cutscene_bloqueio")) {
    global.cutscene_bloqueio = false;
}

if (room != rua_beco) exit;
if (!instance_exists(obj_jogador)) exit;


// =====================================
// ETAPA 0 - CHEGADA DA CELESTE
// =====================================

if (etapa == 0) {

    if (global.cutscene_arvore_feita) exit;
    if (global.cutscene_bloqueio) exit;
    if (global.caixa_aberta) exit;
    if (instance_exists(Obj_inventario)) exit;

    if (point_in_rectangle(
        obj_jogador.x,
        obj_jogador.y,
        365, 102,
        390, 125
    )) {

        global.cutscene_arvore_feita = true;
        global.cutscene_bloqueio = true;
        global.indo_para_porta = false;
        global.porta_alvo = noone;

        with (obj_jogador) {

            has_target = false;
            target_x = x;
            target_y = y;

            sprite_index = spr_costas;
            image_xscale = abs(escala);

            image_speed = 0;
            image_index = 0;

            if (passo_som_id != -1) {
                audio_stop_sound(passo_som_id);
                passo_som_id = -1;
            }
        }

        tempo_observacao = 0;
        etapa = 1;
    }

    exit;
}


// =====================================
// ETAPA 1 - CELESTE ESCUTA ALGO
// =====================================

if (etapa == 1) {

    global.cutscene_bloqueio = true;

    tempo_observacao += delta_time / 1000000;

    if (tempo_observacao >= 2) {

        etapa = 2;
        indice_fala = 0;
        fala_ativa = false;
    }

    exit;
}


// =====================================
// ETAPA 2 - DIALOGOS
// =====================================

if (etapa == 2) {

    global.cutscene_bloqueio = true;

    if (!fala_ativa) {

        if (!instance_exists(obj_caixa_dialogo)) {

            instance_create_depth(
                0, 0, -1000,
                obj_caixa_dialogo
            );
        }

        global.caixa_texto = falas[indice_fala];
        global.caixa_aberta = true;

        fala_ativa = true;

    } else if (!global.caixa_aberta) {

        indice_fala++;
        fala_ativa = false;

        if (indice_fala >= array_length(falas)) {

            tempo_observacao = 0;
            etapa = 3;
        }
    }

    exit;
}


// =====================================
// ETAPA 3 - PAUSA ANTES DA PISCADA
// =====================================

if (etapa == 3) {

    global.cutscene_bloqueio = true;

    tempo_observacao += delta_time / 1000000;

    if (tempo_observacao >= 0.5) {

        // Guarda a posicao para o retorno
        global.arvore_retorno_x = obj_jogador.x;
        global.arvore_retorno_y = obj_jogador.y;

        // Cria a piscada
        var _piscada = instance_create_depth(
            0, 0, -10000, obj_piscada
        );

        _piscada.room_destino = rm_cena_arvore;

        etapa = 4;
    }

    exit;
}