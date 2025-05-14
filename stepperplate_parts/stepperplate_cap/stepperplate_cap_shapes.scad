// Stepper cap modules

m_screw_bore_hole_size = getClearanceSize(7.35, percent_const);
shaft_connector_d = getClearanceSize(9.25, percent_const);

module stepperPlateProjection(extrude_h) {
    linear_extrude(extrude_h) {
        translate([0, 0, 0.5]) {
            projection(cut = true) {
            /* Rotation keeps the cap centered with the part so the fillings and holes
                can be made */
                rotate([180, 0, 0]) {
                        bottomConnectedShape();
                }
            }
        }
    }
}

module stepperPlateCapFillingShape(extrude_h) {
    fill_square_w = 10;

    linear_extrude(extrude_h) {
        translate([0, 0, 0.5]) {
                circle(d = stepper_cyn_d);
                square([connector_square_l, fill_square_w], center = true);
        }
    }
}

module stepperPlateCapShaftHoleShape(extrude_h) {
    linear_extrude(extrude_h) {
                circle(d = shaft_connector_d);
    }
}


module boreShape(direction, extrude_h ) {
    linear_extrude(extrude_h) {
        circle(d = m_screw_bore_hole_size);
        translate([(direction ? 1 : -1) * m_screw_bore_hole_size / 4, 0, 0]) {
            square([m_screw_bore_hole_size / 2, m_screw_bore_hole_size], center = true);
        }
    }
}

module stepperPlateCapBaseConnector(square_type) {

    connector_square_w = 3;
    difference() {
    square([connector_square_l, connector_square_w]);
    translate([connector_square_l / 4, 0, 0]) {
    square([connector_square_l - 8.5, connector_square_w]);
    }
    }
}

module capStandsShape() {
    x = 10;
    y = 5;
    circ_offset = 1;
   minkowski() {
     
    polygon([[0, 0], [x, 0], [x, y], [x / 2, y], [x / 2, x], [0, x]], convexity = 2);
    translate([x / 2 + circ_offset, y + circ_offset, 0]) {
    circle( d = 6);
    }
    }

}

