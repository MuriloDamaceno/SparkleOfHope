var _tremor_x = 0;
var _tremor_y = 0;

if (tremendo) {

    _tremor_x = random_range(
        -intensidade_tremor,
        intensidade_tremor
    );

    _tremor_y = random_range(
        -intensidade_tremor,
        intensidade_tremor
    );
}

// Desenha o gato tremendo
draw_sprite_ext(
    sprite_index,
    image_index,
    x + _tremor_x,
    y + _tremor_y,
    image_xscale,
    image_yscale,
    image_angle,
    image_blend,
    image_alpha
);