// Fechar Loot se longe/destruido
if (loot_source != noone) {
    if (!instance_exists(loot_source)) loot_source = noone;
    else if (instance_exists(obj_player) && point_distance(obj_player.x, obj_player.y, loot_source.x, loot_source.y) > 64) loot_source = noone;
}

var _mx = device_mouse_x_to_gui(0);
var _my = device_mouse_y_to_gui(0);
var _click = mouse_check_button_pressed(mb_left);
var _click_r = mouse_check_button_pressed(mb_right);
var _release = mouse_check_button_released(mb_left);

// --- 1. PEGAR ITEM (CLICK) ---
if (_click || _click_r) {
    
    // A. BACKPACK
    for (var i = 0; i < inv_slots; i++) {
        var _col = i % inv_cols; var _row = i div inv_cols;
        var _sx = inv_ui_x + _col*inv_cell_size; var _sy = inv_ui_y + _row*inv_cell_size;
        
        if (point_in_rectangle(_mx, _my, _sx, _sy, _sx+inv_cell_size, _sy+inv_cell_size)) {
            if (backpack[i] != noone) {
                if (_click) {
                    // Drag Start
                    held_slot_data = backpack[i];
                    held_source_array = "backpack";
                    held_source_index = i;
                    backpack[i] = noone;
                } else if (_click_r) {
                    // Quick Equip
                    var _data = backpack[i];
                    var _db = global.item_db[$ _data.item_id];
                    
                    var _target_idx = -1;
                    for(var k=0; k<8; k++) {
                        if (equip_ui_pos[k].slot == _db.equip_slot) {
                            _target_idx = k; break;
                        }
                    }
                    if (_target_idx != -1) {
                         var _equipped = equipment[_target_idx];
                         equipment[_target_idx] = _data;
                         backpack[i] = _equipped;
                         recalculate_stats();
                    }
                }
            }
        }
    }
    
    // B. EQUIPAMENTOS
    if (held_slot_data == noone) {
        for (var i = 0; i < 8; i++) {
            var _pos = equip_ui_pos[i];
            if (point_in_rectangle(_mx, _my, _pos.x, _pos.y, _pos.x+inv_cell_size, _pos.y+inv_cell_size)) {
                if (equipment[i] != noone && _click) {
                    held_slot_data = equipment[i];
                    held_source_array = "equipment";
                    held_source_index = i;
                    equipment[i] = noone;
                    recalculate_stats();
                }
            }
        }
    }
    
    // C. LOOT (CORPO)
    if (held_slot_data == noone && loot_source != noone) {
        var _l_items = loot_source.container;
        for (var i = 0; i < 8; i++) {
             // Grid 4x2
             var _col = i % 4; var _row = i div 4;
             var _sx = loot_ui_x + _col*inv_cell_size; var _sy = loot_ui_y + _row*inv_cell_size;
             
             if (point_in_rectangle(_mx, _my, _sx, _sy, _sx+inv_cell_size, _sy+inv_cell_size)) {
                 if (_l_items[i] != noone) {
                     
                     if (_click_r) {
                        // QUICK LOOT -> MOCHILA
                        var _l_item = _l_items[i];
                        var _rest = inventory_add(_l_item.item_id, _l_item.quantity, "loot");
                        
                        if (_rest == 0) loot_source.container[i] = noone; // Pegou tudo
                        else _l_item.quantity = _rest; // Sobrou
                        
                     } else if (_click) {
                        // Drag Start
                        held_slot_data = _l_items[i];
                        held_source_array = "loot";
                        held_source_index = i;
                        loot_source.container[i] = noone;
                     }
                 }
             }
        }
    }
}

// --- 2. SOLTAR ITEM (RELEASE) ---
if (_release && held_slot_data != noone) {
    var _dropped = false;
    
    // A. DROP NA BACKPACK
    for (var i = 0; i < inv_slots; i++) {
        var _col = i % inv_cols; var _row = i div inv_cols;
        var _sx = inv_ui_x + _col*inv_cell_size; var _sy = inv_ui_y + _row*inv_cell_size;
        
        if (point_in_rectangle(_mx, _my, _sx, _sy, _sx+inv_cell_size, _sy+inv_cell_size)) {
            var _swap = backpack[i];
            backpack[i] = held_slot_data;
            
            // Retorna swap
            if (_swap != noone) {
                if (held_source_array == "backpack") backpack[held_source_index] = _swap;
                else if (held_source_array == "equipment") equipment[held_source_index] = _swap;
                else if (held_source_array == "loot" && loot_source != noone) loot_source.container[held_source_index] = _swap;
            }
            
            _dropped = true;
            if (held_source_array == "equipment") recalculate_stats();
            break;
        }
    }
    
    // B. DROP NO EQUIPAMENTO
    if (!_dropped) {
        for (var i=0; i<8; i++) {
             var _pos = equip_ui_pos[i];
             if (point_in_rectangle(_mx, _my, _pos.x, _pos.y, _pos.x+inv_cell_size, _pos.y+inv_cell_size)) {
                 
                 var _held_db = global.item_db[$ held_slot_data.item_id];
                 
                 // Checa Slot Compatível
                 if (_held_db.equip_slot == _pos.slot) {
                     var _swap = equipment[i];
                     equipment[i] = held_slot_data;
                     
                     if (_swap != noone) {
                         if (held_source_array == "backpack") backpack[held_source_index] = _swap;
                         else equipment[held_source_index] = _swap;
                         // Nao permite swap equipamento -> loot por segurança
                     }
                     
                     _dropped = true;
                     recalculate_stats();
                 }
                 break;
             }
        }
    }

    // C. CANCELAR (Devolve pra origem)
    if (!_dropped) {
        if (held_source_array == "backpack") backpack[held_source_index] = held_slot_data;
        else if (held_source_array == "equipment") {
            equipment[held_source_index] = held_slot_data;
            recalculate_stats();
        }
        else if (held_source_array == "loot" && loot_source != noone) {
            loot_source.container[held_source_index] = held_slot_data;
        }
    }
    
    held_slot_data = noone;
}