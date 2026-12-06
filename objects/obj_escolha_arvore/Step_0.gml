if (mouse_check_button_pressed(mb_left)) {

    var _mx = device_mouse_x_to_gui(0);
    var _my = device_mouse_y_to_gui(0);

    // OPCAO 1 - FALAR E ESPERAR
    if (point_in_rectangle(
        _mx, _my,
        esquerda_x, opcoes_y,
        esquerda_x + opcao_w,
        opcoes_y + opcao_h
    )) {

        global.escolha_arvore = 1;

        instance_destroy();
        exit;
    }

    // OPCAO 2 - TENTAR PEGAR O GATO
    if (point_in_rectangle(
        _mx, _my,
        direita_x, opcoes_y,
        direita_x + opcao_w,
        opcoes_y + opcao_h
    )) {

        global.escolha_arvore = 2;

        instance_destroy();
        exit;
    }
}