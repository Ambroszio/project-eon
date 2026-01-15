/// @description Init Draggable & Persistence

// 1. Inicializar Sistema Global de Posições (Se não existir)
if (!variable_global_exists("ui_positions")) {
    global.ui_positions = {};
}

// 2. Variáveis de Dragging
is_dragging = false;
drag_offset_x = 0;
drag_offset_y = 0;

// 3. Carregar Posição Salva (Persistência)
// Usa o nome do objeto como chave (ex: "obj_inventory")
var _key = object_get_name(object_index);

if (variable_struct_exists(global.ui_positions, _key)) {
    var _pos = global.ui_positions[$ _key];
    x = _pos.x;
    y = _pos.y;
}
