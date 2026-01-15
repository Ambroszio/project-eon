function scr_is_mouse_over_ui(){
    var _mx = device_mouse_x_to_gui(0);
    var _my = device_mouse_y_to_gui(0);
    
    // Retorna true se o mouse estiver sobre QUALQUER janela filha de par_ui_window
    // Requer que os objetos tenham Sprite (Collision Mask) definido!
    if (position_meeting(_mx, _my, par_ui_window)) {
        return true;
    }

    return false;
}
