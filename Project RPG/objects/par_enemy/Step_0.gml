/// @description IA e Movimento Grid

// 1. Morte
if (hp <= 0) {
    instance_destroy();
    exit;
}

// 2. Busca de Alvo
if (target == noone) {
    var _player = instance_nearest(x, y, obj_player);
    if (_player != noone && point_distance(x, y, _player.x, _player.y) <= sight_range) {
        target = _player;
    }
}

// 3. Gerenciamento de Cooldown
if (attack_cooldown > 0) attack_cooldown--;

// 4. Máquina de Estados Simplificada
if (target != noone && instance_exists(target)) {
    var _dist = point_distance(x, y, target.x, target.y);
    
    // Define Alcance baseado no tipo
    var _atk_range = (ai_type == "MELEE") ? attack_range_melee : attack_range_ranged;
    
    // --- Lógica de Ataque ---
    if (_dist <= _atk_range) {
        // Está no alcance
        if (attack_cooldown <= 0) {
            // ATACAR!
            // Aqui você executaria a animação ou criaria o projétil
            // show_debug_message(name + " attacked!");
            
            // Exemplo simples de dano:
            // target.hp -= 10;
            
            attack_cooldown = attack_cooldown_max;
        }
    } 
    // --- Lógica de Movimento (Grid) ---
    else if (!is_moving) {
        // Se não está atacando e não está se movendo, tenta andar
        
        // Snap to grid (para garantir alinhamento)
        var _grid_size = 32; 
        
        // Simulação simples de Grid Movement usando mp_grid ou direção direta
        // Para este exemplo, vamos fazer um movimento simples tile-a-tile na direção do player
        
        var _dir = point_direction(x, y, target.x, target.y);
        // Arredonda a direção para 0, 90, 180, 270 (Cardinais)
        var _cardinal_dir = round(_dir / 90) * 90;
        
        var _next_x = x + lengthdir_x(_grid_size, _cardinal_dir);
        var _next_y = y + lengthdir_y(_grid_size, _cardinal_dir);
        
        // Verifica colisão na próxima célula (assumindo obj_wall como parede)
        if (!place_meeting(_next_x, _next_y, obj_wall) && !place_meeting(_next_x, _next_y, par_enemy)) {
            move_target_x = _next_x;
            move_target_y = _next_y;
            is_moving = true;
        }
    }
}

// 5. Execução do Movimento Suave
if (is_moving) {
    var _spd = move_speed;
    var _dist_remain = point_distance(x, y, move_target_x, move_target_y);
    
    if (_dist_remain <= _spd) {
        x = move_target_x;
        y = move_target_y;
        is_moving = false;
    } else {
        move_towards_point(move_target_x, move_target_y, _spd);
    }
} else {
    speed = 0;
}