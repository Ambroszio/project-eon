/// @function scr_is_input_blocked()
/// @description Verifica se alguma UI interativa está aberta para bloquear movimento
function scr_is_input_blocked() {

    // 1. Chat (Digitando)
    if (instance_exists(obj_chat_ui) && obj_chat_ui.is_typing) return true;

    // 2. Crafting UI
    if (instance_exists(obj_crafting_ui)) return true;

    // 3. Inventário (Assumindo que está "aberto" se estiver visível,
    // já que o objeto é persistente em muitos sistemas,
    // mas se for criado/destruído, instance_exists basta)
    if (instance_exists(obj_inventory)) {
        // Se o objeto tem controle de visibilidade
        if (variable_instance_exists(obj_inventory, "visible") && obj_inventory.visible) {
            return true;
        }
    }

    // Adicione outras UIs aqui (QuestLog, CharacterPanel, etc)
    // if (instance_exists(obj_quest_log)) return true;

    return false;
}
