/// OBJ_CUTSCENE_ARVORE - STEP

if (!instance_exists(obj_celeste_cutscene)) exit;


// =====================================
// ETAPA 0 - ESPERA CELESTE ENTRAR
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

        // Define quem esta falando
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

        global.caixa_texto = falas_criancas[indice_fala];
        global.caixa_aberta = true;

        fala_ativa = true;

    } else if (!global.caixa_aberta) {

        global.crianca_falando = 0;

        indice_fala++;
        fala_ativa = false;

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

            indice_fala = 0;
            tempo_espera = 0;
            etapa = 4;
        }
    }

    exit;
}


// =====================================
// ETAPA 4 - CRIANCAS PERCEBEM CELESTE
// =====================================

if (etapa == 4) {

    tempo_espera += delta_time / 1000000;

    if (tempo_espera >= 0.5) {

        indice_fala = 0;
        fala_ativa = false;
        etapa = 5;
    }

    exit;
}


// =====================================
// ETAPA 5 - CONVERSA ANTES DA SAIDA
// =====================================

if (etapa == 5) {

    if (!fala_ativa) {

        // Identifica quem esta falando
        global.crianca_falando = autores_saida[indice_fala];

        global.caixa_texto = falas_saida[indice_fala];
        global.caixa_aberta = true;

        fala_ativa = true;

    } else if (!global.caixa_aberta) {

        global.crianca_falando = 0;

        indice_fala++;
        fala_ativa = false;

        if (indice_fala >= array_length(falas_saida)) {

            tempo_espera = 0;
            etapa = 6;
        }
    }

    exit;
}


// =====================================
// ETAPA 6 - PAUSA ANTES DA PISCADA
// =====================================

if (etapa == 6) {

    global.crianca_falando = 0;

    tempo_espera += delta_time / 1000000;

    if (tempo_espera >= 0.7) {

        // Cria a piscada sem trocar de room
        piscada_id = instance_create_depth(
            0, 0, -10000,
            obj_piscada
        );

        etapa = 7;
    }

    exit;
}


// =====================================
// ETAPA 7 - CRIANCAS SAEM DA CENA
// =====================================

if (etapa == 7) {

    if (instance_exists(piscada_id)) {

        // Remove as criancas quando a tela escurecer
        if (piscada_id.piscada_tempo >= 10) {

            with (obj_crianca_cutscene) {
                instance_destroy();
            }

            etapa = 8;
        }
    }

    exit;
}


// =====================================
// ETAPA 8 - ESPERA A PISCADA TERMINAR
// =====================================

if (etapa == 8) {

    if (!instance_exists(piscada_id)) {

        tempo_espera = 0;
        etapa = 9;
    }

    exit;
}