use <../stepperplate_bottom/stepperplate_bottom.scad>;
include <../data/stepperplate_global_consts.scad>;
include <../data/stepperplate_functions.scad>;
include <stepperplate_cap_shapes.scad>;
include <stepperplate_cap_translations.scad>;
$fn = 50;

// Stepper motor holder shape

rotate([0, 180, 180]) {
    translate([0, 0, -total_part_h - top_cap_h]) {
        topConnectedShape();
    }
}

module topConnectedShape() {
    difference() {
        union() {
            stepperPlateProjection(top_cap_h);
            stepperPlateCapFillingTs();
            stepperPlateCapConnectorLenTs();
            //capStandsTs();
        }

        stepperPlateCapShaftHoleTs();
        machineScrewHoleBoreTs();

    }

//modularConnectionCutout();
//translate([0, 0, -10]) {
//stepperPlateCapFillingTs();
//stepperPlateCapShaftHoleTs();
//}
}
