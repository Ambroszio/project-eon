/// @description Init Crafting UI
// event_inherited(); // Descomente se você tem um pai (par_ui_window) para arrastar janelas

// Configurações da Janela
width = 400;
height = 350;

// Posicionamento (Centralizado se não tiver pai definindo)
x_pos = (display_get_gui_width() - width) / 2;
y_pos = (display_get_gui_height() - height) / 2;

// --- DADOS ---
recipes_to_show = []; // Lista filtrada de receitas
current_station = ""; // Ex: "anvil", "workbench" (definido por quem cria a janela)

// --- CONTROLE DE CRAFTING (Correção do erro "variable not set") ---
is_crafting = false;       // Se está produzindo algo agora
selected_recipe_idx = -1;  // Qual receita da lista estamos fazendo
craft_progress = 0;        // Barra de progresso atual
craft_max_time = 0;        // Tempo total necessário para a receita atual

// Carrega a lista no próximo frame
alarm[0] = 1;