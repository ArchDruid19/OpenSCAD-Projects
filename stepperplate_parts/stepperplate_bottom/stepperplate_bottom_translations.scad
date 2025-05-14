module baseplateTs() {
    translate([0, 0, bottomplate_h]) {
        baseplateShape(baseplate_fillet);
    }
}

// This refers to the back port where the wires come out
module stepperConnectorTs() {
    // Cut length
    translate([(getMidpoint(baseplate_half_l, connector_square_l)), (baseplate_l) - (connector_square_l - connector_square_overhang), total_part_h - wire_protector_cut_h]) {
        stepperConnectorLenShape();
    }
    // Z axis cut 
    translate([getMidpoint(baseplate_half_l, connector_square_l), (baseplate_l) - 7.0, bottomplate_h]) {
        stepperConnectorHShape();
    }
}

module earTs() {
    translate([-baseplate_fillet / 2, getMidpoint(baseplate_half_l, ear_cut_w), getEarCutDepth()]) {
        earShape();
    }
    translate([baseplate_half_l, baseplate_half_l, total_part_h]) {
        for (direction = [false, true]) {
            translate([getStepperScrewHoleLocation(direction, ear_screw_hole_d, 0.5), 0, -ear_screw_hole_h]) {
                earScrewHoleShape(ear_screw_hole_h);
            }
        }
    }
}

module stepperHoleTs() {
    translate([0, 0, bottomplate_h]) {
        translate([baseplate_half_l, baseplate_half_l, 0]) {
            stepperHoleShape();
        }
    }
}

module mountingScrewHoleTs() {
    translate([mounting_screw_offset, mounting_screw_offset, 0]) {
        earScrewHoleShape(total_part_h);
        translate([0, getMountingScrewLocation(), 0]) {
            earScrewHoleShape(total_part_h);
        }
        translate([getMountingScrewLocation(), 0, 0]) {
            earScrewHoleShape(total_part_h);
            translate([0, getMountingScrewLocation(), 0]) {
                earScrewHoleShape(total_part_h);
            }
        }
    }
}
