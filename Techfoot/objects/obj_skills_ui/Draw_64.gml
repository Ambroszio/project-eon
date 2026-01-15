/// @description Visualizer (Corrigido)

draw_set_font(-1);

// Window
draw_set_color(c_black); draw_set_alpha(0.85);
draw_rectangle(x_pos, y_pos, x_pos+width, y_pos+height, false);
draw_set_alpha(1);
draw_set_color(c_aqua); draw_rectangle(x_pos, y_pos, x_pos+width, y_pos+height, true);

// Header
draw_set_halign(fa_center);
draw_text(x_pos + width/2, y_pos + 10, "SKILLS & STATS");
draw_line(x_pos+20, y_pos+35, x_pos+width-20, y_pos+35);

// --- LEFT COLUMN (STATS) ---
var _lx = x_pos + 20;
var _ly = y_pos + 50;
draw_set_halign(fa_left);

if (instance_exists(obj_player)) {
    var _p = obj_player;
    draw_set_color(c_white);
    draw_text(_lx, _ly, "Level: " + string(_p.level));
    draw_text(_lx, _ly+20, "HP: " + string(_p.hp) + "/" + string(_p.max_hp));
    draw_text(_lx, _ly+40, "Mana: " + string(_p.mana) + "/" + string(_p.max_mana));
    // Se tiver stamina/cap definidos no create, descomente:
    // draw_text(_lx, _ly+60, "Stamina: " + string(_p.stamina));
    // draw_text(_lx, _ly+80, "Cap: " + string(_p.capacity));
    draw_text(_lx, _ly+100, "Atk: " + string(_p.final_attack));
    draw_text(_lx, _ly+120, "Def: " + string(_p.defense));
}

// Divisor
draw_line(x_pos + 150, y_pos + 50, x_pos + 150, y_pos + height - 20);

// --- RIGHT COLUMN (SKILLS) ---
var _rx = x_pos + 170;
var _ry = y_pos + 50;

// FIX: Adicionado argumento _draw_x para receber _rx corretamente
var _draw_category = function(_name, _struct, _start_y, _draw_x) {
    draw_set_color(c_yellow);
    draw_text(_draw_x, _start_y, string_upper(_name));
    
    var _y_off = 20;
    var _keys = variable_struct_get_names(_struct);
    
    for (var i=0; i<array_length(_keys); i++) {
        var _k = _keys[i];
        var _skill = _struct[$ _k];
        
        draw_set_color(c_white);
        draw_text(_draw_x, _start_y + _y_off, _skill.name + ": " + string(_skill.level));
        
        // Mini Bar
        // Usa _draw_x também
        var _pct = _skill.xp / _skill.max_xp;
        draw_set_color(c_dkgray); draw_rectangle(_draw_x+120, _start_y+_y_off+4, _draw_x+200, _start_y+_y_off+12, false);
        draw_set_color(c_orange); draw_rectangle(_draw_x+120, _start_y+_y_off+4, _draw_x+120+(80*_pct), _start_y+_y_off+12, false);
        
        _y_off += 20;
    }
    return _y_off + 10; // Retorna altura usada
};

var _curr_y = _ry;

// FIX: Passando _rx como 4º argumento
if (variable_struct_exists(global, "skills")) {
    _curr_y += _draw_category("Combat", global.skills.combat, _curr_y, _rx);
    _curr_y += _draw_category("Gathering", global.skills.gather, _curr_y, _rx);
    _curr_y += _draw_category("Crafting", global.skills.craft, _curr_y, _rx);
}