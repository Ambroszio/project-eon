/// @description Player Step (Death, Bubbles, Smart UI)

// --- 1. DEATH CHECK (SOFT RESPAWN) ---
if (hp <= 0) {
    // Reset Status
    hp = max_hp;
    mana = max_mana;
    
    // Volta pro inicio (Soft Respawn)
    x = xstart;
    y = ystart;
    target_x = xstart;
    target_y = ystart;
    is_moving = false;
    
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
if (turn_timer > 0) turn_timer--;

// --- 2. MOVEMENT EXECUTION (PHYSICS) ---
if (is_moving) {
    move_towards_point(target_x, target_y, move_speed);
    // Chegou no tile
    if (point_distance(x, y, target_x, target_y) < move_speed) {
        x = target_x;
        y = target_y;
        speed = 0;
        is_moving = false;
    }
}

// --- 3. SMART UI BLOCK ---
// Verifica se o mouse está sobre UI ANTES de processar inputs de movimento
if (scr_is_mouse_over_ui()) {
    mouse_hold_timer = 0;
    
    // Se digitando, bloqueia tudo
    if (instance_exists(obj_chat_ui) && obj_chat_ui.is_typing) exit;
    
    // Permite interação com UI mas bloqueia mundo (Novos Inputs)
    exit; 
}

// --- 4. INPUTS & DECISION (Only if not moving) ---
if (!is_moving) {
    // --- INPUTS ---
    var _mx = mouse_x; var _my = mouse_y;
    var _click_r = mouse_check_button_pressed(mb_right);
    var _click_l = mouse_check_button(mb_left); // Hold allowed for continuous movement
    var _click_l_pressed = mouse_check_button_pressed(mb_left);

    // Right Click: Target Selection / Action Intent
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
        else if (_res != noone) { target_resource = _res; state="MOVING"; } // Moving to resource
        else {
            // Click on ground with Right Click
            state = "IDLE";
        }
    }

    // Decide Next Tile
    var _move_dir = -1;
    var _intent_move = false;

    // A. Player Direct Input (Left Click) - Priority
    if (_click_l) {
        mouse_hold_timer++;
        if (_click_l_pressed || mouse_hold_timer > 5) {
             // If clicking, we want to move towards mouse
             _move_dir = point_direction(x, y, _mx, _my);
             _intent_move = true;

             if (_click_l_pressed) {
                 target_enemy = noone; target_interactable = noone; target_resource = noone;
                 state = "MOVING";
             }
        }
    } else { mouse_hold_timer = 0; }

    // B. State Machine Auto-Pathing (if no direct input)
    if (!_intent_move) {
        if (state == "CHASING" && instance_exists(target_enemy)) {
            if (distance_to_object(target_enemy) > attack_range) {
                 _move_dir = point_direction(x, y, target_enemy.x, target_enemy.y);
                 _intent_move = true;
            }
        }
        else if (state == "MOVING_TO_INTERACT" && instance_exists(target_interactable)) {
             if (distance_to_object(target_interactable) > 40) {
                 _move_dir = point_direction(x, y, target_interactable.x, target_interactable.y);
                 _intent_move = true;
             }
        }
        else if (state == "MOVING" && instance_exists(target_resource)) {
             if (distance_to_object(target_resource) > 40) {
                 _move_dir = point_direction(x, y, target_resource.x, target_resource.y);
                 _intent_move = true;
             }
        }
    }

    // C. Execute Move Intent
    if (_intent_move && _move_dir != -1) {
         // Calculate next tile center
         var _next_x = x + lengthdir_x(grid_size, _move_dir);
         var _next_y = y + lengthdir_y(grid_size, _move_dir);

         // Snap to Grid (Center)
         _next_x = floor(_next_x / grid_size) * grid_size + (grid_size/2);
         _next_y = floor(_next_y / grid_size) * grid_size + (grid_size/2);

         // Collision Check (Tile Free?)
         if (!place_meeting(_next_x, _next_y, obj_wall)) {
             target_x = _next_x;
             target_y = _next_y;
             is_moving = true;
         }
    }
}

