/// @description Setup Inicial do Inimigo
name = "Enemy";

// Status de Combate
max_hp = 10;
hp = max_hp;

// Inteligência Artificial
ai_type = "MELEE"; // "MELEE" ou "RANGED"
target = noone;
state = "IDLE"; // IDLE, CHASE, ATTACK, COOLDOWN
sight_range = 8 * 32; // tiles * tamanho do tile (ex: 32px)
attack_range_melee = 1.5 * 32;
attack_range_ranged = 5 * 32;

// Movimento (Grid) - Ajuste timers conforme velocidade desejada
move_speed = 2; // Pixels por frame (para movimento suave entre tiles)
is_moving = false;
move_target_x = x;
move_target_y = y;

// Timers
attack_cooldown = 0;
attack_cooldown_max = 120; // 2 segundos (60fps)

// Loot Table (Array de Structs)
/* Formato: { item_obj: Objeto, min: int, max: int, chance: 0.0-1.0 } */
loot_table = [];