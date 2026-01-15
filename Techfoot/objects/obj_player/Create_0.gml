/// @description Stats, Singleton, Move Logic

// --- SINGLETON ---
if (instance_number(object_index) > 1) { instance_destroy(); exit; }

// --- RPG STATS ---
level = 1; experience = 0; max_experience = 100;
max_hp = 500; hp = max_hp;
max_mana = 50; mana = max_mana;
stamina = 100; max_stamina = 100; // Novo
capacity = 500; // Novo (Peso)

base_attack = 5; final_attack = 5; defense = 0;
regen_timer = 0; show_overhead_bars = true;

// --- MOVEMENT ---
move_speed = 4;
my_path = path_add();
// States: IDLE, MOVING, CHASING, ATTACKING, LOCKED, GATHERING
state = "IDLE"; 

mouse_hold_timer = 0; // Para Hold-to-Move

// --- POINTERS ---
target_enemy = noone;
target_interactable = noone;
target_resource = noone;

// --- CONFIGS ---
attack_range = 40; attack_cooldown = 0; attack_speed = 50; 
gather_timer = 0; gather_max = 0;

// --- METHODS ---
gain_experience = function(_amount) {
    experience += _amount;
    var _txt = instance_create_layer(x, y-40, "Instances", obj_floating_text);
    _txt.text = "+" + string(_amount) + " XP"; _txt.color = c_white;

    while (experience >= max_experience) {
        experience -= max_experience;
        level++; max_experience = floor(max_experience * 1.5);
        max_hp += 10; max_mana += 5; hp = max_hp; mana = max_mana;
        var _lvl = instance_create_layer(x, y-60, "Instances", obj_floating_text);
        _lvl.text = "LEVEL UP! (" + string(level) + ")"; _lvl.color = c_yellow; _lvl.vspeed = -1.5;
    }
};

// --- GRID & TURN SYSTEM ---
grid_size = 32;
is_moving = false;
target_x = x;
target_y = y;

turn_timer = 0;
turn_cooldown = 120; // 2 seconds @ 60fps
