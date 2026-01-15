/// @function scr_grid_place_meeting(target_grid_x, target_grid_y)
/// @description Verifica se uma posição no grid está livre de paredes.
/// @param {real} _x Posição X pixels ou Grid X (vamos usar pixels alinhados ao grid para simplificar check)
/// @param {real} _y Posição Y pixels ou Grid Y

function scr_grid_place_meeting(_target_x, _target_y){
    // Verifica se na posição alvo existe alguma colisão com o obj_wall
    // Note: _target_x e _target_y devem ser as coordenadas PIXEL do topo-esquerdo do tile
    
    // meeting retorna true se houver colisão
    if (place_meeting(_target_x, _target_y, obj_wall)) {
        return true; // Tem parede, não pode andar
    }
    
    return false; // Livre
}