/// @description Close
if (keyboard_check_pressed(vk_escape) || (keyboard_check(vk_control) && keyboard_check_pressed(ord("S")))) {
    instance_destroy();
}