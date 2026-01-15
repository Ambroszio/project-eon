/// @description Abrir UI
if (position_meeting(mouse_x, mouse_y, id)) {
    var _player = instance_nearest(x, y, obj_player);
    if (point_distance(x, y, _player.x, _player.y) < 48) {
        
        if (!instance_exists(obj_crafting_ui)) {
    // Cria a UI
    var _ui = instance_create_depth(0, 0, -9999, obj_crafting_ui);
    
    // Passa o tipo da estação para a UI saber quais receitas mostrar
    _ui.current_station = station_type;
    
    // (Opcional) Trava o player se necessário, ou deixa a UI cuidar disso
}
    }
}