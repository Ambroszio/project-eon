/// @function scr_init_skills()
/// @description Define estrutura de skills global.
function scr_init_skills() {
    // Helper construtor local para facilitar
    var _new_skill = function(_name) {
        return { name: _name, level: 1, xp: 0, max_xp: 100 };
    };

    global.skills = {
        combat: {
            sword:      _new_skill("Sword Fighting"),
            axe:        _new_skill("Axe Fighting"),
            club:       _new_skill("Club Fighting"),
            distance:   _new_skill("Archery"),
            magic:      _new_skill("Magic Level"),
            shielding:  _new_skill("Shielding"),
            general:    _new_skill("Level") // XP do Personagem
        },
        gather: {
            mining:     _new_skill("Mining"),
            woodcutting:_new_skill("Woodcutting"),
            fishing:    _new_skill("Fishing"),
            farming:    _new_skill("Farming")
        },
        craft: {
            // Mudei as chaves aqui para bater com o obj_crafting_ui
            blacksmithing: _new_skill("Blacksmithing"), 
            cooking:       _new_skill("Cooking"),
            engineering:   _new_skill("Engineering"), // Antigo Artifice
            tailoring:     _new_skill("Tailoring"),
            alchemy:       _new_skill("Alchemy")
        }
    };
    
    show_debug_message("Skills Initialized Correctly!");
}

/// @function scr_gain_skill_xp(_category, _skill_key, _amount)
/// @description Adicionei o prefixo 'scr_' para bater com o chamado do Player/Controller
function scr_gain_skill_xp(_cat, _key, _amount) {
    
    // Verificações de Segurança
    if (!variable_global_exists("skills")) return;
    if (!variable_struct_exists(global.skills, _cat)) return;
    var _cat_struct = global.skills[$ _cat];
    
    if (!variable_struct_exists(_cat_struct, _key)) return;
    var _skill = _cat_struct[$ _key];
    
    // --- CAP CHECK (Level do Player + 9) ---
    var _player_lvl = 1;
    if (instance_exists(obj_player)) _player_lvl = obj_player.level; // Usa variável 'level' do player
    
    // Se for skill 'general', não tem cap (é o level do boneco)
    if (_key != "general" && _skill.level >= _player_lvl + 9) {
        return; // Travado pelo Cap
    }

    // Adiciona XP
    _skill.xp += _amount;
    
    // Feedback Flutuante Simples (Opcional)
    // if (_key != "general") {
    //    var _txt = instance_create_layer(obj_player.x, obj_player.y-40, "Instances", obj_floating_text);
    //    _txt.text = "+XP " + _skill.name; _txt.color = c_aqua;
    // }
    
    // --- LEVEL UP LOGIC ---
    while (_skill.xp >= _skill.max_xp) {
        _skill.xp -= _skill.max_xp;
        _skill.level++;
        _skill.max_xp = floor(_skill.max_xp * 1.2); // Curva exponencial suave
        
        // Efeito Visual de Level Up
        if (instance_exists(obj_player)) {
            // CORREÇÃO APLICADA AQUI: Mudado de "GUI" para "Instances"
            var _up = instance_create_layer(obj_player.x, obj_player.y - 70, "Instances", obj_floating_text);
            _up.text = _skill.name + " UP! (" + string(_skill.level) + ")";
            _up.color = c_yellow;
            _up.vspeed = -0.5;
        }
        
        // Log no Chat
        if (instance_exists(obj_chat_ui)) {
            obj_chat_ui.add_log("Congratulations! Your " + _skill.name + " advanced to level " + string(_skill.level) + ".", c_yellow, 1);
        }
    }
}