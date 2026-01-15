/// @description Float & Decay
y -= float_speed;
timer--;

if (timer <= 0) {
    instance_destroy();
}