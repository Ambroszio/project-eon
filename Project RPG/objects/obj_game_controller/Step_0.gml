/// @description Global Controls & Input

// --- Toggle Skills Menu (Ctrl + S) ---
if (keyboard_check(vk_control) && keyboard_check_pressed(ord("S"))) {
    if (instance_exists(obj_skills_ui)) {
        instance_destroy(obj_skills_ui);
    } else {
        // Cria em profundidade bem baixa para garantir que fique na frente de tudo
        instance_create_depth(0, 0, -10000, obj_skills_ui); 
    }
}