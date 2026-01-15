/// @function log_combat(_text)
function log_combat(_text) {
    if (instance_exists(obj_chat_ui)) {
        obj_chat_ui.add_log(_text, c_red, 2); // 2=COMBAT Channel
    }
}

/// @function log_loot(_item_name, _rarity_id)
/// @param _item_name Nome do item
/// @param _rarity_id Pode ser ID numérico (0-4) ou Cor direta
function log_loot(_item_name, _rarity_id) {
    if (!instance_exists(obj_chat_ui)) return;
    
    var _col = c_white;
    
    // Se for número (ID da raridade do Enum), converte para cor
    if (is_real(_rarity_id) && _rarity_id < 1000) {
        switch (_rarity_id) {
            case 0: _col = c_white; break;  // Common
            case 1: _col = c_lime; break;   // Uncommon
            case 2: _col = c_aqua; break;   // Rare
            case 3: _col = c_purple; break; // Epic
            case 4: _col = c_orange; break; // Legendary
        }
    } else {
        // Se já passou a cor direto (c_red, etc)
        _col = _rarity_id;
    }
    
    obj_chat_ui.add_log("Loot: " + _item_name, _col, 3); // 3=LOOT Channel
}

/// @function log_gather(_text, _color)
function log_gather(_text, _color) {
    if (instance_exists(obj_chat_ui)) {
        // Usa o canal de Loot (3) para coleta também
        obj_chat_ui.add_log("Gathered: " + _text, _color, 3);
    }
}