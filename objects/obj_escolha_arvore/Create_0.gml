global.escolha_arvore = 0;
global.cutscene_bloqueio = true;

var _w = display_get_gui_width();
var _h = display_get_gui_height();

// Caixa principal

principal_w = _w * 0.65;
principal_h = _h * 0.10;

principal_x = (_w - principal_w) / 2;
principal_y = _h * 0.70;

// Caixas das escolhas

opcao_w = _w * 0.31;
opcao_h = _h * 0.085;

esquerda_x = _w * 0.175;
direita_x = _w * 0.515;

opcoes_y = _h * 0.82;