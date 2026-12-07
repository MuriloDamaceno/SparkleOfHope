/// OBJ_CUTSCENE_ARVORE - STEP

// Enquadra a sala usando o mesmo fator nos dois eixos da tela.
var _janela_w = window_get_width();
var _janela_h = window_get_height();
if (surface_exists(application_surface) && _janela_w > 0 && _janela_h > 0) {
    var _superficie_w = surface_get_width(application_surface);
    var _superficie_h = surface_get_height(application_surface);
    var _escala = min(_janela_w / room_width, _janela_h / room_height);

    view_wport[0] = round(room_width * _escala * _superficie_w / _janela_w);
    view_hport[0] = round(room_height * _escala * _superficie_h / _janela_h);
    view_xport[0] = floor((_superficie_w - view_wport[0]) / 2);
    view_yport[0] = floor((_superficie_h - view_hport[0]) / 2);
}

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

// =====================================
// ETAPA 9 - CELESTE CAMINHA ATE O GATO
// =====================================

if (etapa == 9) {

    var _celeste = instance_find(obj_celeste_cutscene, 0);
    var _gato = instance_find(obj_gato_cutscene, 0);

    if (_celeste == noone || _gato == noone) exit;

    // Posicao onde Celeste deve parar
    var _destino_x = (_gato.bbox_left + _gato.bbox_right) / 2;
    var _destino_y = _gato.y + 100;

    // Velocidade da caminhada
    var _velocidade = 0.6;

    var _distancia = point_distance(
        _celeste.x,
        _celeste.y,
        _destino_x,
        _destino_y
    );

    if (_distancia > _velocidade) {

        var _direcao = point_direction(
            _celeste.x,
            _celeste.y,
            _destino_x,
            _destino_y
        );

        _celeste.x += lengthdir_x(_velocidade, _direcao);
        _celeste.y += lengthdir_y(_velocidade, _direcao);

        _celeste.sprite_index = spr_costas;
        _celeste.image_speed = 0.12;

    } else {

        // Celeste chegou ao destino
        _celeste.x = _destino_x;
        _celeste.y = _destino_y;

        _celeste.image_speed = 0;
        _celeste.image_index = 0;

        tempo_espera = 0;
        etapa = 10;
    }

    exit;
}

// =====================================
// ETAPA 10 - CELESTE VIRA DE LADO
// =====================================

if (etapa == 10) {

    tempo_espera += delta_time / 1000000;

    if (tempo_espera >= 0.4) {

        var _celeste = instance_find(obj_celeste_cutscene, 0);

        _celeste.sprite_index = spr_perfil;
        _celeste.image_speed = 0;
        _celeste.image_index = 0;

        tempo_espera = 0;
        etapa = 11;
    }

    exit;
}


// =====================================
// ETAPA 11 - CELESTE VIRA DE FRENTE
// =====================================

if (etapa == 11) {

    tempo_espera += delta_time / 1000000;

    if (tempo_espera >= 0.3) {

        var _celeste = instance_find(obj_celeste_cutscene, 0);

        _celeste.sprite_index = spr_frente;
        _celeste.image_speed = 0;
        _celeste.image_index = 0;

        tempo_espera = 0;
        etapa = 12;
    }

    exit;
}


// =====================================
// ETAPA 12 - CELESTE ESTENDE OS BRACOS
// =====================================

if (etapa == 12) {

    tempo_espera += delta_time / 1000000;

    if (tempo_espera >= 0.6) {

        var _celeste = instance_find(obj_celeste_cutscene, 0);

        var _centro_bracos = (sprite_get_bbox_left(spr_celeste_bracos)
            + sprite_get_bbox_right(spr_celeste_bracos)) / 2;
        _celeste.x += (sprite_get_xoffset(spr_celeste_bracos) - _centro_bracos)
            * _celeste.image_xscale;
        _celeste.sprite_index = spr_celeste_bracos;
        _celeste.image_speed = 0;
        _celeste.image_index = 0;

        tempo_espera = 0;
        etapa = 13;
    }

    exit;
}

// =====================================
// ETAPA 13 - CELESTE CONVERSA COM O GATO
// =====================================

if (etapa == 13) {

    tempo_espera += delta_time / 1000000;

    if (tempo_espera >= 0.8) {

        indice_fala = 0;
        fala_ativa = false;

        etapa = 14;
    }

    exit;
}


// =====================================
// ETAPA 14 - DIALOGOS DE APROXIMACAO
// =====================================

if (etapa == 14) {

    if (!fala_ativa) {

        if (!instance_exists(obj_caixa_dialogo)) {

            instance_create_depth(
                0, 0, -1000,
                obj_caixa_dialogo
            );
        }

        global.caixa_texto = falas_gato[indice_fala];
        global.caixa_aberta = true;

        fala_ativa = true;

    } else if (!global.caixa_aberta) {

        indice_fala++;
        fala_ativa = false;

        if (indice_fala >= array_length(falas_gato)) {

            indice_fala = 0;
            tempo_espera = 0;
            etapa = 15;
        }
    }

    exit;
}

