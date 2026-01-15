/// @function scr_is_mouse_over_ui()
/// @description Retorna true se o mouse estiver sobre qualquer objeto filho de par_ui_window
//function scr_is_mouse_over_ui(){
//    var _mx = device_mouse_x_to_gui(0);
//    var _my = device_mouse_y_to_gui(0);
//    
//    // Verifica colisão com qualquer janela de UI na camada GUI
//    // IMPORTANTE: Os objetos de UI precisam ter um SPRITE definido para isso funcionar!
//    var _ui = instance_position(_mx, _my, par_ui_window);
//    
//    if (_ui != noone) {
//        // Se a janela tiver uma variável 'is_visible' e for false, ignoramos ela
//        if (variable_instance_exists(_ui, "is_visible") && !_ui.is_visible) { // Mudei para is_visible pra bater com seu chat
//             return false;
//        }
//        if (variable_instance_exists(_ui, "chat_visible") && !_ui.chat_visible) { // Caso use chat_visible
//             return false;
//        }
//        return true; 
//    }
//    
//    return false;
//}