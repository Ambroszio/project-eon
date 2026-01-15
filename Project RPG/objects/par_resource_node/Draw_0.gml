/// @description Desenha self + Debug Info
draw_self();

// Opcional: Mostrar qtd restante ao passar o mouse ou sempre
if (position_meeting(mouse_x, mouse_y, self)) {
    draw_set_color(c_white);
    draw_set_halign(fa_center);
    draw_text(x, y - 40, string(quantity) + "x");
    draw_set_halign(fa_left);
}