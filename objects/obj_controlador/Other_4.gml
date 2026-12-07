/// Ajusta a superfície ao entrar em cada sala.
var _usa_view = view_enabled && view_visible[0];
var _largura = _usa_view ? view_wport[0] : room_width;
var _altura = _usa_view ? view_hport[0] : room_height;

if (surface_exists(application_surface) && (
    surface_get_width(application_surface) != _largura ||
    surface_get_height(application_surface) != _altura
)) {
    surface_resize(application_surface, _largura, _altura);
}
