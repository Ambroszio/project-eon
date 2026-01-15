// @description Configuração da Camera
target = obj_player; // Quem a câmera deve seguir
smooth_speed = 0.1;  // Velocidade de interpolação (0.01 a 1.0)

/// @description Singleton Check
// Impede duplicatas ao voltar para a Room inicial
if (instance_number(object_index) > 1) {
    instance_destroy();
    exit;
}

/// @description Singleton Check
// Impede duplicatas ao voltar para a Room inicial
if (instance_number(object_index) > 1) {
    instance_destroy();
    exit;
}