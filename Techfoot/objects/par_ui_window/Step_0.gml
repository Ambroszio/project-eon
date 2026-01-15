/// @description Drag Logic & Save

var _mx = device_mouse_x_to_gui(0);
var _my = device_mouse_y_to_gui(0);

// 1. Iniciar Drag
if (mouse_check_button_pressed(mb_left)) {
    // Verifica colisão com a própria janela (GUI coords)
    if (position_meeting(_mx, _my, id)) {
        is_dragging = true;
        drag_offset_x = x - _mx;
        drag_offset_y = y - _my;

        // Opcional: Trazer para frente (Depth)
        depth = -9999;
    }
}

// 2. Movendo
if (is_dragging) {
    x = _mx + drag_offset_x;
    y = _my + drag_offset_y;
}

// 3. Soltar & Salvar
if (mouse_check_button_released(mb_left)) {
    if (is_dragging) {
        is_dragging = false;

        // Salvar Posição
        var _key = object_get_name(object_index);
        global.ui_positions[$ _key] = { x: x, y: y };
    }
}
