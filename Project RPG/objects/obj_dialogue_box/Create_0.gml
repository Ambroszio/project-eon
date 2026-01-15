/// @description Inicializar Variáveis de Texto e GUI
// Variáveis básicas
text_to_show = "";
current_text = "";
char_index = 0;
text_speed = 0.5; // Velocidade do texto (0.5 = 1 letra a cada 2 frames)

// Configuração da GUI (Posicionamento)
var _gui_w = display_get_gui_width();
var _gui_h = display_get_gui_height();

// Caixa na parte inferior (margin de 20px)
box_height = 150;
box_width = _gui_w - 40;
box_x = 20;
box_y = _gui_h - box_height - 20;

padding = 15; // Espaço interno do texto