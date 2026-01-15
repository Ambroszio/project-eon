/// @function scr_recipe_database()
function scr_recipe_database() {
    global.recipes = [];
    
    // --- BLACKSMITHING ---
    // Copper Sword
    array_push(global.recipes, {
        // CORREÇÃO 1: Nomes das variáveis (Para bater com obj_crafting_ui)
        result_id: 30005,    // Era 'item_id'. A UI usa 'result_id' para saber o que criar
        result_count: 1,     // Era 'amount'. A UI geralmente usa 'result_count'
        
        // CORREÇÃO 2: A variável que causou o CRASH
        // Deve se chamar 'station' (sem req_) para a UI encontrar.
        // Deve ser minúsculo ("blacksmithing") para bater com o obj_anvil.
        station: "blacksmithing", 
        
        // Requisitos de Skill (Apenas informativo ou para travas futuras)
        req_skill_name: "blacksmithing",
        req_skill_level: 1,
        craft_time: 60,  // <--- (60 = 1 segundo)
        
        // Ingredientes (ID, Qtd)
        ingredients: [
            { item_id: 30004, amount: 2 }, // Copper Ingot
            { item_id: 30003, amount: 1 }  // Wood Log
        ]
    });
    
    // Iron Helmet
    array_push(global.recipes, {
        result_id: 30020,
        result_count: 1,
        
        station: "blacksmithing", // Minúsculo e nome da variável corrigido
        
        req_skill_name: "blacksmithing",
        req_skill_level: 5,
        craft_time: 60,  // <--- (60 = 1 segundo)
        ingredients: [
            { item_id: 30012, amount: 3 } // Iron Ingot
        ]
    });
    
    // --- COOKING (Exemplo para teste) ---
    // Grilled Fish
    array_push(global.recipes, {
        result_id: 30050, // Exemplo
        result_count: 1,
        
        station: "cooking", // Deve bater com 'station_type = "cooking"' do Caldeirão
        
        req_skill_name: "cooking",
        req_skill_level: 1,
        craft_time: 60,  // <--- (60 = 1 segundo)
        ingredients: [
            { item_id: 30040, amount: 1 } // Raw Fish
        ]
    });
}