/// @description Draw Bubble
draw_set_font(-1); // Use sua fonte padrão

width = string_width(text) + (padding * 2);
height = string_height(text) + (padding * 2);

var _x = x - (width / 2); // Centraliza
var _y = y - height;

// Sombra
draw_set_color(c_black); draw_set_alpha(0.3);
draw_roundrect(_x+2, _y+2, _x+width+2, _y+height+2, false);

// Bolha Branca
draw_set_color(c_white); draw_set_alpha(1);
draw_roundrect(_x, _y, _x+width, _y+height, false);

// Texto Preto
draw_set_color(c_black);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);
draw_text(_x + width/2, _y + height/2, text);

// Reset
draw_set_halign(fa_left); 
draw_set_valign(fa_top);
draw_set_color(c_white);