// --- 5. STATE MACHINE (ACTIONS) ---

// GATHERING
if (state == "GATHERING") {
    if (!instance_exists(target_resource)) { state="IDLE"; exit; }
    
    gather_timer++;
    if (gather_timer >= target_resource.gather_time) {
        // Get Resource ID
        var _rid = target_resource.resource_id;
        
        var _xp_skill = "mining"; // Default
        var _obj_idx = target_resource.object_index;
        var _obj_name = object_get_name(_obj_idx);
        
        // --- VISUAL FEEDBACK COLORS ---
        var _txt_color = c_white;

        if (string_pos("rock", _obj_name) != 0 || object_is_ancestor(_obj_idx, obj_rock)) {
             _txt_color = c_gray;
        }
        else if (string_pos("fish", _obj_name) != 0 || object_is_ancestor(_obj_idx, obj_fish_spot)) {
             _txt_color = c_aqua;
             _xp_skill = "fishing";
        }
        else if (string_pos("tree", _obj_name) != 0 || object_is_ancestor(_obj_idx, obj_tree)) {
             _txt_color = make_color_rgb(128, 0, 0); // Maroon
             _xp_skill = "woodcutting";
        }
        else if (string_pos("plant", _obj_name) != 0 || object_is_ancestor(_obj_idx, obj_plant)) {
             _txt_color = c_lime;
             _xp_skill = "farming";
        }
        
        // 1. Give XP
        scr_gain_skill_xp("gather", _xp_skill, 10);

        // 2. Add Item
        obj_inventory.inventory_add(_rid, 1, "none");
        
        // 3. Spawn Floating Text over Resource
        var _item_name = "Item";
        if (variable_struct_exists(global.item_db, _rid)) {
             _item_name = global.item_db[$ _rid].name;
             log_gather(_item_name, _txt_color);
        }
        
        var _txt = instance_create_layer(target_resource.x, target_resource.y - 16, "Instances", obj_floating_text);
        _txt.text = "+1 " + _item_name;
        _txt.color = _txt_color;

        // 4. Destroy Resource
        target_resource.quantity--;
        if (target_resource.quantity <= 0) { instance_destroy(target_resource); state="IDLE"; }
        gather_timer = 0;
    }
}

// CHECK ARRIVAL FOR INTERACTIONS (Only check if not moving)
if (!is_moving) {
    if (state == "MOVING") {
        if (instance_exists(target_resource)) {
            if (distance_to_object(target_resource) < 40) {
                state="GATHERING"; gather_timer=0;
            }
        } else {
             // Just moving to ground
        }
    }

    if (state == "MOVING_TO_INTERACT") {
        if (!instance_exists(target_interactable)) { state="IDLE"; exit; }
        if (distance_to_object(target_interactable) <= 40) {
            state="LOCKED";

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

    if (state == "CHASING") {
        if (instance_exists(target_enemy)) {
            if (distance_to_object(target_enemy) <= attack_range) {
                state="ATTACKING";
            }
        } else { state="IDLE"; }
    }
}

// COMBAT (TURN BASED)
if (state == "ATTACKING") {
    if (!instance_exists(target_enemy)) { state="IDLE"; exit; }
    if (distance_to_object(target_enemy) > attack_range) { state="CHASING"; exit; }
    
    // Turn System Check
    if (turn_timer <= 0) {
        target_enemy.hp -= final_attack;
        log_combat("Hit " + target_enemy.name + " for " + string(final_attack));
        scr_gain_skill_xp("combat", "sword", 5);

        // Reset Turn Timer
        turn_timer = turn_cooldown;

        if (target_enemy.hp <= 0) { target_enemy=noone; state="IDLE"; }
    }
}
