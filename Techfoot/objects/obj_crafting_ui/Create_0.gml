/// @description Setup Modal
current_station = STATION_TYPE.NONE;
filtered_recipes = [];

// Tamanho da Janela
width = 500;
height = 350;
gui_w = display_get_gui_width();
gui_h = display_get_gui_height();
x_pos = (gui_w - width) / 2;
y_pos = (gui_h - height) / 2;

selected_recipe_idx = -1;
craft_progress = 0;
is_crafting = false;

// Preenche lista de receitas (Aguardar 1 frame para ter current_station setado)
alarm[0] = 1; 