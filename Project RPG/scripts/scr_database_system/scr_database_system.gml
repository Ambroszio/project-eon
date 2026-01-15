/// @function database_init()
/// @description Inicializa as tabelas de lookup globais (ID -> Object Asset)
function database_init() {
    show_debug_message("Inicializando Database de IDs...");
    
    // Inicializa structs vazias
    global.item_lookup = {};
    global.enemy_lookup = {};
    
    // --- FAXA DE ITENS (30000+) ---
    // [ID] = Object Asset
    global.item_lookup[$ 30000] = par_item; // Fallback/Test
    global.item_lookup[$ 30001] = obj_item_orc_sword;
    global.item_lookup[$ 30010] = obj_item_iron_ore;
    global.item_lookup[$ 30011] = obj_item_gold;
    global.item_lookup[$ 30012] = obj_item_bone;
    
    // --- FAIXA DE INIMIGOS (50000+) ---
    global.enemy_lookup[$ 50001] = obj_orc_warrior;
    
    // --- FAIXA DE RESOURCES (60000+) ---
    // (Opcional, se precisarmos spawnar resources via ID)
    global.resource_lookup = {};
    global.resource_lookup[$ 60001] = obj_rock_iron;
    
    show_debug_message("Database Inicializado!");
}

/// @function get_object_from_id(_id, _type)
/// @description Retorna o Asset do Objeto baseado no ID
/// @param {Real} _id  O ID numérico
/// @return {Asset.GMObject} O asset do objeto ou noone se não encontrar
function get_object_from_id(_id) {
    // Tenta encontrar em Itens
    if (variable_struct_exists(global.item_lookup, string(_id))) {
        return global.item_lookup[$ _id];
    }
    // Tenta encontrar em Inimigos
    if (variable_struct_exists(global.enemy_lookup, string(_id))) {
        return global.enemy_lookup[$ _id];
    }
    
    show_debug_message("ERRO: ID " + string(_id) + " nao encontrado no Database!");
    return noone;
}