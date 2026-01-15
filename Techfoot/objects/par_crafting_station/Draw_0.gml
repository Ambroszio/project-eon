draw_self();
// Opcional: Nome da estação ao passar o mouse
if (position_meeting(mouse_x, mouse_y, id)) {
    draw_set_halign(fa_center);
    draw_text(x, y-40, name);
    draw_set_halign(fa_left);
}