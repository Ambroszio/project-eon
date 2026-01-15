/// @function scr_init_recipes()
/// @description Define Estações e Receitas e Itens Craftáveis

enum STATION_TYPE {
    NONE = 0,
    CAULDRON = 1, // Cozinha
    FORGE = 2,    // Ferreiro
    TABLE = 3,    // Artifice/Sawmill
    LOOM = 4      // Tecelão
}

function scr_init_recipes() {
    // --- (OPCIONAL) Add Itens Craftaveis no DB de Itens ---
    if (variable_struct_exists(global, "item_db")) {
        global.item_db[$ 30014] = new Item("Cooked Fish", "Delicioso.", spr_item_potion, ITEM_TYPE.CONSUMABLE, EQUIP_SLOT.NONE, RARITY.UNCOMMON, 10, 1, 20, {heal_hp: 20});
        global.item_db[$ 30015] = new Item("Iron Ingot", "Barra de ferro.", spr_item_potion, ITEM_TYPE.MATERIAL, EQUIP_SLOT.NONE, RARITY.UNCOMMON, 15, 8, 20, {});
        global.item_db[$ 30016] = new Item("Wood Plank", "Tabua processada.", spr_item_potion, ITEM_TYPE.MATERIAL, EQUIP_SLOT.NONE, RARITY.COMMON, 5, 2, 50, {});
    }

    // --- RECEITAS ---
    global.recipes = [];
    
    // ATENÇÃO: Adicionei o argumento _res_count (Quantidade do Resultado)
    var _add = function(_id, _res_id, _res_count, _station, _time, _xp, _ings) {
        array_push(global.recipes, {
            id: _id,
            result_item_id: _res_id,
            result_count: _res_count, // <--- AGORA ELA EXISTE!
            station: _station,
            craft_time: _time,
            xp_reward: _xp,
            ingredients: _ings 
        });
    };

    // 1. CAULDRON (Cozinha)
    // Agora passamos "1" depois do ID 30014
    _add("cooked_fish", 30014, 1, STATION_TYPE.CAULDRON, 120, 20, [
        {id: 30012, qty: 1}, 
        {id: 30013, qty: 1}
    ]);

    // 2. FORGE (Ferreiro)
    _add("iron_ingot", 30015, 1, STATION_TYPE.FORGE, 180, 25, [
        {id: 30011, qty: 2}
    ]);
    
    _add("craft_sword", 30001, 1, STATION_TYPE.FORGE, 300, 100, [
        {id: 30015, qty: 3},
        {id: 30010, qty: 1}
    ]);

    // 3. TABLE (Artifice)
    // AQUI ESTÁ A CORREÇÃO DO "x2" que você queria nas tábuas
    _add("wood_plank", 30016, 2, STATION_TYPE.TABLE, 60, 10, [
        {id: 30010, qty: 1}
    ]);
    
    show_debug_message("DB Receitas Inicializado!");
}