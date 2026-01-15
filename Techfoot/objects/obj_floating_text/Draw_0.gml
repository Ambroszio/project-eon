/// @description Desenha com Outline
draw_set_font(fnt_dialogue); // Use uma fonte legível se tiver (fnt_dialogue)
draw_set_halign(fa_center);
draw_set_valign(fa_middle);
draw_set_alpha(alpha);

// Efeito Outline Simples (Desenha preto em volta)
draw_set_color(c_black);
draw_text(x+1, y, text);
draw_text(x-1, y, text);
draw_text(x, y+1, text);
draw_text(x, y-1, text);

// Texto Principal
draw_set_color(color);
draw_text(x, y, text);

// Reset
draw_set_alpha(1);
draw_set_halign(fa_left);
draw_set_valign(fa_top);