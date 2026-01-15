/// @function scr_try_craft(_recipe_index)
/// @description Tenta craftar o item baseado no índice da lista visível na UI
function scr_try_craft(_recipe_index) {
    
    // 1. Segurança: Verifica se a UI e a receita existem
    if (!instance_exists(obj_crafting_ui)) return;
    
    var _ui = obj_crafting_ui;
    
    // Verifica se o índice é válido
    if (_recipe_index < 0 || _recipe_index >= array_length(_ui.recipes_to_show)) return;
    
    var _rec = _ui.recipes_to_show[_recipe_index];
    
    // 2. VERIFICAÇÃO DE INGREDIENTES (Check)
    // Antes de remover qualquer coisa, temos que ter certeza que temos TUDO
    for (var i = 0; i < array_length(_rec.ingredients); i++) {
        var _ing = _rec.ingredients[i];
        var _player_has = inventory_count(_ing.item_id); // Usa sua função helper
        
        if (_player_has < _ing.amount) {
            // Falta material!
            show_message("Faltam materiais! Precisa de " + string(_ing.amount) + "x do Item ID " + string(_ing.item_id));
            return; // Aborta o craft
        }
    }
    
    // 3. SUCESSO! REMOVE OS MATERIAIS
    for (var i = 0; i < array_length(_rec.ingredients); i++) {
        var _ing = _rec.ingredients[i];
        inventory_remove(_ing.item_id, _ing.amount); // Usa sua função helper
    }
    
    // 4. ADICIONA O ITEM NOVO
    // Nota: O banco de dados novo usa 'result_id' e 'result_count'
    // inventory_add precisa saber lidar com Object ID ou Numeric ID.
    // Como fizemos o sistema híbrido, vamos converter o ID numérico para Objeto antes de dar
    var _obj_result = get_object_from_id(_rec.result_id);
    
    if (_obj_result != noone) {
        inventory_add(_obj_result, _rec.result_count); // Adiciona ao inventário
    } else {
        show_debug_message("ERRO CRÍTICO: Item de resultado (ID " + string(_rec.result_id) + ") não encontrado no Lookup!");
    }
    
    // 5. DAR XP DE PROFISSÃO
    // Usa o nome da estação (ex: "blacksmithing") para dar XP na skill certa
    if (script_exists(asset_get_index("scr_gain_skill_xp"))) {
        scr_gain_skill_xp(_ui.current_station, 10); // +10 XP (Você pode por xp na receita tbm)
    }
    
    // 6. LOG / FEEDBACK
    // Tenta pegar o nome do item criado para o log
    var _name_created = "Item";
    if (_obj_result != noone) {
        // Truque para ler nome sem instanciar (se for struct) ou cria temp
        var _temp = instance_create_depth(0,0,0, _obj_result);
        _temp.visible = false;
        _name_created = _temp.name;
        var _rarity = _temp.rarity; // Pega raridade para cor
        instance_destroy(_temp);
        
        // Log colorido
        if (script_exists(asset_get_index("log_loot"))) {
            log_loot("Crafted: " + _name_created, _rarity);
        }
    }
    
    show_debug_message("Craft Sucesso: " + _name_created);
}