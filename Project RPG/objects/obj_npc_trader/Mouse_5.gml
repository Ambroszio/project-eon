/// @description Verificar Pedidos e Entregar

// Verifica distância para não interagir de longe
if (point_distance(x, y, obj_player.x, obj_player.y) < 64) {
    
    var _found_order = false;
    
    // Varre o inventário procurando itens que sejam PEDIDOS
    for (var i = 0; i < array_length(global.inventory); i++) {
        var _slot = global.inventory[i];
        
        // Pula slots vazios
        if (_slot.id == -1) continue;
        
        // Pega o Objeto (Asset) baseado no ID numérico
        var _obj_asset = get_object_from_id(_slot.id);
        
        // Segurança: Se o ID não retornou um objeto válido, pula
        if (_obj_asset == noone) continue;
        
        // Verifica Herança: Esse item é filho de par_order_scroll?
        if (object_is_ancestor(_obj_asset, par_order_scroll) || _obj_asset == par_order_scroll) {
            
            // --- É UM PEDIDO! ---
            
            // Cria instância temporária invisível para ler os dados do Create Event do filho
            var _temp_inst = instance_create_depth(0,0,0, _obj_asset);
            _temp_inst.visible = false; 
            
            var _req_id = _temp_inst.requested_item_id;
            var _req_amt = _temp_inst.requested_amount;
            var _r_gold = _temp_inst.reward_gold;
            var _r_xp = _temp_inst.reward_char_xp;
            var _order_name = _temp_inst.name;
            
            instance_destroy(_temp_inst); // Destroi imediatamente após ler
            
            // 2. VERIFICA SE O PLAYER TEM O MATERIAL NECESSÁRIO
            // Usa a helper function que criamos no script
            if (inventory_count(_req_id) >= _req_amt) {
                
                // --- SUCESSO ---
                
                // Remove o Pergaminho do Pedido (Slot atual do loop)
                // Nota: Usamos inventory_remove passando ID para ser seguro
                inventory_remove(_slot.id, 1); 
                
                // Remove os Materiais exigidos
                inventory_remove(_req_id, _req_amt);
                
                // Recompensas
                global.gold += _r_gold;
                // Exemplo de chamada de XP (ajuste para seu script real)
                if (script_exists(asset_get_index("scr_gain_skill_xp"))) {
                     scr_gain_skill_xp("general", _r_xp); // Correto (Skill Key, Quantidade)
                }
                
                show_message(_order_name + " Completado!\n+" + string(_r_gold) + " Ouro\n+" + string(_r_xp) + " XP");
                _found_order = true;
                break; // Para o loop (entregou um, encerra por agora)
                
            } else {
                // Achou o pedido, mas faltam materiais
                show_message("Para completar '" + _order_name + "', você precisa de:\n" + string(_req_amt) + "x [Item ID " + string(_req_id) + "]");
                _found_order = true;
                break;
            }
        }
    }
    
    if (!_found_order) {
        show_message("Você não possui nenhum Pedido de Trabalho (Order Scroll) na mochila.");
    }
} else {
    // Feedback visual se estiver longe
    // instance_create_layer(x, y-40, "GUI", obj_floating_text, {text: "Too far!", color: c_red});
}