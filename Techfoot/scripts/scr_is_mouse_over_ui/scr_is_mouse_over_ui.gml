function scr_is_mouse_over_ui(){
    var _mx = device_mouse_x_to_gui(0);
    var _my = device_mouse_y_to_gui(0);
    
    // Retorna a instância de UI sob o mouse (Requer Mask no objeto!)
    var _ui = instance_position(_mx, _my, par_ui_window);
    
    if (_ui != noone) {
        // Verifica se a janela está visível antes de bloquear
        if (variable_instance_exists(_ui, "is_visible") && !_ui.is_visible) return false;
        if (variable_instance_exists(_ui, "chat_visible") && !_ui.chat_visible) return false;
        
        // Janela existe e é visível -> Bloqueia
        return true;
    }
    return false;
}