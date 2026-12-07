/// Troca o fundo diurno quando Celeste retorna do resgate.
if (!variable_global_exists("resgate_arvore_concluido") || !global.resgate_arvore_concluido) exit;
if (instance_exists(obj_cutscene_tarde) || instance_exists(obj_cutscene_beco)) exit;

var _fundo = layer_background_get_id(layer_get_id("Background"));
layer_background_sprite(_fundo, spr_ruabeco_pos_resgate);
layer_background_index(_fundo, 0);
layer_background_speed(_fundo, sprite_get_speed(spr_ruabeco_pos_resgate));
