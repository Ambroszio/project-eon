/// @description Init Chat & Input
event_inherited(); // Herda Drag

// Configs Específicas
width = 400; height = 250;
x_pos = 10; y_pos = display_get_gui_height() - height - 10;
// Atualiza pos herdada
x = x_pos; y = y_pos;

channels = ["ALL", "CHAT", "COMBAT", "LOOT"];
current_tab = 0;
messages = [];
max_messages = 50;
is_visible = true;

// Input System
is_typing = false;
input_text = "";
cursor_blink = 0;

add_log = function(_text, _color, _channel) {
    if (_channel < 0) _channel = 1;
    array_insert(messages, 0, {text:_text, color:_color, channel:_channel});
    if (array_length(messages) > max_messages) array_pop(messages);
};

global.chat_ui = self;