// =====================================
// ETAPA 15 - ABRE AS ESCOLHAS
// =====================================

if (etapa == 15) {

    if (mouse_check_button(mb_left)) exit;

    if (!instance_exists(obj_escolha_arvore)) {

        instance_create_depth(
            0, 0, -2000,
            obj_escolha_arvore
        );
    }

    etapa = 16;
    exit;
}


// =====================================
// ETAPA 16 - AGUARDA A ESCOLHA
// =====================================

if (etapa == 16) {

    if (global.escolha_arvore != 0) {

        tempo_espera = 0;
        etapa = 17;
    }

    exit;
}

// =====================================
// ETAPA 17 - REACAO A ESCOLHA
// =====================================

if (etapa == 17) {

    var _gato = instance_find(obj_gato_cutscene, 0);

    if (_gato == noone) exit;

    if (global.escolha_arvore == 1) {

        global.caixa_texto =
            "Celeste: Tudo bem... Não precisa ter medo. Eu vou esperar.";

    } else {

        // O gato fica mais assustado
        _gato.intensidade_tremor = 0.9;

        global.caixa_texto =
            "Celeste: Opa! Desculpa, pequenininho... Não queria te assustar.";
    }

    if (!instance_exists(obj_caixa_dialogo)) {

        instance_create_depth(
            0, 0, -1000,
            obj_caixa_dialogo
        );
    }

    global.caixa_aberta = true;

    tempo_espera = 0;
    etapa = 18;

    exit;
}


// =====================================
// ETAPA 18 - GATINHO VAI SE ACALMANDO
// =====================================

if (etapa == 18) {

    var _gato = instance_find(obj_gato_cutscene, 0);

    if (_gato == noone) exit;

    if (global.escolha_arvore == 1) {

        // Diminui o tremor suavemente
        _gato.intensidade_tremor = max(
            0,
            _gato.intensidade_tremor - 0.003
        );
    }

    // Espera o dialogo terminar
    if (global.caixa_aberta) exit;

    // Acalma o gato gradualmente
    _gato.intensidade_tremor = max(
        0,
        _gato.intensidade_tremor - 0.006
    );

    if (_gato.intensidade_tremor <= 0) {

        _gato.tremendo = false;

        tempo_espera = 0;
        etapa = 19;
    }

    exit;
}

// =====================================
// ETAPA 19 - PAUSA ANTES DO RESGATE
// =====================================

if (etapa == 19) {

    tempo_espera += delta_time / 1000000;

    if (tempo_espera >= 0.6) {

        indice_fala = 0;
        fala_ativa = false;

        etapa = 20;
    }

    exit;
}


// =====================================
// ETAPA 20 - DIALOGOS DO RESGATE
// =====================================

if (etapa == 20) {

    if (!fala_ativa) {

        if (!instance_exists(obj_caixa_dialogo)) {

            instance_create_depth(
                0, 0, -1000,
                obj_caixa_dialogo
            );
        }

        global.caixa_texto = falas_resgate[indice_fala];
        global.caixa_aberta = true;

        fala_ativa = true;

    } else if (!global.caixa_aberta) {

        indice_fala++;
        fala_ativa = false;

        if (indice_fala >= array_length(falas_resgate)) {

            tempo_espera = 0;
            etapa = 21;
        }
    }

    exit;
}

// =====================================
// ETAPA 21 - PREPARA A QUEDA DO GATO
// =====================================

if (etapa == 21) {

    tempo_espera += delta_time / 1000000;

    if (tempo_espera >= 0.5) {

        var _gato = instance_find(obj_gato_cutscene, 0);

        if (_gato == noone) exit;

        _gato.sprite_index = spr_gato_caindo;
		 _gato.image_speed = 0;
        _gato.image_index = 0; 
		
		audio_play_sound(
		 snd_gato_caindo,
		 1,
		 false,
		 global.volume_sfx
);
      

        _gato.tremendo = false;

        velocidade_queda = 0.2;

        etapa = 22;
    }

    exit;
}


// =====================================
// ETAPA 22 - GATO CAI NOS BRACOS
// =====================================

if (etapa == 22) {

    var _gato = instance_find(obj_gato_cutscene, 0);
    var _celeste = instance_find(obj_celeste_cutscene, 0);

    if (_gato == noone || _celeste == noone) exit;

    // Altura dos bracos da Celeste
    var _destino_y = _celeste.y - 35;

    // Aceleracao da queda
    velocidade_queda += 0.08;

    velocidade_queda = min(velocidade_queda, 2.5);

    // Movimento do gatinho
    _gato.y += velocidade_queda;

    // Gatinho chegou aos bracos
    if (_gato.y >= _destino_y) {

        with (_gato) {
            instance_destroy();
        }

        _celeste.sprite_index = spr_celeste_gato_colo;
        _celeste.image_speed = 0;
        _celeste.image_index = 0;

        tempo_espera = 0;
        etapa = 23;
    }

    exit;
}

// =====================================
// ETAPA 23 - PAUSA APOS O RESGATE
// =====================================

