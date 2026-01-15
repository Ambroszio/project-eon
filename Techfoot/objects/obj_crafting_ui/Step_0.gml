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
        // CORREÇÃO: Usar _rec em vez de _recipe
        // Use .result_count, pois foi esse o nome que definimos acima na struct
        obj_inventory.inventory_add(_rec.result_item_id, _rec.result_count, "none");

        // [XP HOOK]
        var _skill = "general";
        if (current_station == "anvil") _skill = "blacksmithing";
        else if (current_station == "alchemy_table") _skill = "alchemy";

        scr_gain_skill_xp("craft", _skill, 10); // +10 XP

        // [LOG]
        // CORREÇÃO: Usar _rec aqui também
        var _res_item = global.item_db[$ _rec.result_item_id];
        log_loot("Crafted: " + _res_item.name, _res_item.rarity);
        
        // RESETAR PROCESSO (Importante para não craftar infinito num loop)
        is_crafting = false;
        craft_progress = 0;
    }
}