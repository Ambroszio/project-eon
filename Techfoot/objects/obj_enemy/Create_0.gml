/// @description Setup (Loot Table IDs)

hp = 50;
max_hp = 50;
name = "Orc Warrior";
move_speed = 2; // Adjusted to 2 (Power of 2 for grid)

xp_reward = 50; 

// IA
state = "IDLE";
path = path_add();
wander_timer = 0;
start_x = x; 
start_y = y;
aggro_range = 220; 
attack_range = 40;
attack_damage = 5; 
attack_cooldown = 0; 
attack_speed = 60;

// LOOT TABLE (Usando IDs)
// ID 30000 = Gold, 30001 = Sword
loot_table = [
    { id: 30000, chance: 1.0, min: 2, max: 15 }, 
    { id: 30001, chance: 0.4, min: 1, max: 1 },
    { id: 30002, chance: 0.1, min: 1, max: 1 }   
];

// --- GRID & TURN SYSTEM ---
grid_size = 32;
is_moving = false;
target_x = x;
target_y = y;

turn_timer = 0;
turn_cooldown = 120; // 2 seconds @ 60fps
