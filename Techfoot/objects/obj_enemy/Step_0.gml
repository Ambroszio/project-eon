/// @description IA & Morte (Loot Drop)

// 1. MORTE
if (hp <= 0) {
    // A. DAR XP AO PLAYER
    if (instance_exists(obj_player)) {
        obj_player.gain_experience(xp_reward);
    }

    // B. CRIAR CORPO E LOOT
    var _corpse = instance_create_layer(x, y, "Instances", obj_corpse);
    _corpse.name = "Corpo de " + name;
    
    randomize();
    var _slot_idx = 0;
    
    for (var i = 0; i < array_length(loot_table); i++) {
        var _entry = loot_table[i];
        if (random(1) <= _entry.chance) {
            if (_slot_idx < 8) {
                _corpse.container[_slot_idx] = { item_id: _entry.id, quantity: irandom_range(_entry.min, _entry.max) };
                _slot_idx++;
            }
        }
    }
    
    instance_destroy();
    exit;
}

// TURN TIMER
if (turn_timer > 0) turn_timer--;

// 2. MOVEMENT EXECUTION
if (is_moving) {
    move_towards_point(target_x, target_y, move_speed);
    if (point_distance(x, y, target_x, target_y) < move_speed) {
        x = target_x;
        y = target_y;
        speed = 0;
        is_moving = false;
    }
}

// 3. IA DECISION (Only if not moving)
if (!is_moving) {
    if (instance_exists(obj_player)) {
        var _dist = distance_to_object(obj_player);

        if (_dist <= attack_range) state = "ATTACK";
        else if (_dist <= aggro_range) state = "CHASE";
        else if (state == "CHASE" || state == "ATTACK") { state = "IDLE"; wander_timer = 60; }

        switch (state) {
            case "IDLE":
                wander_timer--;
                if (wander_timer <= 0) {
                    state = "WANDER";
                    wander_timer = irandom_range(60, 120); // Wait time between moves? Or duration?
                    // In Grid system, maybe "WANDER" means "Pick a random adjacent tile"

                    var _dirs = [0, 90, 180, 270];
                    var _rand_dir = _dirs[irandom(3)];

                    var _tx = x + lengthdir_x(grid_size, _rand_dir);
                    var _ty = y + lengthdir_y(grid_size, _rand_dir);

                    // Snap
                    _tx = floor(_tx / grid_size) * grid_size + (grid_size/2);
                    _ty = floor(_ty / grid_size) * grid_size + (grid_size/2);

                    if (!place_meeting(_tx, _ty, obj_wall) && !place_meeting(_tx, _ty, obj_enemy)) {
                         target_x = _tx; target_y = _ty; is_moving = true;
                    }
                    // If blocked, just stay IDLE
                }
                break;

            case "WANDER":
                // If we arrived (since !is_moving), go back to IDLE wait
                state = "IDLE";
                wander_timer = irandom_range(30, 90);
                break;

            case "CHASE":
                // Move 1 tile towards player
                var _dir_to_player = point_direction(x, y, obj_player.x, obj_player.y);

                // 4-Directional Snap (Tibia Style usually prefers cardinal or 8-way, let's try 8-way if diagonal allowed, or 4 if strictly cardinal)
                // Prompt didn't specify, but standard grid movement often implies cardinal.
                // However, point_direction gives precise angle.
                // Let's use simple lengthdir logic which supports diagonals naturally if we don't snap angle.
                // But for grid alignment, we usually want to move to an adjacent center.
                // Let's round the angle to nearest 45 or 90 degrees?
                // Or just:
                var _tx = x + lengthdir_x(grid_size, _dir_to_player);
                var _ty = y + lengthdir_y(grid_size, _dir_to_player);

                // Snap to Grid Center
                _tx = floor(_tx / grid_size) * grid_size + (grid_size/2);
                _ty = floor(_ty / grid_size) * grid_size + (grid_size/2);

                // Collision Check
                // Avoid walls AND other enemies (so they don't stack)
                if (!place_meeting(_tx, _ty, obj_wall) && !place_meeting(_tx, _ty, obj_enemy)) {
                    target_x = _tx;
                    target_y = _ty;
                    is_moving = true;
                }
                break;

            case "ATTACK":
                if (turn_timer <= 0) {
                    obj_player.hp -= attack_damage;
                    turn_timer = turn_cooldown;
                    // Optional: Play attack animation
                }
                break;
        }
    }
}
