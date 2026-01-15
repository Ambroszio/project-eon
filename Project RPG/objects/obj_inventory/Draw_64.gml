draw_set_font(-1);

// --- HELPER FUNCTION: Desenhar Slot ---
var _draw_slot = function(_x, _y, _data) {
    // 1. Fundo do Slot
    // Tenta usar spr_slot se existir, senão usa quadrado cinza escuro
    if (sprite_exists(asset_get_index("spr_slot"))) {
        draw_sprite(asset_get_index("spr_slot"), 0, _x, _y);
    } else {
        draw_set_color(c_dkgray);
        draw_rectangle(_x, _y, _x+40, _y+40, false); // Preenchido
    }
    
    // Borda (Sempre desenha para garantir definição)
    draw_set_color(c_gray);
    draw_rectangle(_x, _y, _x+40, _y+40, true);
    
    // 2. Item
    if (_data != noone) {
        var _db = global.item_db[$ _data.item_id];
        if (_db != undefined) {
            // Desenha Sprite do Item
            draw_sprite(_db.sprite, 0, _x+4, _y+4);
            
            // Quantidade
            if (_data.quantity > 1) {
                draw_set_color(c_white);
                draw_set_halign(fa_right);
                draw_text(_x+38, _y+24, string(_data.quantity));
                draw_set_halign(fa_left);
            }
        }
    }
};

// --- A. DESENHAR BACKPACK ---
for (var i = 0; i < inv_slots; i++) {
    var _col = i % inv_cols; var _row = i div inv_cols;
    var _sx = inv_ui_x + _col*inv_cell_size; var _sy = inv_ui_y + _row*inv_cell_size;
    
    _draw_slot(_sx, _sy, backpack[i]);
}

// --- B. DESENHAR EQUIPAMENTO ---
for (var i = 0; i < 8; i++) {
    _draw_slot(equip_ui_pos[i].x, equip_ui_pos[i].y, equipment[i]);
}

// --- C. DESENHAR LOOT WINDOW (Se aberta) ---
if (loot_source != noone) {
    var _l_items = loot_source.container;
    
    // Fundo da Janela de Loot
    draw_set_color(c_black); draw_set_alpha(0.8);
    draw_rectangle(loot_ui_x-5, loot_ui_y-20, loot_ui_x+(4*40)+5, loot_ui_y+(2*40)+5, false);
    
    draw_set_alpha(1); draw_set_color(c_white);
    draw_text(loot_ui_x, loot_ui_y-18, loot_source.name);
    
    for (var i = 0; i < 8; i++) {
        var _col = i % 4; var _row = i div 4;
        var _sx = loot_ui_x + _col*inv_cell_size; var _sy = loot_ui_y + _row*inv_cell_size;
        
        _draw_slot(_sx, _sy, _l_items[i]);
    }
}

// --- D. HELD ITEM (Arrastando) ---
if (held_slot_data != noone) {
    var _db = global.item_db[$ held_slot_data.item_id];
    if (_db != undefined) {
        draw_sprite(_db.sprite, 0, device_mouse_x_to_gui(0)-16, device_mouse_y_to_gui(0)-16);
    }
}

// --- E. TOOLTIPS ---
var _hover = noone;
var _mx = device_mouse_x_to_gui(0); 
var _my = device_mouse_y_to_gui(0);

// Check Backpack
for (var i = 0; i < inv_slots; i++) {
    var _col = i % inv_cols; var _row = i div inv_cols;
    var _sx = inv_ui_x + _col*inv_cell_size; var _sy = inv_ui_y + _row*inv_cell_size;
    if (point_in_rectangle(_mx, _my, _sx, _sy, _sx+40, _sy+40)) _hover = backpack[i];
}

// Check Equip (se não achou na backpack)
if (_hover == noone) {
    for (var i = 0; i < 8; i++) {
        var _pos = equip_ui_pos[i];
        if (point_in_rectangle(_mx, _my, _pos.x, _pos.y, _pos.x+40, _pos.y+40)) _hover = equipment[i];
    }
}

// Check Loot (se não achou nos outros e loot está aberto)
if (_hover == noone && loot_source != noone) {
    var _l_items = loot_source.container;
    for (var i = 0; i < 8; i++) {
        var _col = i % 4; var _row = i div 4;
        var _sx = loot_ui_x + _col*inv_cell_size; var _sy = loot_ui_y + _row*inv_cell_size;
        if (point_in_rectangle(_mx, _my, _sx, _sy, _sx+40, _sy+40)) _hover = _l_items[i];
    }
}

// Draw Tooltip
if (_hover != noone) {
    var _db = global.item_db[$ _hover.item_id];
    
    if (_db != undefined) {
        var _title = _db.name;
        var _color = _db.rarity;
        
        var _txt = "\n" + _db.description;
        _txt += "\nPrice: " + string(_db.price) + "g";
        if (variable_struct_exists(_db.stats, "attack")) _txt += "\nAtk: " + string(_db.stats.attack);
        if (variable_struct_exists(_db.stats, "defense")) _txt += "\nDef: " + string(_db.stats.defense);
        
        var _w = max(string_width(_title), string_width(_txt)) + 16;
        var _h = string_height(_title) + string_height(_txt) + 16;
        var _tx = _mx + 16; var _ty = _my + 16;
        
        // Fundo Tooltip
        draw_set_color(c_black); draw_set_alpha(0.9);
        draw_roundrect(_tx, _ty, _tx+_w, _ty+_h, false);
        
        // Borda Tooltip (Cor da Raridade)
        draw_set_color(_color); draw_set_alpha(1);
        draw_roundrect(_tx, _ty, _tx+_w, _ty+_h, true);
        
        // Texto
        draw_text(_tx+8, _ty+8, _title);
        draw_set_color(c_white);
        draw_text(_tx+8, _ty+24, _txt);
    }
}