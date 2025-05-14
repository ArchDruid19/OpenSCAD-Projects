module stepperPlateCapFillingTs() {
    translate([baseplate_half_l, -baseplate_half_l, 0]) {
        stepperPlateCapFillingShape(top_cap_h);
    }
}

module stepperPlateCapShaftHoleTs() {
    offset_from_stepper_hole = -1.5 / 2;
    translate([baseplate_half_l, -baseplate_half_l, 0]) {
        translate([0, ((stepper_cyn_d / 2) - shaft_connector_d / 2) - 1.5, 0]) {
            stepperPlateCapShaftHoleShape(top_cap_h);
        }
    }
}

module machineScrewHoleBoreTs() {
    translate([baseplate_half_l, -baseplate_half_l, 0]) {
        for (direction = [false, true]) {
            translate([getStepperScrewHoleLocation(direction, m_screw_bore_hole_size, 0.5), 0, 0]) {
                boreShape(direction, top_cap_h);
            }
        }
    }
}

module stepperPlateCapConnectorLenTs() {
    connector_h = 4;
    translate([getMidpoint(baseplate_half_l, connector_square_l), -baseplate_l - getRadius(baseplate_fillet), connector_h - top_cap_h]) {
    linear_extrude(connector_h) {

     stepperPlateCapBaseConnector();


     }
    }
}

module capStandsTs() {
    translate([-6, 6, 0]) {
    rotate([0, 0, 270]) {
        capStandsShape();
        }
      
    }
}
