/// @description HUD Fixa
var _x = 10;
var _y = 10;
var _w = 200;
var _h = 20;

if (!instance_exists(obj_player)) exit;

// HP
var _hp_pct = (obj_player.hp / obj_player.max_hp) * 100;
draw_healthbar(_x, _y, _x + _w, _y + _h, _hp_pct, c_dkgray, c_red, c_green, 0, true, true);
draw_set_color(c_white);
draw_text(_x + 5, _y + 2, string(obj_player.hp) + "/" + string(obj_player.max_hp));

// Mana
var _y2 = _y + 25;
var _mana_pct = (obj_player.mana / obj_player.max_mana) * 100;
draw_healthbar(_x, _y2, _x + _w, _y2 + _h, _mana_pct, c_dkgray, c_blue, c_aqua, 0, true, true);
draw_text(_x + 5, _y2 + 2, string(obj_player.mana) + "/" + string(obj_player.max_mana));

// Stats Info (Debug) (Desenha embaixo)
draw_text(_x, _y2 + 30, "Atk: " + string(obj_player.final_attack));
draw_text(_x + 80, _y2 + 30, "Def: " + string(obj_player.defense));