/// @description IA & Morte (Loot Drop)

/// @description Morte (Giving XP)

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
                // ... (Lógica igual, usando IDs)
                _corpse.container[_slot_idx] = { item_id: _entry.id, quantity: irandom_range(_entry.min, _entry.max) };
                _slot_idx++;
            }
        }
    }
    
    instance_destroy();
    exit;
}

// 2. SOFT COLLISION
if (place_meeting(x, y, obj_enemy)) {
    var _other = instance_place(x,y,obj_enemy);
    if (_other != noone) {
        var _dir = point_direction(_other.x, _other.y, x, y);
        x += lengthdir_x(0.5, _dir); 
        y += lengthdir_y(0.5, _dir);
    }
}

// 3. IA (Wander/Chase)
if (instance_exists(obj_player)) {
    var _dist = distance_to_object(obj_player);
    if (attack_cooldown > 0) attack_cooldown--;

    if (_dist <= attack_range) state = "ATTACK";
    else if (_dist <= aggro_range) state = "CHASE";
    else if (state == "CHASE" || state == "ATTACK") { state = "IDLE"; path_end(); wander_timer = 60; }

    switch (state) {
        case "IDLE":
            path_end();
            wander_timer--;
            if (wander_timer <= 0) {
                state = "WANDER"; 
                wander_timer = irandom_range(120, 240);
                var _tx = x + irandom_range(-100, 100); 
                var _ty = y + irandom_range(-100, 100);
                if (mp_grid_path(global.nav_grid, path, x, y, _tx, _ty, true)) path_start(path, move_speed*0.5, 0, true);
                else state="IDLE";
            }
            break;
        case "WANDER":
            wander_timer--; 
            if (wander_timer <= 0) state="IDLE";
            break;
        case "CHASE":
            mp_grid_path(global.nav_grid, path, x, y, obj_player.x, obj_player.y, true);
            path_start(path, move_speed, 0, true);
            break;
        case "ATTACK":
            path_end();
            if (attack_cooldown <= 0) {
                obj_player.hp -= attack_damage; 
                attack_cooldown = attack_speed;
            }
            break;
    }
}