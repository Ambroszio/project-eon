/// @function inventory_add(_item_id, _amount)
/// @description Redireciona para o obj_inventory adicionar na mochila
function inventory_add(_item_id, _amount) {
    if (instance_exists(obj_inventory)) {
        // Redireciona para a função interna do objeto
        return obj_inventory.backpack_add(_item_id, _amount); 
    }
    return _amount; // Retorna a quantidade original indicando falha
}

/// @function inventory_count(_item_id)
/// @description Pergunta ao obj_inventory quantos itens tem
function inventory_count(_item_id) {
    if (instance_exists(obj_inventory)) {
        return obj_inventory.inventory_count(_item_id);
    }
    return 0;
}

/// @function inventory_remove(_item_id, _amount)
/// @description Pede ao obj_inventory para remover itens
function inventory_remove(_item_id, _amount) {
    if (instance_exists(obj_inventory)) {
        return obj_inventory.inventory_remove(_item_id, _amount);
    }
    return false;
}

/// @function inventory_has_space()
function inventory_has_space() {
    if (instance_exists(obj_inventory)) {
        return obj_inventory.inventory_has_space();
    }
    return false;
}