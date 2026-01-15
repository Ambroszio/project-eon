/// @description Typewriter Effect e Controle
// 1. Efeito Máquina de Escrever
if (char_index < string_length(text_to_show)) {
    char_index += text_speed;
    current_text = string_copy(text_to_show, 1, floor(char_index));
}

// 2. Input para Avançar/Fechar
var _key_action = keyboard_check_pressed(vk_space);

if (_key_action) {
    // Se ainda está digitando -> Mostra tudo
    if (char_index < string_length(text_to_show)) {
        char_index = string_length(text_to_show);
        current_text = text_to_show;
    }
    // Se acabou -> Fecha a caixa
    else {
        instance_destroy();
    }
}