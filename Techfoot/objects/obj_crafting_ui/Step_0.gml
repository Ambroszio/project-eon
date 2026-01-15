/// @description Inputs & Craft Logic

// Fechar (ESC)
if (keyboard_check_pressed(vk_escape)) {
    instance_destroy();
    if (instance_exists(obj_player)) obj_player.state = "IDLE";
    exit;
}

// Lógica de Crafting (Barra enchendo)
if (is_crafting && selected_recipe_idx != -1) {
    // AQUI ESTÁ A DEFINIÇÃO: _rec
    var _rec = filtered_recipes[selected_recipe_idx]; 
    craft_progress++;
    
    if (craft_progress >= _rec.craft_time) {
        // FINISH!
        
        // 1. Consume Ingredientes
        for(var k=0; k<array_length(_rec.ingredients); k++) {
            var _ing = _rec.ingredients[k];
            obj_inventory.inventory_remove(_ing.id, _ing.qty);
        }
        
        // 2. Adicionar Item Criado 
        // Use .result_count, pois foi esse o nome que definimos acima na struct
        obj_inventory.inventory_add(_rec.result_item_id, _rec.result_count, "none");

        // [XP HOOK]
        var _skill = "general";
        if (current_station == "anvil") _skill = "blacksmithing";
        else if (current_station == "alchemy_table") _skill = "alchemy";

        scr_gain_skill_xp("craft", _skill, 10); // +10 XP

        // [LOG WITH RARITY]
        var _res_item = global.item_db[$ _rec.result_item_id];
        
        // Get Rarity Color
        var _rarity_color = c_white;
        if (variable_struct_exists(_res_item, "rarity")) {
            switch(_res_item.rarity) {
                case "common": _rarity_color = c_white; break;
                case "uncommon": _rarity_color = c_lime; break;
                case "rare": _rarity_color = c_aqua; break;
                case "epic": _rarity_color = c_fuchsia; break;
                case "legendary": _rarity_color = c_orange; break;
            }
        }

        log_loot("Crafted: " + _res_item.name, _rarity_color);

        // RESETAR PROCESSO
        is_crafting = false;
        craft_progress = 0;
    }
}
