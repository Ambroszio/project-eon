/// @description Desenhar Caixa e Texto

// 1. Desenhar o Fundo (Retângulo Preto Semitransparente)
draw_set_alpha(0.8);
draw_set_color(c_black);
draw_rectangle(box_x, box_y, box_x + box_width, box_y + box_height, false);

// 2. Resetar Alpha e Configurar Texto
draw_set_alpha(1);
draw_set_color(c_white);
draw_set_font(fnt_dialogue);
draw_set_halign(fa_left);
draw_set_valign(fa_top);

// 3. Desenhar o Texto (com quebra de linha automática)
var _text_max_w = box_width - (padding * 2);

draw_text_ext(box_x + padding, box_y + padding, current_text, -1, _text_max_w);