/// @description Teleportar
if (target_room != noone) {
    // Move o jogador para a posição de destino
    // Como o player é persistente, essas coordenadas valerão na nova sala
    other.x = target_x;
    other.y = target_y;
    
    // Reseta o pathfinding do player para ele não tentar voltar
    with (other) {
        path_end();
        target_enemy = noone;
        target_interactable = noone;
        state = "IDLE";
    }
    
    // Troca de Sala
    room_goto(target_room);
}