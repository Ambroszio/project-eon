/// @description Render UI

// Fundo (Simples)
draw_set_color(c_dkgray);
draw_rectangle(x_pos, y_pos, x_pos + width, y_pos + height, false);
draw_set_color(c_white);
draw_rectangle(x_pos, y_pos, x_pos + width, y_pos + height, true);

// Título
draw_set_halign(fa_center);
draw_text(x_pos + width/2, y_pos + 10, string_upper(current_station));
draw_set_halign(fa_left);

// --- LISTA ---
var _start_y = y_pos + 40;
var _item_h = 50; // Aumentei um pouco para caber melhor

if (array_length(recipes_to_show) == 0) {
    draw_text(x_pos + 20, _start_y, "No recipes.");
    exit;
}

var _mx = device_mouse_x_to_gui(0);
var _my = device_mouse_y_to_gui(0);
var _click = mouse_check_button_pressed(mb_left);

// Loop nas receitas
for (var i = 0; i < array_length(recipes_to_show); i++) {
    var _r = recipes_to_show[i];
    var _dy = _start_y + (i * _item_h);
    
    // Clipping (não desenha se sair da janela)
    if (_dy > y_pos + height - 50) break;

    // 1. Busca dados VISUAIS no Banco de Dados (Item Resultante)
    var _db_item = global.item_db[$ _r.result_id];
    var _spr = spr_unknown_item; // Crie um sprite de erro ou use um padrão
    var _name = "Unknown ID: " + string(_r.result_id);
    
    if (_db_item != undefined) {
        _spr = _db_item.sprite;
        _name = _db_item.name;
    }

    // 2. Desenha Ícone e Nome
    draw_sprite_ext(_spr, 0, x_pos + 30, _dy + 25, 1, 1, 0, c_white, 1); // Escala 1
    draw_set_color(c_white);
    draw_text(x_pos + 60, _dy + 5, _name + " (x" + string(_r.result_count) + ")");
    
    // 3. Desenha Ingredientes (Texto Pequeno)
    draw_set_font(-1); // Fonte padrão ou menor
    draw_set_color(c_ltgray);
    var _req_str = "Req: ";
    
    // Varre ingredientes para montar string "Req: 2x Iron, 1x Wood"
    for(var k=0; k < array_length(_r.ingredients); k++) {
        var _ing = _r.ingredients[k];
        var _ing_db = global.item_db[$ _ing.item_id];
        var _ing_name = (_ing_db != undefined) ? _ing_db.name : string(_ing.item_id);
        
        // COR: Fica vermelho se não tiver o item
        var _player_has = inventory_count(_ing.item_id);
        if (_player_has < _ing.amount) draw_set_color(c_red);
        else draw_set_color(c_ltgray);
        
        _req_str += string(_ing.amount) + " " + _ing_name + "  ";
    }
    draw_text(x_pos + 60, _dy + 25, _req_str);

    // 4. BARRA DE PROGRESSO (Se for essa a receita ativa)
    if (is_crafting && selected_recipe_idx == i) {
        var _bx = x_pos + width - 110;
        var _by = _dy + 15;
        draw_set_color(c_dkgray);
        draw_rectangle(_bx, _by, _bx + 100, _by + 20, false);
        
        var _pct = craft_progress / _r.craft_time;
        draw_set_color(c_yellow);
        draw_rectangle(_bx, _by, _bx + (100 * _pct), _by + 20, false);
    }
    // 5. BOTÃO CRAFT (Se não estiver craftando nada)
    else if (!is_crafting) {
        var _bx = x_pos + width - 80;
        var _by = _dy + 10;
        
        draw_set_color(c_green);
        draw_rectangle(_bx, _by, _bx + 60, _by + 30, false);
        draw_set_color(c_black);
        draw_text(_bx + 10, _by + 8, "CRAFT");
        
        // --- INTERAÇÃO DO BOTÃO ---
        if (_click) {
            if (_mx >= _bx && _mx <= _bx + 60 && _my >= _by && _my <= _by + 30) {
                
                // VERIFICA SE PODE CRAFTAR (CHECKAGEM DE INGREDIENTES)
                var _can_craft = true;
                for(var k=0; k < array_length(_r.ingredients); k++) {
                    var _ing = _r.ingredients[k];
                    if (inventory_count(_ing.item_id) < _ing.amount) {
                        _can_craft = false;
                        break;
                    }
                }
                
                // SE PUDER, INICIA O PROCESSO NO STEP EVENT
                if (_can_craft) {
                    is_crafting = true;
                    selected_recipe_idx = i;
                    craft_progress = 0;
                    
                    // Verifica se existe craft_time, senão usa 90 (1,5 segundo)
                    if (variable_struct_exists(_r, "craft_time")) {
                        craft_max_time = _r.craft_time;
                    } else {
                        craft_max_time = 90; // Valor padrão de segurança
                    }
                }
            }
        }
    }
}