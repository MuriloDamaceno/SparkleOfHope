imagem_machucado = noone;

var _bichinho = instance_find(obj_bichinho, 0);

if (_bichinho != noone) {

    if (_bichinho.animal == 1) {
        imagem_machucado = spr_gato_machucado;
    }
    else if (_bichinho.animal == 2) {
        imagem_machucado = spr_cachorro_machucado;
    }
}