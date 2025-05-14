$fn = 100;

Clip(23, 25, 15, 15, 3);

module Clip(inner_radius, outer_radius, ear_length, height, ear_hole_size) {
    radius_difference = outer_radius - inner_radius;

    difference() { // Cut out the ear holes from the main object
        linear_extrude(height) {
            difference() { // Cut out the inner circle from the outer, and then cut in half
                circle(r = outer_radius);
                circle(r = inner_radius);
                translate([-outer_radius, 0, 0]) {
                    square([outer_radius * 2, outer_radius]);
                }
            }
            
            // Add the first ear *(put into a sub module)*
            translate([-(inner_radius + ear_length + radius_difference), 0, 0]) {
                square([ear_length + radius_difference, radius_difference]);
            }
            
            // Add the second ear *(put into a sub module)*
            translate([inner_radius, 0, 0]) {
                square([ear_length + radius_difference, radius_difference]);
            }
        }

        ClipEarHoles(outer_radius, ear_length, height, ear_hole_size);

    }
}

module SetClipEarHoles(direction, outer_radius, ear_length, height, ear_hole_size) {
    translate([direction * (outer_radius + ear_length / 2), 5, height / 2]) { // *Change 5 to be radius_difference*
        rotate([90, 0, 0]) {
            color("#f5425d") {
                linear_extrude(5) { // *Change 5 to be radius_difference*
                    circle(r = ear_hole_size);
                }
            }
        }
    }
}

module ClipEarHoles(outer_radius, ear_length, height, ear_hole_size) {
    for (direction = [-1, 1]) {
        SetClipEarHoles(direction, outer_radius, ear_length, height, ear_hole_size);
    }
}