/// @description Interação Híbrida

// Efeito Visual
float_offset = dsin(current_time / 5) * 3;
y = anchor_y + float_offset;

// Interação
if (mouse_check_button_pressed(mb_right)) {
    if (position_meeting(mouse_x, mouse_y, id)) {
        var _player = instance_nearest(x, y, obj_player);
        if (_player != noone && point_distance(x, y, _player.x, _player.y) < 48) {
            
            // --- AQUI ESTA A MUDANCA FIXA DE ID ---
            // Envia 'my_id' (ex: 30001) em vez de 'object_index'
            if (my_id != -1) {
                var _added = inventory_add(my_id, 1); 
                
                if (_added) {
                    instance_destroy();
                }
            } else {
                show_message("ERRO: Item sem ID definido!");
            }
        }
    }
}