// Mantém Celeste bloqueada
global.cutscene_bloqueio = true;

// Avança a animação
piscada_tempo++;

// Troca de cenário quando a tela estiver preta
if (piscada_tempo == 10 && !trocou_room) {

    if (room_destino != noone) {
        trocou_room = true;
        room_goto(room_destino);
        exit;
    }
}

// Finaliza a piscada
if (piscada_tempo >= piscada_duracao) {

    global.cutscene_bloqueio = false;
    instance_destroy();
}