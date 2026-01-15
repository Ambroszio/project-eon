// Layout
inv_cols = 4;
inv_rows = 5;
inv_slots = 20;
inv_cell_size = 40;
inv_ui_x = display_get_gui_width() - (inv_cols * inv_cell_size) - 20;
inv_ui_y = 200;

// Janela de Loot
loot_source = noone;
loot_ui_x = inv_ui_x;
loot_ui_y = inv_ui_y + (inv_rows * inv_cell_size) + 20;

// --- DADOS DO INVENTÁRIO ---
// Cada slot agora guarda: { item_id: int, quantity: int } OU noone
backpack = array_create(inv_slots, noone);

// --- DADOS DO EQUIPAMENTO ---
equipment = array_create(8, noone); 

// Mapeamento Visual dos Slots
var _cx = inv_ui_x + 80; var _ty = 20;
equip_ui_pos = [
    {x: _cx, y: _ty, slot: EQUIP_SLOT.HEAD},            
    {x: _cx + 50, y: _ty + 10, slot: EQUIP_SLOT.NECK},  
    {x: _cx - 50, y: _ty + 50, slot: EQUIP_SLOT.MAIN_HAND},  
    {x: _cx, y: _ty + 50, slot: EQUIP_SLOT.BODY},        
    {x: _cx + 50, y: _ty + 50, slot: EQUIP_SLOT.OFF_HAND},  
    {x: _cx, y: _ty + 95, slot: EQUIP_SLOT.LEGS},         
    {x: _cx, y: _ty + 140, slot: EQUIP_SLOT.FEET},       
    {x: _cx - 50, y: _ty + 95, slot: EQUIP_SLOT.FINGER}     
];

// Drag Globals
held_slot_data = noone;
held_source_array = ""; // "backpack", "equipment", "loot"
held_source_index = -1;

// --- MÉTODOS ---

// Função Inteligente de Adicionar (Com Log)
backpack_add = function(_item_id, _amount, _log_type = "") { // _log_type: "loot", "gather"
    // 1. Validar Item
    if (!variable_struct_exists(global.item_db, _item_id)) return _amount;
    
    var _db_item = global.item_db[$ _item_id];
    var _left = _amount;
    
    // (Lógica de Stack igual ao anterior...)
    // 2. Passagem 1: Stacking
    if (_db_item.max_stack > 1) {
        for (var i = 0; i < inv_slots; i++) {
            var _slot = backpack[i];
            if (_slot != noone && _slot.item_id == _item_id) {
                var _space = _db_item.max_stack - _slot.quantity;
                if (_space > 0) {
                    var _add = min(_left, _space);
                    _slot.quantity += _add;
                    _left -= _add;
                    if (_left <= 0) break;
                }
            }
        }
    }
    
    // 3. Passagem 2: Empty Slots
    if (_left > 0) {
        for (var i = 0; i < inv_slots; i++) {
            if (backpack[i] == noone) {
                var _qty_to_add = min(_left, _db_item.max_stack);
                backpack[i] = { item_id: _item_id, quantity: _qty_to_add };
                _left -= _qty_to_add;
                if (_left <= 0) break;
            }
        }
    }
    
    // --- LOGICA DE LOG (NOVO) ---
    // Se guardou pelo menos 1 ( _left < _amount )
    if (_left < _amount) {
        var _qtd_added = _amount - _left;
        var _txt_item = string(_qtd_added) + "x " + _db_item.name;
        
        if (_log_type == "loot") {
            log_loot(_txt_item, _db_item.rarity);
        } else if (_log_type == "gather") {
            log_gather(_txt_item, _db_item.rarity);
        }
    }
    
    return _left;
};

recalculate_stats = function() {
    if (!instance_exists(obj_player)) return;
    
    var _atk = 0;
    var _def = 0;
    
    for (var i = 0; i < 8; i++) {
        var _slot_data = equipment[i];
        if (_slot_data != noone) {
            var _db_item = global.item_db[$ _slot_data.item_id];
            if (_db_item.stats != undefined) {
                if (variable_struct_exists(_db_item.stats, "attack")) _atk += _db_item.stats.attack;
                if (variable_struct_exists(_db_item.stats, "defense")) _def += _db_item.stats.defense;
            }
        }
    }
    obj_player.final_attack = obj_player.base_attack + _atk;
    obj_player.defense = _def;
};

// --- MÉTODOS DE CRAFTING ---

// Conta quantos itens desse ID temos na mochila
inventory_count = function(_item_id) {
    var _count = 0;
    for (var i = 0; i < inv_slots; i++) {
        if (backpack[i] != noone && backpack[i].item_id == _item_id) {
            _count += backpack[i].quantity;
        }
    }
    return _count;
};

// Verifica se tem 1 slot livre
inventory_has_space = function() {
    for (var i = 0; i < inv_slots; i++) {
        if (backpack[i] == noone) return true;
    }
    return false;
};

// Remove quantidade X de um item (Consumir Ingredientes)
inventory_remove = function(_item_id, _amount) {
    var _left_to_remove = _amount;
    
    // Varre mochila
    for (var i = 0; i < inv_slots; i++) {
        if (backpack[i] != noone && backpack[i].item_id == _item_id) {
            if (backpack[i].quantity > _left_to_remove) {
                // Remove parcial
                backpack[i].quantity -= _left_to_remove;
                _left_to_remove = 0;
                break;
            } else {
                // Remove tudo do slot
                _left_to_remove -= backpack[i].quantity;
                backpack[i] = noone;
            }
            if (_left_to_remove <= 0) break;
        }
    }
    return (_left_to_remove <= 0);
};

// --- FIM MÉTODOS CRAFTING ---

//// --- TESTE INICIAL ---
backpack_add(30003, 1);  // Lendaria
backpack_add(30000, 50); // Gold
backpack_add(30000, 60); // Gold Stack