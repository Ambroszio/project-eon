draw_self();

// Barra de HP simples
var _pc = (hp / max_hp) * 100;
draw_healthbar(x, y - 10, x + 32, y - 5, _pc, c_black, c_red, c_green, 0, true, true);