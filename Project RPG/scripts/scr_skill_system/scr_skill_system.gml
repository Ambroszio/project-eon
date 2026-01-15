/// @function scr_init_skills()
/// @description Inicializa o struct global de skills (Estrutura Plana)
function scr_init_skills() {
    global.skills = {
        // --- CHARACTER LEVELS ---
        "general":       { level: 1, xp: 0, max_xp: 100, name: "Character Level" }, 
        "combat":        { level: 1, xp: 0, max_xp: 100, name: "Combat Stats" }, 
        
        // --- GATHERING ---
        "mining":        { level: 1, xp: 0, max_xp: 100, name: "Mining" },
        "woodcutting":   { level: 1, xp: 0, max_xp: 100, name: "Woodcutting" },
        "fishing":       { level: 1, xp: 0, max_xp: 100, name: "Fishing" },
        "farming":       { level: 1, xp: 0, max_xp: 100, name: "Farming" },
        
        // --- CRAFTING ---
        "cooking":       { level: 1, xp: 0, max_xp: 100, name: "Cooking" },
        "artifice":      { level: 1, xp: 0, max_xp: 100, name: "Artifice" },
        "blacksmithing": { level: 1, xp: 0, max_xp: 100, name: "Blacksmithing" },
        "tailoring":     { level: 1, xp: 0, max_xp: 100, name: "Tailoring" }
    };
    
    show_debug_message("Skills Initialized (Flat Structure)");
}

/// @function scr_gain_skill_xp(_category_type, _skill_key, _amount)
/// @description Adiciona XP a uma skill e checa level up.
/// @param _category_type (String) O tipo de ação (ex: "gather", "craft", "combat") - Apenas informativo por enquanto
/// @param _skill_key (String) O nome da skill no struct (ex: "mining", "general", "blacksmithing")
/// @param _amount (Int) Quantidade de XP
function scr_gain_skill_xp(_category_type, _skill_key, _amount) {
    
    // 1. Verifica se a skill existe no struct global
    if (!variable_struct_exists(global.skills, _skill_key)) {
        // Se der erro, mostra no debug mas não crasha o jogo
        show_debug_message("ERROR: Skill '" + string(_skill_key) + "' not found inside category '" + string(_category_type) + "'");
        return;
    }
    
    var _skill = global.skills[$ _skill_key];
    
    // 2. Adiciona XP
    _skill.xp += _amount;
    
    // Debug opcional para ver funcionando
    // show_debug_message("Ganhou " + string(_amount) + " XP em " + _skill_key);

    // 3. Verifica Level Up (Loop while caso ganhe muito XP de uma vez)
    while (_skill.xp >= _skill.max_xp) {
        _skill.xp -= _skill.max_xp;
        _skill.level++;
        _skill.max_xp = floor(_skill.max_xp * 1.2); // Aumenta dificuldade em 20%
        
        // --- FEEDBACK DE LEVEL UP ---
        
        // A. Texto Flutuante (Se existir o objeto)
        if (instance_exists(obj_player)) {
            if (asset_get_index("obj_floating_text") > -1) {
                var _txt = instance_create_layer(obj_player.x, obj_player.y - 70, "Instances", asset_get_index("obj_floating_text"));
                _txt.text = _skill.name + " UP! (" + string(_skill.level) + ")";
                _txt.color = c_yellow;
                _txt.vspeed = -0.5;
            }
        }
        
        // B. Log no Chat (Se existir)
        if (instance_exists(asset_get_index("obj_chat_ui"))) {
             // Ajuste conforme seu objeto de chat real
             // obj_chat_ui.add_log("Level Up: " + _skill.name + " (" + string(_skill.level) + ")", c_yellow);
        }
        
        // C. Efeitos Especiais
        if (_skill_key == "general" && instance_exists(obj_player)) {
            // Recupera vida/mana ao upar de nível global
            obj_player.hp = obj_player.max_hp; // Assumindo que você tem essas variáveis
            // obj_player.mana = obj_player.max_mana;
        }
        
        show_debug_message("LEVEL UP! " + _skill.name + " -> " + string(_skill.level));
    }
}