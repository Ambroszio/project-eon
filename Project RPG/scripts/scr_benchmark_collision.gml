/// @function scr_benchmark_collision()
/// @description Benchmarks the cost of collision checking vs variable reading
function scr_benchmark_collision() {
    var _start_time = get_timer();
    var _iterations = 100000;

    // Baseline: Collision check
    for (var i = 0; i < _iterations; i++) {
        var _check = position_meeting(mouse_x, mouse_y, self);
    }

    var _collision_time = get_timer() - _start_time;
    show_debug_message("Collision Check Time (100k ops): " + string(_collision_time) + " microseconds");

    _start_time = get_timer();

    // Optimized: Variable check
    var _is_hovered = false; // Simulate pre-calculated state
    for (var i = 0; i < _iterations; i++) {
        var _check = _is_hovered;
    }

    var _variable_time = get_timer() - _start_time;
    show_debug_message("Variable Read Time (100k ops): " + string(_variable_time) + " microseconds");

    show_debug_message("Speedup Factor: " + string(_collision_time / _variable_time));
}
