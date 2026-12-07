if (scr_pausa_ativa(true)) exit;

if (global.caixa_aberta) exit;


if (global.caixa_aberta) {
    global.caixa_aberta = false;
} else {
    var _dist = point_distance(x, y, obj_jogador.x, obj_jogador.y);

    if (_dist <= 120) {
        global.caixa_aberta = true;
        global.caixa_texto = "Acho que a mamãe está ocupada...";

        // Libera o livro no corredor
        global.livro_liberado = true;
    } else {
        show_debug_message("Preciso chegar mais perto!");
    }
}
