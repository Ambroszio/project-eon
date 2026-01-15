/// @description Init Window Variables

// Variáveis de Controle de Drag
is_dragging = false;
drag_offset_x = 0;
drag_offset_y = 0;

// Configurações padrão (Podem ser sobrescritas pelo filho DEPOIS do event_inherited)
width = 300;
height = 200;
x_pos = x; 
y_pos = y;

// Carregar posição salva (Persistência)
var _name = object_get_name(object_index);
if (variable_global_exists("ui_pos_" + _name)) {
    var _pos = variable_global_get("ui_pos_" + _name);
    // Aplica posição
    x = _pos.x; 
    y = _pos.y;
    // Sincroniza variaveis locais
    x_pos = x; 
    y_pos = y;
}