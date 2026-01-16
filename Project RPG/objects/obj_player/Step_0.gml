/// @description Player Step (Death, Bubbles, Smart UI)

// --- 1. DEATH CHECK (SOFT RESPAWN) ---
if (hp <= 0) {
    // Reset Status
    hp = max_hp;
    mana = max_mana;
    
    // Volta pro inicio (Soft Respawn)
    x = xstart;
    y = ystart;
    
    // Reset States
    state = "IDLE";
    path_end();
    target_enemy = noone;
    target_resource = noone;
    
    // Log
    log_combat("YOU DIED! Respawning...");
    exit;
}

// --- REGEN & TIMERS ---
regen_timer++;
if (regen_timer >= 60) {
    regen_timer = 0;
    if (hp < max_hp) hp++;
    if (mana < max_mana) mana++;
}
if (attack_cooldown > 0) attack_cooldown--;

// --- 2. SMART UI BLOCK ---
if (scr_is_mouse_over_ui()) {
    mouse_hold_timer = 0;
    
    // Se digitando, bloqueia tudo
    if (instance_exists(obj_chat_ui) && obj_chat_ui.is_typing) exit;
    
    // Permite interação com UI mas bloqueia mundo
    exit; 
}

// --- 3. INPUTS ---
var _mx = mouse_x; var _my = mouse_y;
var _click_r = mouse_check_button_pressed(mb_right);
var _click_l = mouse_check_button(mb_left);
var _click_l_pressed = mouse_check_button_pressed(mb_left);

if (_click_r) {
    // Reset Targets
    target_enemy = noone; target_interactable = noone; target_resource = noone;
    
    // Check Objects
    var _enemy = instance_position(_mx, _my, obj_enemy);
    var _corpse = instance_position(_mx, _my, obj_corpse);
    var _res = instance_position(_mx, _my, par_resource_node);
    var _station = instance_position(_mx, _my, par_crafting_station);
    
    if (_enemy != noone) { target_enemy = _enemy; state = "CHASING"; }
    else if (_corpse != noone) { target_interactable = _corpse; state="MOVING_TO_INTERACT"; }
    else if (_station != noone) { target_interactable = _station; state="MOVING_TO_INTERACT"; }
    else if (_res != noone) { target_resource = _res; state="MOVING"; }
    else {
        // Move to ground
        if (mp_grid_path(global.nav_grid, my_path, x, y, _mx, _my, true)) {
            path_start(my_path, move_speed, path_action_stop, true); state="MOVING";
        }
    }
}

if (!_click_r) {
    if (_click_l) {
        mouse_hold_timer++;
        if (_click_l_pressed || mouse_hold_timer > 5) {
             target_enemy = noone; target_interactable = noone; target_resource = noone;
             if (mp_grid_path(global.nav_grid, my_path, x, y, _mx, _my, true)) {
                path_start(my_path, move_speed, path_action_stop, true); state="MOVING";
            }
        }
    } else { mouse_hold_timer = 0; }
}

// --- 4. STATE MACHINE ---

// GATHERING
if (state == "GATHERING") {
    if (!instance_exists(target_resource)) { state="IDLE"; exit; }
    
    gather_timer++;
    if (gather_timer >= target_resource.gather_time) {
        // Get Resource ID
        var _rid = target_resource.resource_id;
        
        // --- FIX: RESOURCE TYPE SWITCH ---
        var _xp_skill = "mining"; // Default
        var _obj_idx = target_resource.object_index;
        var _obj_name = object_get_name(_obj_idx);
        
        // Verifica nome do objeto (mais seguro se não tiver parent)
        if (string_pos("tree", _obj_name) != 0 || string_pos("wood", _obj_name) != 0) {
            _xp_skill = "woodcutting";
        } 
        else if (string_pos("plant", _obj_name) != 0 || string_pos("herb", _obj_name) != 0) {
            _xp_skill = "farming"; // ou gathering
        }
        else if (string_pos("fish", _obj_name) != 0) {
            _xp_skill = "fishing";
        }
        
        scr_gain_skill_xp("gather", _xp_skill, 10);
        obj_inventory.backpack_add(_rid, 1, "none");
        
        // Log Visual
        if (variable_struct_exists(global.item_db, _rid)) {
             log_gather(global.item_db[$ _rid].name, c_lime);
        }
        
        target_resource.quantity--;
        if (target_resource.quantity <= 0) { instance_destroy(target_resource); state="IDLE"; }
        gather_timer = 0;
    }
}

// MOVING (Check Resource Proximity)
if (state == "MOVING") {
    if (instance_exists(target_resource)) {
        if (distance_to_object(target_resource) < 40) {
            path_end(); state="GATHERING"; gather_timer=0;
        }
    } else if (path_position == 1) { state = "IDLE"; }
}

// MOVING TO INTERACT
if (state == "MOVING_TO_INTERACT") {
    if (!instance_exists(target_interactable)) { state="IDLE"; exit; }
    if (distance_to_object(target_interactable) > 40) {
        if (path_timer > 0) path_timer--;
        if (path_index != my_path || path_timer <= 0) {
             path_timer = 30; // 0.5s check
             mp_grid_path(global.nav_grid, my_path, x, y, target_interactable.x, target_interactable.y, true);
             path_start(my_path, move_speed, path_action_stop, true);
        }
    } else {
        path_end(); state="LOCKED";
        
        if (target_interactable.object_index == obj_corpse) {
             obj_inventory.loot_source = target_interactable; state="IDLE";
        } 
        else if (variable_instance_exists(target_interactable, "station_type")) {
             if (!instance_exists(obj_crafting_ui)) {
                var _ui = instance_create_depth(0,0,-9999, obj_crafting_ui);
                _ui.current_station = target_interactable.station_type;
             }
             state="IDLE";
        }
        target_interactable = noone;
    }
}

// COMBAT
if (state == "CHASING") {
    if (instance_exists(target_enemy)) {
        if (distance_to_object(target_enemy) > attack_range) {
             if (path_timer > 0) path_timer--;
             if (path_index != my_path || path_timer <= 0) {
                 path_timer = 15; // Faster update for chasing (0.25s)
                 mp_grid_path(global.nav_grid, my_path, x, y, target_enemy.x, target_enemy.y, true);
                 path_start(my_path, move_speed, path_action_stop, true);
             }
        } else { path_end(); state="ATTACKING"; }
    } else { state="IDLE"; }
}

if (state == "ATTACKING") {
    if (!instance_exists(target_enemy)) { state="IDLE"; exit; }
    if (distance_to_object(target_enemy) > attack_range) { state="CHASING"; exit; }
    
    if (attack_cooldown <= 0) {
        target_enemy.hp -= final_attack; // Uses calculated stats
        log_combat("Hit " + target_enemy.name + " for " + string(final_attack));
        scr_gain_skill_xp("combat", "sword", 5);
        attack_cooldown = 60;
        if (target_enemy.hp <= 0) { target_enemy=noone; state="IDLE"; }
    }
}