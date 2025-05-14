module baseplateShape(fillet_d) {
    linear_extrude(total_stepper_h) {
        minkowski() {
            square([baseplate_l, baseplate_l], center = true);
            translate([baseplate_half_l, baseplate_half_l, 0]) {
                circle(d = fillet_d);
            }
        }
    }
}

module bottomPlateShape() {
    linear_extrude(bottomplate_h) {
        projection() {
            baseplateShape(baseplate_fillet);
        }
    }
}

module stepperConnectorLenShape() {
    linear_extrude(wire_protector_cut_h) {
        square([connector_square_l, connector_square_l]);
    }
}

module stepperConnectorHShape() {
    linear_extrude(total_stepper_h) {
        square([connector_square_l, getClearanceSize(7.5, percent_const)]);
    }
}


module earShape() {
    linear_extrude(ear_cut_h) {
        square([baseplate_l + baseplate_fillet, ear_cut_w]);
    }
}

module stepperHoleShape() {
    linear_extrude(total_stepper_h) {
        circle(d = stepper_cyn_d);
    }
}

module earScrewHoleShape(hole_depth) {
    linear_extrude(hole_depth) {
        circle(d = ear_screw_hole_d);
    }
}

