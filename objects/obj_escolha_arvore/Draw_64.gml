draw_set_color(c_white);
draw_set_alpha(1);

// Caixa principal
draw_sprite_stretched(
    spr_caixa_dialogo, 0,
    principal_x, principal_y,
    principal_w, principal_h
);

// Caixa esquerda
draw_sprite_stretched(
    spr_caixa_dialogo, 0,
    esquerda_x, opcoes_y,
    opcao_w, opcao_h
);

// Caixa direita
draw_sprite_stretched(
    spr_caixa_dialogo, 0,
    direita_x, opcoes_y,
    opcao_w, opcao_h
);

// Configuracao dos textos
draw_set_font(fnt_dialogo);
draw_set_color(c_black);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);

var _escala = max(
    0.5,
    display_get_gui_height() / 550
);

// Pergunta principal
draw_text_transformed(
    principal_x + principal_w / 2,
    principal_y + principal_h / 2,
    "Como acalmar o gatinho?",
    _escala, _escala, 0
);

// Primeira escolha
draw_text_transformed(
    esquerda_x + opcao_w / 2,
    opcoes_y + opcao_h / 2,
    "Falar baixinho e esperar",
    _escala, _escala, 0
);

// Segunda escolha
draw_text_transformed(
    direita_x + opcao_w / 2,
    opcoes_y + opcao_h / 2,
    "Tentar pegar o gato",
    _escala, _escala, 0
);

// Restaura as configuracoes
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_color(c_white);
draw_set_alpha(1);
draw_set_font(-1);