/// @description Animação
y += vspeed;
alpha -= 0.02; // Desaparece gradualmente

if (alpha <= 0) {
    instance_destroy();
}