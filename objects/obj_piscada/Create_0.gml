// Profundidade correta para desenhar a piscada
depth = -10000;
visible = true;
persistent = true;

// Controle da piscada
piscada_tempo = 0;
piscada_duracao = 22;

// Controle da troca de cenário
room_destino = noone;
trocou_room = false;

// Bloqueia a movimentação
global.cutscene_bloqueio = true;
global.indo_para_porta = false;
global.porta_alvo = noone;

// Mantém Celeste parada
with (obj_jogador) {
    has_target = false;
    image_speed = 0;
    image_index = 0;

    if (passo_som_id != -1) {
        audio_stop_sound(passo_som_id);
        passo_som_id = -1;
    }
}