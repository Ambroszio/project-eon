/// @description Render Chat + Input
if (!is_visible) exit;

draw_set_font(-1);

// Fundo
draw_set_color(c_black); draw_set_alpha(0.7);
draw_rectangle(x_pos, y_pos, x_pos+width, y_pos+height, false);

// Abas
var _tab_h = 24;
var _tab_w = width / array_length(channels);
for (var i=0; i<array_length(channels); i++) {
    var _tx = x_pos + i*_tab_w; var _ty = y_pos - _tab_h;
    if (i==current_tab) { draw_set_color(c_dkgray); draw_set_alpha(0.9); }
    else { draw_set_color(c_black); draw_set_alpha(0.6); }
    draw_rectangle(_tx, _ty, _tx+_tab_w, _ty+_tab_h, false);
    draw_set_color(c_white); draw_set_alpha(1);
    draw_text(_tx+10, _ty+4, channels[i]);
    draw_rectangle(_tx, _ty, _tx+_tab_w, _ty+_tab_h, true);
}

// Mensagens (ScrollArea)
var _list_h = height - 10;
// Se estiver digitando, encolhe a lista
if (is_typing) _list_h -= 30;

var _draw_y = y_pos + _list_h - 20;

for (var i=0; i<array_length(messages); i++) {
    var _msg = messages[i];
    if (current_tab == 0 || _msg.channel == current_tab) {
        draw_set_color(_msg.color);
        draw_text(x_pos+10, _draw_y, _msg.text);
        _draw_y -= 18;
    }
    if (_draw_y < y_pos) break;
}

// Input Box (Só se estiver digitando)
if (is_typing) {
    var _iy = y_pos + height - 25;
    draw_set_color(c_dkgray);
    draw_rectangle(x_pos+5, _iy, x_pos+width-5, _iy+20, false);
    draw_set_color(c_white);
    draw_text(x_pos+10, _iy+2, input_text + (current_time % 1000 < 500 ? "|" : ""));
}