/// OBJ_CUTSCENE_ARVORE - STEP

if (!instance_exists(obj_celeste_cutscene)) exit;

// =====================================
// ETAPA 0 - ESPERA CELESTE TERMINAR DE ENTRAR
// =====================================

if (etapa == 0) {

    var _celeste = instance_find(obj_celeste_cutscene, 0);

    if (_celeste.etapa == 1) {
        tempo_espera = 0;
        etapa = 1;
    }

    exit;
}


// =====================================
// ETAPA 1 - PEQUENA PAUSA
// =====================================

if (etapa == 1) {

    tempo_espera += delta_time / 1000000;

    if (tempo_espera >= 0.6) {
        indice_fala = 0;
        fala_ativa = false;
        etapa = 2;
    }

    exit;
}


// =====================================
// ETAPA 2 - FALAS DAS CRIANCAS
// =====================================

if (etapa == 2) {

    if (!fala_ativa) {

        if (!instance_exists(obj_caixa_dialogo)) {

            instance_create_depth(
                0, 0, -1000,
                obj_caixa_dialogo
            );
        }

        // Define qual crianca esta falando
        if (indice_fala == 0) {
            global.crianca_falando = 1;
        }
        else if (indice_fala == 1) {
            global.crianca_falando = 2;
        }
        else if (indice_fala == 2) {
            global.crianca_falando = 3;
        }
        else {
            global.crianca_falando = 1;
        }

        // Exibe a fala
        global.caixa_texto = falas_criancas[indice_fala];
        global.caixa_aberta = true;
        fala_ativa = true;

    } else if (!global.caixa_aberta) {

        // Interrompe a animacao da crianca
        global.crianca_falando = 0;

        indice_fala++;
        fala_ativa = false;

        // Terminou as falas das criancas
        if (indice_fala >= array_length(falas_criancas)) {

            indice_fala = 0;
            etapa = 3;
        }
    }

    exit;
}


// =====================================
// ETAPA 3 - CELESTE INTERVEM
// =====================================

if (etapa == 3) {

    // Mantem todas as criancas paradas
    global.crianca_falando = 0;

    if (!fala_ativa) {

        if (!instance_exists(obj_caixa_dialogo)) {

            instance_create_depth(
                0, 0, -1000,
                obj_caixa_dialogo
            );
        }

        global.caixa_texto = falas_celeste[indice_fala];
        global.caixa_aberta = true;
        fala_ativa = true;

    } else if (!global.caixa_aberta) {

        indice_fala++;
        fala_ativa = false;

        if (indice_fala >= array_length(falas_celeste)) {
            etapa = 4;
        }
    }

    exit;
}