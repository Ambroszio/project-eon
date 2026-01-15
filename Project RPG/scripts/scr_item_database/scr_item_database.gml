 /// @function scr_init_items()
/// @description Inicializa banco de itens (Combate + Recursos).

// --- ENUMS GLOBAIS ---
enum ITEM_TYPE {
    NONE = 0,
    CONSUMABLE = 1,
    WEAPON = 2,
    ARMOR = 3,
    HELMET = 4,
    LEGS = 5,
    BOOTS = 6,
    SHIELD = 7,
    AMULET = 8,
    RING = 9,
    MATERIAL = 10
}

enum EQUIP_SLOT {
    NONE = -1,
    HEAD = 0,
    NECK = 1,
    MAIN_HAND = 2,
    BODY = 3,
    OFF_HAND = 4,
    LEGS = 5,
    FEET = 6,
    FINGER = 7
}

enum RARITY {
    COMMON = c_white,
    UNCOMMON = c_lime,
    RARE = c_aqua,
    EPIC = c_purple,
    LEGENDARY = c_orange
}

// --- CONSTRUTOR ---
function Item(_name, _desc, _spr, _type, _slot, _rarity, _price, _weight, _max_stack, _stats) constructor {
    name = _name;
    description = _desc;
    sprite = _spr;
    type = _type;
    equip_slot = _slot;
    rarity = _rarity;
    price = _price;
    weight = _weight;
    max_stack = _max_stack;
    stats = _stats;
    
    static get_color = function() { return rarity; }
}

// --- INIT DB ---
function scr_init_items() {
    global.item_db = {};
    
    // --- MOEDAS & EQUIPAMENTOS (30000-30009) ---
    global.item_db[$ 30000] = new Item("Gold Coin", "Moeda valiosa.", spr_item_potion, ITEM_TYPE.MATERIAL, EQUIP_SLOT.NONE, RARITY.COMMON, 1, 0.1, 100, {});
    global.item_db[$ 30001] = new Item("Orc Sword", "Espada bruta.", spr_item_sword, ITEM_TYPE.WEAPON, EQUIP_SLOT.MAIN_HAND, RARITY.COMMON, 50, 25.0, 1, { attack: 12, defense: 2 });
    global.item_db[$ 30002] = new Item("Sharp Orc Sword", "Corte afiado.", spr_item_sword, ITEM_TYPE.WEAPON, EQUIP_SLOT.MAIN_HAND, RARITY.RARE, 250, 24.0, 1, { attack: 18, defense: 3 });
    global.item_db[$ 30003] = new Item("Warlord Cleaver", "Lendaria.", spr_item_sword, ITEM_TYPE.WEAPON, EQUIP_SLOT.MAIN_HAND, RARITY.LEGENDARY, 5000, 30, 1, { attack: 45, defense: 10 });
    global.item_db[$ 30004] = new Item("Leather Helmet", "Capuz.", spr_item_potion, ITEM_TYPE.HELMET, EQUIP_SLOT.HEAD, RARITY.COMMON, 10, 5, 1, {def: 2});
    global.item_db[$ 30005] = new Item("Leather Armor", "Colete.", spr_item_potion, ITEM_TYPE.ARMOR, EQUIP_SLOT.BODY, RARITY.COMMON, 30, 20, 1, {def: 5});

    // --- RECURSOS PROFI (30010+) ---
    
    // 30010: Madeira
    global.item_db[$ 30010] = new Item("Wood Log", "Tora de madeira bruta.", spr_item_potion, ITEM_TYPE.MATERIAL, EQUIP_SLOT.NONE, RARITY.COMMON, 2, 5.0, 20, {});
    
    // 30011: Minério de Ferro
    global.item_db[$ 30011] = new Item("Iron Ore", "Minerio pesado.", spr_item_potion, ITEM_TYPE.MATERIAL, EQUIP_SLOT.NONE, RARITY.COMMON, 5, 8.0, 20, {});
    
    // 30012: Peixe Cru
    global.item_db[$ 30012] = new Item("Raw Fish", "Peixe fresco.", spr_item_potion, ITEM_TYPE.CONSUMABLE, EQUIP_SLOT.NONE, RARITY.COMMON, 3, 1.0, 20, { heal_hp: 5 });
    
    // 30013: Erva
    global.item_db[$ 30013] = new Item("Medicinal Herb", "Planta curativa.", spr_item_potion, ITEM_TYPE.MATERIAL, EQUIP_SLOT.NONE, RARITY.UNCOMMON, 10, 0.1, 50, {});

    show_debug_message("DB Inicializado (Resources Added).");
}