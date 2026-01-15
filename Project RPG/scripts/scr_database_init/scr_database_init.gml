
/// @function init_databases()
/// @description Inicializa todos os bancos de dados do jogo e consolida em global.item_db
function init_databases() {
    show_debug_message("Inicializando Bancos de Dados...");

    // 1. DADOS DE INIMIGOS (Copiado de db_enemies.gml)
    global.enemy_db = {
        slime: { name: "Slime", max_hp: 40, ai_type: "MELEE", loot_table: [ { item_id: 30011, min: 1, max: 5, chance: 1.0 }, { item_id: 40001, min: 1, max: 2, chance: 0.4 } ] },
        goblin: { name: "Goblin", max_hp: 80, ai_type: "MELEE", loot_table: [ { item_id: 30011, min: 5, max: 15, chance: 1.0 }, { item_id: 40002, min: 1, max: 2, chance: 0.3 } ] },
        bandit: { name: "Bandit", max_hp: 120, ai_type: "RANGED", loot_table: [ { item_id: 30011, min: 10, max: 30, chance: 1.0 }, { item_id: 20011, min: 1, max: 1, chance: 0.15 } ] },
        orc_warrior: { name: "Orc Warrior", max_hp: 200, ai_type: "MELEE", loot_table: [ { item_id: 30011, min: 5, max: 20, chance: 1.0 }, { item_id: 30001, min: 1, max: 1, chance: 0.2 } ] }
    };

    // 2. DADOS DE EQUIPAMENTO (Copiado de db_equipment.gml)
    // Adicionei equip_slot mapping baseado no type para compatibilidade com obj_inventory
    global.equipment_db = {
        // MANTLES
        10001: { name: "Novice Cape", type: "MANTLE", rarity: 1, equip_slot: "BODY", defense: 2, weight:3, sprite: spr_unknown_item },
        10002: { name: "Magic Cloak", type: "MANTLE", rarity: 2, equip_slot: "BODY", defense: 5, weight:3, sprite: spr_unknown_item },
        10003: { name: "Magic Robe", type: "MANTLE", rarity: 3, equip_slot: "BODY", defense: 9, weight:3, sprite: spr_unknown_item },
        // LEATHER
        10011: { name: "Leather Armor", type: "LEATHER", rarity: 1, equip_slot: "BODY", defense: 4, weight:5, sprite: spr_unknown_item },
        10012: { name: "Hardened Leather Armor", type: "LEATHER", rarity: 2, equip_slot: "BODY", defense: 7, weight:5, sprite: spr_unknown_item },
        10013: { name: "Shadow Leather Armor", type: "LEATHER", rarity: 3, equip_slot: "BODY", defense: 11, weight:5, sprite: spr_unknown_item },
        // HEAVY
        10021: { name: "Iron Armor", type: "HEAVY", rarity: 1, equip_slot: "BODY", defense: 6, weight:7, sprite: spr_unknown_item },
        10022: { name: "Steel Armor", type: "HEAVY", rarity: 2, equip_slot: "BODY", defense: 10, weight:8, sprite: spr_unknown_item },
        10023: { name: "Dragon Plate Armor", type: "HEAVY", rarity: 3, equip_slot: "BODY", defense: 16, weight:10, sprite: spr_unknown_item }
    };

    // 3. DADOS DE ARMAS (Copiado de db_weapons.gml)
    global.weapon_db = {
        // STAFF
        20001: { name: "Old Wooden Staff", type: "STAFF", rarity: 1, equip_slot: "MAIN_HAND", damage: 4, weight:2, sprite: spr_unknown_item },
        20002: { name: "Wooden Staff", type: "STAFF", rarity: 2, equip_slot: "MAIN_HAND", damage: 7, weight:3, sprite: spr_unknown_item },
        20003: { name: "Red Wooden Staff", type: "STAFF", rarity: 3, equip_slot: "MAIN_HAND", damage: 11, weight:3, sprite: spr_unknown_item },
        // BOW
        20011: { name: "Novice Bow", type: "BOW", rarity: 1, equip_slot: "MAIN_HAND", damage: 5, weight:5, sprite: spr_unknown_item },
        20012: { name: "Hunter Bow", type: "BOW", rarity: 2, equip_slot: "MAIN_HAND", damage: 8, weight:5, sprite: spr_unknown_item },
        20013: { name: "Elven Bow", type: "BOW", rarity: 3, equip_slot: "MAIN_HAND", damage: 12, weight:5, sprite: spr_unknown_item },
        // SWORD
        30001: { name: "Orc Sword", type: "SWORD", rarity: 1, equip_slot: "MAIN_HAND", damage: 6, weight:5, sprite: spr_unknown_item },
        30002: { name: "Steel Sword", type: "SWORD", rarity: 2, equip_slot: "MAIN_HAND", damage: 10, weight:5, sprite: spr_unknown_item },
        30003: { name: "Legendary Blade", type: "SWORD", rarity: 3, equip_slot: "MAIN_HAND", damage: 15, weight:7, sprite: spr_unknown_item }
    };

    // 3.1 ITENS DE MATERIAIS (Faltou no arquivo original, criando placeholders para evitar crash)
    // IDs vistos nas receitas: 40001, 40002
    global.material_db = {
        40001: { name: "Wood", type: "MATERIAL", rarity: 1, stackable: true, max_stack: 64, sprite: spr_unknown_item },
        40002: { name: "Iron Ingot", type: "MATERIAL", rarity: 2, stackable: true, max_stack: 64, sprite: spr_unknown_item }
    };

    // 4. RECEITAS (Copiado de db_recipes.gml)
    global.recipe_db = {
        10001: { result_item: 10001, materials: [ { item_id: 40001, qty: 2 } ] },
        20001: { result_item: 20001, materials: [ { item_id: 40001, qty: 2 } ] },
        30001: { result_item: 30001, materials: [ { item_id: 40002, qty: 2 } ] },
        20011: { result_item: 20011, materials: [ { item_id: 40002, qty: 2 } ] }
    };

    // =========================================================
    // CONSOLIDAÇÃO (MERGE)
    // =========================================================

    global.item_db = {};

    // Função auxiliar de merge
    var _merge_to_master = function(_source_struct) {
        var _keys = variable_struct_get_names(_source_struct);
        for (var i = 0; i < array_length(_keys); i++) {
            var _k = _keys[i];
            var _data = _source_struct[$ _k];

            // Tratamento de Stats para compatibilidade com obj_inventory
            if (!variable_struct_exists(_data, "stats")) {
                _data.stats = {};
                if (variable_struct_exists(_data, "damage")) _data.stats.attack = _data.damage;
                if (variable_struct_exists(_data, "defense")) _data.stats.defense = _data.defense;
            }

            // Defaults
            if (!variable_struct_exists(_data, "max_stack")) _data.max_stack = 1;
            if (!variable_struct_exists(_data, "description")) _data.description = _data.type;
            if (!variable_struct_exists(_data, "price")) _data.price = 10;

            // Adiciona ao DB principal
            global.item_db[$ _k] = _data;
        }
    };

    _merge_to_master(global.equipment_db);
    _merge_to_master(global.weapon_db);
    _merge_to_master(global.material_db);

    // =========================================================
    // CONSOLIDAÇÃO DE RECEITAS (Para Array global.recipes)
    // =========================================================
    // O obj_crafting_ui espera um Array e campos específicos (result_id, ingredients, station)

    global.recipes = [];
    var _r_keys = variable_struct_get_names(global.recipe_db);

    for (var i = 0; i < array_length(_r_keys); i++) {
        var _k = _r_keys[i];
        var _src = global.recipe_db[$ _k];

        // Converte para o formato legado do sistema
        var _new_recipe = {
            result_id: _src.result_item,
            result_count: 1, // Default
            ingredients: [],
            station: "anvil", // Default fallback
            craft_time: 90
        };

        // Converte ingredients
        for (var m = 0; m < array_length(_src.materials); m++) {
            var _mat = _src.materials[m];
            array_push(_new_recipe.ingredients, {
                item_id: _mat.item_id,
                amount: _mat.qty
            });
        }

        // Tenta adivinhar a Station pelo tipo do item
        var _item_info = global.item_db[$ _src.result_item];
        if (_item_info != undefined) {
            if (_item_info.type == "STAFF" || _item_info.type == "BOW") _new_recipe.station = "workbench";
            else if (_item_info.type == "MANTLE") _new_recipe.station = "loom";
        }

        array_push(global.recipes, _new_recipe);
    }

    show_debug_message("DB Inicializado! Itens: " + string(variable_struct_names_count(global.item_db)) + " Receitas: " + string(array_length(global.recipes)));
}
