/// @description Refresh Recipe List

recipes_to_show = [];

// Se não tiver receitas globais, sai
if (!variable_global_exists("recipes")) exit;

// Varre todas as receitas do jogo
for (var i = 0; i < array_length(global.recipes); i++) {
    var _r = global.recipes[i];
    
    // Verifica se a receita tem estação definida
    if (variable_struct_exists(_r, "station")) {
        // Se bater com a estação desta janela
        if (_r.station == current_station) {
            array_push(recipes_to_show, _r);
       }
        // Se quiser debugar qual receita está errada, descomente abaixo:
    // else { show_debug_message("Receita com erro (sem station) no index: " + string(i)); }

    }
}
    