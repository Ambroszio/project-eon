/// @description Configuração Global do Jogo

// Inicializa banco de itens
scr_init_items();
scr_init_recipes();
scr_init_skills();
scr_is_mouse_over_ui();
scr_gain_skill_xp();

global.ui_pos_ = {};


// Define o tamanho global do grid (32x32)
global.grid_size = 32;

// Garante aleatoriedade se for usar (opcional, mas boa prática)
randomize();

/// @description Definir Macros de Tipo
#macro TYPE_NONE 0
#macro TYPE_HELMET 1
#macro TYPE_ARMOR 2
#macro TYPE_LEGS 3
#macro TYPE_BOOTS 4
#macro TYPE_WEAPON 5
#macro TYPE_SHIELD 6
#macro TYPE_AMULET 7
#macro TYPE_RING 8

/// @description Configurar Pathfinding

// Cria um grid cobrindo toda a sala. 32x32 é o tamanho de cada célula.
var _cell_width = 32;
var _cell_height = 32;
var _hcells = ceil(room_width / _cell_width);
var _vcells = ceil(room_height / _cell_height);

global.nav_grid = mp_grid_create(0, 0, _hcells, _vcells, _cell_width, _cell_height);

// Marca todos os objetos 'obj_wall' como obstáculos intransponíveis
mp_grid_add_instances(global.nav_grid, obj_wall, false);

