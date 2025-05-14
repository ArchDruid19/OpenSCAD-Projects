include <../data/stepperplate_global_consts.scad>;
include <stepperplate_bottom_shapes.scad>;
include <stepperplate_bottom_translations.scad>;
include <../data/stepperplate_functions.scad>;
$fn = 50;

module bottomConnectedShape() {
    difference() {
        union() {
            baseplateTs();
            bottomPlateShape();
        }
        stepperHoleTs();
        earTs();
        mountingScrewHoleTs();
        stepperConnectorTs();
    }
}
// Stepper motor holder shape
bottomConnectedShape();
