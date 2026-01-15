// @description Filter Recipes
filtered_recipes = [];
for (var i=0; i<array_length(global.recipes); i++) {
    var _r = global.recipes[i];
    if (_r.station == current_station) {
        array_push(filtered_recipes, _r);
    }
}