if (etapa == 23) {

    tempo_espera += delta_time / 1000000;

    if (tempo_espera >= 1) {

        indice_fala = 0;
        fala_ativa = false;

        etapa = 24;
    }

    exit;
}


// =====================================
// ETAPA 24 - DIALOGOS COM O GATO NO COLO
// =====================================

if (etapa == 24) {

    if (!fala_ativa) {

        if (!instance_exists(obj_caixa_dialogo)) {

            instance_create_depth(
                0, 0, -1000,
                obj_caixa_dialogo
            );
        }

        global.caixa_texto =
            falas_despedida_gato[indice_fala];

        global.caixa_aberta = true;
        fala_ativa = true;

    } else if (!global.caixa_aberta) {

        indice_fala++;
        fala_ativa = false;

        if (indice_fala >= array_length(falas_despedida_gato)) {

            tempo_espera = 0;
            etapa = 25;
        }
    }

    exit;
}

// =====================================
// ETAPA 25 - CELESTE SOLTA O GATINHO
// =====================================

if (etapa == 25) {

    tempo_espera += delta_time / 1000000;

    if (tempo_espera >= 0.6) {

        var _celeste = instance_find(obj_celeste_cutscene, 0);

        if (_celeste == noone) exit;

        // Celeste volta a pose normal
        _celeste.sprite_index = spr_frente;
        _celeste.image_speed = 0;
        _celeste.image_index = 0;

        // Cria o gatinho perto dela
        gato_livre = instance_create_depth(
            _celeste.x + 15,
            _celeste.y + 3,
            _celeste.depth - 1,
            obj_gato_cutscene
        );

        gato_livre.sprite_index = spr_gato_andando;
		gato_livre.image_xscale = 0.5;
		gato_livre.image_yscale = 0.5;
        gato_livre.tremendo = false;
        gato_livre.image_speed = 0;
        gato_livre.image_index = 0;

        tempo_espera = 0;
        etapa = 26;
    }

    exit;
}


// =====================================
// ETAPA 26 - GATO SE PREPARA PARA SAIR
// =====================================

if (etapa == 26) {

    tempo_espera += delta_time / 1000000;

    if (tempo_espera >= 0.7) {

        var _celeste = instance_find(obj_celeste_cutscene, 0);

        if (_celeste == noone) exit;

        // Celeste olha para a direita
        _celeste.sprite_index = spr_perfil;
        _celeste.image_xscale = 1;
        _celeste.image_speed = 0;
        _celeste.image_index = 0;

        etapa = 27;
    }

    exit;
}


// =====================================
// ETAPA 27 - GATINHO VAI EMBORA
// =====================================

if (etapa == 27) {

    if (!instance_exists(gato_livre)) exit;

    // Caminhada do gato
    gato_livre.x += 0.8;
    gato_livre.image_speed = 0.15;

    // Espera sair completamente da tela
    if (gato_livre.bbox_left > room_width) {

        with (gato_livre) {
            instance_destroy();
        }

        tempo_espera = 0;
        etapa = 28;
    }

    exit;
}

// =====================================
// ETAPA 28 - CELESTE OBSERVA O GATO SAIR
// =====================================

if (etapa == 28) {

    tempo_espera += delta_time / 1000000;

    if (tempo_espera >= 1) {

        var _celeste = instance_find(obj_celeste_cutscene, 0);

        if (_celeste == noone) exit;

        // Celeste vira de frente
        _celeste.sprite_index = spr_frente;
        _celeste.image_speed = 0;
        _celeste.image_index = 0;

        indice_fala = 0;
        fala_ativa = false;

        etapa = 29;
    }

    exit;
}


// =====================================
// ETAPA 29 - DIALOGOS FINAIS
// =====================================

if (etapa == 29) {

    if (!fala_ativa) {

        if (!instance_exists(obj_caixa_dialogo)) {

            instance_create_depth(
                0, 0, -1000,
                obj_caixa_dialogo
            );
        }

        global.caixa_texto =
            falas_final_arvore[indice_fala];

        global.caixa_aberta = true;
        fala_ativa = true;

    } else if (!global.caixa_aberta) {

        indice_fala++;
        fala_ativa = false;

        if (indice_fala >= array_length(falas_final_arvore)) {

            tempo_espera = 0;
            etapa = 30;
        }
    }

    exit;
}


// =====================================
// ETAPA 30 - RETORNO PARA A RUA
// =====================================

if (etapa == 30) {

    tempo_espera += delta_time / 1000000;

    if (tempo_espera >= 0.5) {

        // Impede que a cutscene aconteca novamente
        global.cutscene_arvore_feita = true;

        // Retorna ao local onde Celeste estava
        global.spawn_room = rua_beco;
        global.spawn_x = global.arvore_retorno_x;
        global.spawn_y = global.arvore_retorno_y;

        global.caixa_aberta = false;
        global.caixa_texto = "";

        global.indo_para_porta = false;
        global.porta_alvo = noone;

        // Cria a piscada
        var _piscada = instance_create_depth(
            0, 0, -10000,
            obj_piscada
        );

        _piscada.room_destino = rua_beco;

        etapa = 31;
    }

    exit;
}