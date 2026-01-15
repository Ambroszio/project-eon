/// @description Drag Logic Genérica

// 1. Checagem de Visibilidade (IMPORTANTE)
// Se o filho tiver "is_visible" ou "chat_visible" e for falso, aborta.
if (variable_instance_exists(id, "is_visible") && !is_visible) exit;
if (variable_instance_exists(id, "chat_visible") && !chat_visible) exit;

var _mx = device_mouse_x_to_gui(0);
var _my = device_mouse_y_to_gui(0);
var _click = mouse_check_button_pressed(mb_left);
var _hold = mouse_check_button(mb_left);

// Check Tabs (Se o objeto tiver lógica de abas, não arrasta se clicar nelas)
// Assumindo área de abas no topo (24px)
var _mouse_on_tabs = (_my >= y_pos - 24 && _my <= y_pos);

// 2. Iniciar Drag (Somente se clicar no corpo da janela e não nas abas)
if (_click && !_mouse_on_tabs) {
    if (_mx >= x_pos && _mx <= x_pos + width && _my >= y_pos && _my <= y_pos + height) {
        is_dragging = true;
        drag_offset_x = x_pos - _mx;
        drag_offset_y = y_pos - _my;
    }
}

// 3. Arrastando
if (is_dragging && _hold) {
    x_pos = _mx + drag_offset_x;
    y_pos = _my + drag_offset_y;
    
    // Clamp (Manter dentro da tela)
    var _gw = display_get_gui_width();
    var _gh = display_get_gui_height();
    x_pos = clamp(x_pos, 0, _gw - width);
    y_pos = clamp(y_pos, 0, _gh - height);
    
    // Atualiza coordenadas reais
    x = x_pos;
    y = y_pos;
}

// 4. Soltar
if (!mouse_check_button(mb_left)) {
    if (is_dragging) {
        is_dragging = false;
        // Salvar Posição na Global
        var _name = object_get_name(object_index);
        variable_global_set("ui_pos_" + _name, {x: x, y: y});
    }
}