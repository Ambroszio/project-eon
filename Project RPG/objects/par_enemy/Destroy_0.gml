/// @description Drop Loot via IDs
if (variable_instance_exists(id, "loot_table")) {
    for (var i = 0; i < array_length(loot_table); i++) {
        var _entry = loot_table[i];
        
        // _entry agora parece com: { item_id: 30001, chance: 0.5, ... }
        
        if (random(1.0) <= _entry.chance) {
            var _qty = irandom_range(_entry.min, _entry.max);
            
            // BUSCA O OBJETO NA DATABASE
            var _obj_to_spawn = get_object_from_id(_entry.item_id);
            
            if (_obj_to_spawn != noone) {
                repeat(_qty) {
                    var _rx = x + irandom_range(-16, 16);
                    var _ry = y + irandom_range(-16, 16);
                    instance_create_layer(_rx, _ry, "Instances", _obj_to_spawn);
                }
            }
        }
    }
}