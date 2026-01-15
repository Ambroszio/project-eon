/// @description Desenha com Sombra e Outline (Opcional)

// Desenha a sombra circular simples embaixo
draw_sprite_ext(spr_shadow_small, 0, x, anchor_y + 4, 1, 1, 0, c_white, 0.5);

// Desenha o sprite do item flutuando
draw_self();