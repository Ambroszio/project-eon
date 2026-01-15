/// @description Logic & Progress

// Fechar (ESC)
if (keyboard_check_pressed(vk_escape)) {
    instance_destroy();
    // if (instance_exists(obj_player)) obj_player.state = "IDLE"; // Opcional
    exit;
}

// --- LÓGICA DE CRAFTING ---
if (is_crafting && selected_recipe_idx != -1) {
    
    // Pega a receita baseada no índice da lista filtrada
    // (Usamos recipes_to_show, que é o nome padronizado)
    var _rec = recipes_to_show[selected_recipe_idx]; 
    
    // Aumenta progresso
    craft_progress++;
    
    // Se acabou o tempo
    if (craft_progress >= (variable_struct_exists(_rec, "craft_time") ? _rec.craft_time : 90)) {
        
        // --- 1. VERIFICAÇÃO FINAL (Segurança) ---
        // Verifica se ainda tem os itens antes de consumir (caso o player tenha jogado fora durante o craft)
        var _has_mats = true;
        for(var k=0; k < array_length(_rec.ingredients); k++) {
            var _ing = _rec.ingredients[k];
            // Usa função global nova
            if (inventory_count(_ing.item_id) < _ing.amount) { 
                _has_mats = false; 
                break; 
            }
        }
        
        if (_has_mats) {
            // --- 2. CONSUMIR INGREDIENTES ---
            for(var k=0; k < array_length(_rec.ingredients); k++) {
                var _ing = _rec.ingredients[k];
                // Usa função global nova
                inventory_remove(_ing.item_id, _ing.amount);
            }
            
            // --- 3. ADICIONAR ITEM CRIADO ---
            // Usa função global nova (que chama o backpack_add)
            inventory_add(_rec.result_id, _rec.result_count);

            // [LOG / DEBUG]
            var _db_item = global.item_db[$ _rec.result_id];
            if (_db_item != undefined) {
                show_debug_message("Crafted: " + _db_item.name);
                // log_loot("Crafted: " + _db_item.name, _db_item.rarity); // Se tiver script de log
            }
            
            // [XP SYSTEM - Opcional]
            // scr_gain_skill_xp(...);
            
        } else {
            show_debug_message("Craft falhou: Ingredientes sumiram.");
        }

        // --- 4. RESETAR ---
        is_crafting = false;
        craft_progress = 0;
        selected_recipe_idx = -1;
    }
}