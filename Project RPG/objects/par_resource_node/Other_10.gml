/// @description Chamado quando o player minera/corta
// (Você chamaria isso no script de interação do Player)

if (can_gather) {
    if (quantity > 0) {
        // Dropa o item
        var _obj = get_object_from_id(resource_id);
        if (_obj != noone) {
            instance_create_layer(x + irandom_range(-10,10), y + irandom_range(-10,10), "Instances", _obj);
            quantity--;
            hp--;
            
            // Efeitos visuais (partículas, shake) poderiam ir aqui
        }
    }
    
    if (quantity <= 0) {
        instance_destroy();
    }
}