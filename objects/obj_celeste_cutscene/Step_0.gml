if (etapa == 0) {

    sprite_index = spr_costas;
    image_speed = 0.12;

    // Caminha para cima
    y = max(destino_y, y - velocidade);

    // Chegou ao destino
    if (y <= destino_y) {

        y = destino_y +8;
        image_speed = 0;
        image_index = 0;

        etapa = 1;
    }
}