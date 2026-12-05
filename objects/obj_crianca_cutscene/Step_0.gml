if (!variable_global_exists("crianca_falando")) {
    global.crianca_falando = 0;
}

// Verifica se esta crianca esta falando
var _falando = false;

if (numero_crianca > 0 &&
    global.crianca_falando == numero_crianca &&
    global.caixa_aberta) {

    if (instance_exists(obj_caixa_dialogo)) {

        _falando = obj_caixa_dialogo.letras_visiveis
                   < string_length(global.caixa_texto);
    }
}

// Movimento enquanto as letras aparecem
if (_falando) {

    tempo_fala += 0.25;

    y = y_base - abs(sin(tempo_fala)) * 2;

} else {

    // Retorna suavemente a posicao original
    tempo_fala = 0;
    y = lerp(y, y_base, 0.4);
}