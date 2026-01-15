/// @description Drag + Input Logic

// 1. Toggle Visible
if (keyboard_check(vk_control) && keyboard_check_pressed(ord("L"))) is_visible = !is_visible;

if (!is_visible) exit;

// 2. Logic Herdado (Drag)
// Só permite arrastar se NÃO estiver num botão de aba
var _my = device_mouse_y_to_gui(0);
var _mouse_on_tabs = (_my >= y_pos - 24 && _my <= y_pos);

if (!_mouse_on_tabs) {
    event_inherited(); // Chama lógica de drag do Pai
}

// 3. Abas Click (Prioridade sobre Drag)
if (mouse_check_button_pressed(mb_left) && _mouse_on_tabs) {
    var _mx = device_mouse_x_to_gui(0);
    var _tab_w = width / array_length(channels);
    if (_mx >= x_pos && _mx <= x_pos + width) {
        var _idx = floor((_mx - x_pos) / _tab_w);
        current_tab = clamp(_idx, 0, array_length(channels)-1);
    }
}

// 4. Input Logic (Enter)
if (keyboard_check_pressed(vk_enter)) {
    if (!is_typing) {
        is_typing = true;
        keyboard_string = "";
        input_text = "";
    } else {
        // Enviar Mensagem
        if (input_text != "") {
            add_log("Player: " + input_text, c_white, 1);
            
            // --- SPAWN BUBBLE FEATURE ---
            if (instance_exists(obj_player)) {
                var _bub = instance_create_layer(obj_player.x, obj_player.bbox_top - 20, "Instances", obj_chat_bubble);
                _bub.text = input_text;
                _bub.owner = obj_player;
            }
            // ---------------------------
        }
        is_typing = false;
    }
}

if (is_typing) {
    if (string_length(keyboard_string) > 40) keyboard_string = string_copy(keyboard_string, 1, 40);
    input_text = keyboard_string;
}