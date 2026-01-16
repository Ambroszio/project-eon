/// @description Update Logic
event_inherited();

// Optimize: Check collision here instead of Draw event
is_hovered = position_meeting(mouse_x, mouse_y, self);
