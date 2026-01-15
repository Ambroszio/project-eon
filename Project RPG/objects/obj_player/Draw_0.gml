/// @description HUD Overhead (Gathering Bar Added)

draw_self();

// 1. BARRAS DE VIDA (HP/MANA)
if (show_overhead_bars) {
    var _w = 40; var _h = 6;
    var _x = x - _w/2; var _y = bbox_top - 15;
    
    // HP
    draw_set_color(c_black); draw_rectangle(_x-1, _y-1, _x+_w+1, _y+_h+1, false);
    draw_set_color(c_red); draw_rectangle(_x, _y, _x + (_w * (hp/max_hp)), _y+_h, false);
    
    // Mana
    _y += 8;
    draw_set_color(c_black); draw_rectangle(_x-1, _y-1, _x+_w+1, _y+_h+1, false);
    draw_set_color(c_blue); draw_rectangle(_x, _y, _x + (_w * (mana/max_mana)), _y+_h, false);
}

// 2. BARRA DE GATHERING (NOVA)
if (state == "GATHERING" && instance_exists(target_resource)) {
    var _w = 50; var _h = 8;
    var _x = x - _w/2;
    var _y = bbox_top - 40; // Bem acima
    
    // Background
    draw_set_color(c_black); draw_rectangle(_x-1,_y-1,_x+_w+1,_y+_h+1, false);
    
    // Fill
    var _pct = gather_timer / target_resource.gather_time;
    draw_set_color(c_lime);
    draw_rectangle(_x, _y, _x + (_w * _pct), _y+_h, false);
    
    // Text "Gathering..." (Opcional)
    // draw_set_halign(fa_center); draw_set_color(c_white); draw_text(x, _y-12, "Coletando...");
}