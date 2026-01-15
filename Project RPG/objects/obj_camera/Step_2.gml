/// @description Seguir Jogador

// Verifica se o alvo existe para evitar crash
if (instance_exists(target)) {
    // 1. Movemos x e y da câmera suavemente em direção ao player
    x = lerp(x, target.x + 16, smooth_speed); // +16 para centralizar no sprite 32x32
    y = lerp(y, target.y + 16, smooth_speed);
}

// 2. Pegar tamanho da câmera atual
var _cam_w = camera_get_view_width(view_camera[0]);
var _cam_h = camera_get_view_height(view_camera[0]);

// 3. Clamping (Impedir que a câmera mostre fora da sala)
// A posição da view é o topo-esquerdo, então subtraímos metade da largura/altura do centro (x,y)
var _view_x = x - _cam_w * 0.5;
var _view_y = y - _cam_h * 0.5;

// Clamp final
_view_x = clamp(_view_x, 0, room_width - _cam_w);
_view_y = clamp(_view_y, 0, room_height - _cam_h);

// 4. Aplica a posição final na câmera
camera_set_view_pos(view_camera[0], _view_x, _view_y);