// --- INPUTS DO MOUSE ---
var _mx = device_mouse_x_to_gui(0);
var _my = device_mouse_y_to_gui(0);
var _click = mouse_check_button_pressed(mb_left);
var _click_r = mouse_check_button_pressed(mb_right);
var _release = mouse_check_button_released(mb_left);

// =========================================================
// 1. CLIQUE (PEGAR O ITEM)
// =========================================================
if (_click || _click_r) {
    
    // --- A. BACKPACK (MOCHILA) ---
    for (var i = 0; i < inv_slots; i++) {
        var _col = i % inv_cols; var _row = i div inv_cols;
        var _sx = inv_ui_x + _col*inv_cell_size; var _sy = inv_ui_y + _row*inv_cell_size;
        
        if (point_in_rectangle(_mx, _my, _sx, _sy, _sx+inv_cell_size, _sy+inv_cell_size)) {
            if (backpack[i] != noone) {
                if (_click) {
                    // SEGURAR ITEM (DRAG)
                    held_slot_data = backpack[i];
                    held_source_array = "backpack";
                    held_source_index = i;
                    backpack[i] = noone; // <--- Remove do slot original AQUI
                } 
                else if (_click_r) {
    // --- QUICK EQUIP (Botão Direito) ---
    var _item_to_equip = backpack[i];
    
    // Busca informações do item no banco de dados
    var _db_info = global.item_db[$ _item_to_equip.item_id];
    
    // Verifica se o item tem um slot de equipamento definido
    if (_db_info != undefined && variable_struct_exists(_db_info, "equip_slot")) {
        
        var _target_index = -1;
        
        // Procura qual slot do equipamento (0 a 7) corresponde ao tipo do item
        for(var k = 0; k < 8; k++) {
            if (equip_ui_pos[k].slot == _db_info.equip_slot) {
                _target_index = k; 
                break;
            }
        }
        
        // Se achou um slot compatível, faz a troca
        if (_target_index != -1) {
             var _currently_equipped = equipment[_target_index]; // O que já está vestido
             
             // 1. Coloca o novo item no corpo
             equipment[_target_index] = _item_to_equip;
             
             // 2. Coloca o item velho (ou nada/noone) na mochila
             backpack[i] = _currently_equipped;
             
             // 3. Atualiza os status do player
             recalculate_stats();
        }
    }
}
            }
        }
    }
    
    // --- B. EQUIPAMENTOS (Se não pegou nada na mochila) ---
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
}

// =========================================================
// 2. SOLTAR (RELEASE) - ONDE O ERRO ESTAVA
// =========================================================
if (_release && held_slot_data != noone) {
    var _dropped_successfully = false; // Variável de controle vital

    // --- A. TENTAR SOLTAR NA MOCHILA ---
    for (var i = 0; i < inv_slots; i++) {
        var _col = i % inv_cols; var _row = i div inv_cols;
        var _sx = inv_ui_x + _col*inv_cell_size; var _sy = inv_ui_y + _row*inv_cell_size;
        
        // Se soltou o mouse em cima de um slot da mochila
        if (point_in_rectangle(_mx, _my, _sx, _sy, _sx+inv_cell_size, _sy+inv_cell_size)) {
            
            var _target_slot = backpack[i];

            // CASO 1: Slot Vazio ou Item Diferente (TROCA SIMPLES)
            if (_target_slot == noone || _target_slot.item_id != held_slot_data.item_id) {
                backpack[i] = held_slot_data; // Coloca o item na nova posição
                
                // Se tinha algo lá (troca), devolve o antigo para a origem
                if (_target_slot != noone) {
                    if (held_source_array == "backpack") backpack[held_source_index] = _target_slot;
                    else if (held_source_array == "equipment") equipment[held_source_index] = _target_slot;
                    // (Loot não aceita troca de volta por segurança)
                }
                
                _dropped_successfully = true; // SUCESSO!
            }
            // CASO 2: Mesmo Item (MERGE / JUNTAR)
            else {
                var _db_item = global.item_db[$ held_slot_data.item_id];
                var _max = (_db_item != undefined) ? _db_item.max_stack : 64;
                var _space = _max - _target_slot.quantity;

                if (_space > 0) {
                    var _add = min(held_slot_data.quantity, _space);
                    backpack[i].quantity += _add;
                    held_slot_data.quantity -= _add;
                }
                
                // Se acabou o item da mão, consideramos sucesso total (não cancela)
                if (held_slot_data.quantity <= 0) {
                    _dropped_successfully = true; 
                } 
                // Se sobrou item na mão (pack cheio), deixamos _dropped_successfully = false
                // Assim ele cai no bloco "Cancelar" abaixo e devolve o resto pra origem.
            }
            
            // Recalcula stats se mexeu em equipamento
            if (held_source_array == "equipment") recalculate_stats();
            
            break; // Para o loop assim que encontrar o slot
        }
    }
    
    // --- B. TENTAR SOLTAR NO EQUIPAMENTO (Se não soltou na mochila) ---
    if (!_dropped_successfully) {
        for (var i = 0; i < 8; i++) {
             var _pos = equip_ui_pos[i];
             if (point_in_rectangle(_mx, _my, _pos.x, _pos.y, _pos.x+inv_cell_size, _pos.y+inv_cell_size)) {
                 var _held_db = global.item_db[$ held_slot_data.item_id];
                 
                 // Verifica se o slot é compatível (ex: Capacete no slot HEAD)
                 if (_held_db != undefined && _held_db.equip_slot == _pos.slot) {
                     var _swap = equipment[i];
                     equipment[i] = held_slot_data;
                     
                     // Se tinha item equipado, manda pro lugar de onde veio o novo
                     if (_swap != noone) {
                         if (held_source_array == "backpack") backpack[held_source_index] = _swap;
                         else equipment[held_source_index] = _swap;
                     }
                     
                     recalculate_stats();
                     _dropped_successfully = true; // SUCESSO!
                 }
                 break;
             }
        }
    }

    // =========================================================
    // 3. CANCELAR / DEVOLVER (Se não soltou em lugar válido)
    // =========================================================
    // Aqui estava o erro: isso rodava mesmo quando dava certo.
    // Agora só roda se _dropped_successfully for falso.
    
    if (!_dropped_successfully) {
        
        if (held_source_array == "backpack") {
            // Se o slot original estiver vazio, devolve direto
            if (backpack[held_source_index] == noone) {
                backpack[held_source_index] = held_slot_data;
            } 
            else {
                // Se o slot original encheu (caso raro de troca bugada), procura outro lugar
                backpack_add(held_slot_data.item_id, held_slot_data.quantity);
            }
        }
        else if (held_source_array == "equipment") {
            equipment[held_source_index] = held_slot_data;
            recalculate_stats();
        }
        else if (held_source_array == "loot" && loot_source != noone) {
             // Devolve para o baú/monstro
            loot_source.container[held_source_index] = held_slot_data;
        }
    }

    // Limpa a "mão" do mouse
    held_slot_data = noone;
}