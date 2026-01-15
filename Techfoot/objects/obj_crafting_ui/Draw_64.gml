/// @description Desenha Janela Complexa

draw_set_font(-1);

// Dimming Background
draw_set_color(c_black); draw_set_alpha(0.5);
draw_rectangle(0,0,gui_w,gui_h,false);
draw_set_alpha(1);

// Janela Principal
draw_set_color(c_dkgray);
draw_rectangle(x_pos, y_pos, x_pos+width, y_pos+height, false);
draw_set_color(c_ltgray);
draw_rectangle(x_pos, y_pos, x_pos+width, y_pos+height, true); // Borda

// Título
draw_set_halign(fa_center); draw_set_color(c_white);
draw_text(x_pos + width/2, y_pos + 10, "CRAFTING STATION");
draw_line(x_pos+10, y_pos+30, x_pos+width-10, y_pos+30);

// --- COLUNA ESQUERDA (LISTA DE RECEITAS) ---
var _list_x = x_pos + 20;
var _list_y = y_pos + 50;

for (var i = 0; i < array_length(filtered_recipes); i++) {
    var _rec = filtered_recipes[i];
    var _res_db = global.item_db[$ _rec.result_item_id];
    var _name = _res_db.name;
    
    // Highlight Selecionado
    if (selected_recipe_idx == i) draw_set_color(c_teal);
    else draw_set_color(c_gray);
    
    if (point_in_rectangle(device_mouse_x_to_gui(0), device_mouse_y_to_gui(0), _list_x, _list_y + (i*30), _list_x+180, _list_y+(i*30)+25)) {
        draw_set_color(c_white);
        if (mouse_check_button_pressed(mb_left) && !is_crafting) {
            selected_recipe_idx = i;
            craft_progress = 0;
        }
    }
    
    draw_text(_list_x, _list_y + (i*30), _name);
}

// Divisor Vertical
draw_line(x_pos + 200, y_pos+40, x_pos + 200, y_pos+height-20);

// --- COLUNA DIREITA (DETALHES) ---
if (selected_recipe_idx != -1) {
    var _rec = filtered_recipes[selected_recipe_idx];
    var _res_db = global.item_db[$ _rec.result_item_id];
    var _det_x = x_pos + 220;
    var _det_y = y_pos + 50;
    
    // Ícone Grande
    draw_sprite_ext(_res_db.sprite, 0, _det_x+40, _det_y+40, 2, 2, 0, c_white, 1);
    draw_set_color(c_yellow);
    draw_text(_det_x + 90, _det_y + 30, _res_db.name);
    
    // Lista de Ingredientes
    var _can_craft = true;
    var _ing_y = _det_y + 100;
    
    draw_set_color(c_white);
    draw_text(_det_x, _ing_y - 20, "Requires:");
    
    for (var k=0; k<array_length(_rec.ingredients); k++) {
        var _ing = _rec.ingredients[k];
        var _ing_db = global.item_db[$ _ing.id];
        var _have = obj_inventory.inventory_count(_ing.id);
        var _need = _ing.qty;
        
        // Cor: Verde se tem, Vermelho se falta
        if (_have >= _need) draw_set_color(c_lime);
        else { draw_set_color(c_red); _can_craft = false; }
        
        draw_text(_det_x, _ing_y + (k*20), _ing_db.name + ": " + string(_have) + "/" + string(_need));
    }
    
    // Checa Espaço na Mochila
    if (!obj_inventory.inventory_has_space()) {
        _can_craft = false;
        draw_set_color(c_red);
        draw_text(_det_x, _ing_y + 80, "INVENTORY FULL!");
    }
    
    // Botão CRAFT ou BARRA
    var _btn_x = _det_x;
    var _btn_y = y_pos + height - 50;
    var _btn_w = 200;
    var _btn_h = 40;
    
    if (is_crafting) {
        // Barra Progresso
        draw_set_color(c_black); draw_rectangle(_btn_x, _btn_y, _btn_x+_btn_w, _btn_y+_btn_h, false);
        var _pct = craft_progress / _rec.craft_time;
        draw_set_color(c_aqua); draw_rectangle(_btn_x, _btn_y, _btn_x+(_btn_w*_pct), _btn_y+_btn_h, false);
        draw_set_color(c_white); draw_text(_btn_x+60, _btn_y+10, "Crafting...");
    } 
    else {
        // Botão
        if (_can_craft) draw_set_color(c_green); else draw_set_color(c_dkgray);
        draw_rectangle(_btn_x, _btn_y, _btn_x+_btn_w, _btn_y+_btn_h, false);
        draw_set_color(c_white);
        draw_text(_btn_x+80, _btn_y+10, "CRAFT");
        
        // Click Logic
        if (_can_craft && mouse_check_button_pressed(mb_left)) {
            if (point_in_rectangle(device_mouse_x_to_gui(0), device_mouse_y_to_gui(0), _btn_x, _btn_y, _btn_x+_btn_w, _btn_y+_btn_h)) {
                is_crafting = true;
                craft_progress = 0;
            }
        }
    }
}