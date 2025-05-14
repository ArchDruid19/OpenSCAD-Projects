function getMidpoint(half_length, shape_width) = half_length - (shape_width / 2);

// All holes are 2% bigger to account for clearances
function getClearanceSize(size, percentage_int) = size * percentage_int;

function getRadius(diameter) = diameter / 2;

function getEarCutDepth() = total_part_h - ear_cut_h;

function getMountingScrewLocation() = baseplate_l - mounting_screw_offset * 2;

function getStepperScrewHoleLocation(direction, size, hole_offset) =
let (
    pos_neg_direction = direction ? 1 : -1,
    screw_offset = direction ? -hole_offset : hole_offset,
    stepper_radius = getRadius(stepper_cyn_d),
    ear_screw_radius = getRadius(size),
    mid_term = (baseplate_half_l - getRadius(stepper_cyn_d)) / 2
)
direction ?
    (getRadius(stepper_cyn_d) + ((baseplate_half_l - getRadius(stepper_cyn_d)) / 2) + getRadius(ear_screw_hole_d) - hole_offset) :
    (-getRadius(stepper_cyn_d) - ((baseplate_half_l - getRadius(stepper_cyn_d)) / 2) - getRadius(ear_screw_hole_d) + hole_offset);

function getTotalPartHeight() = total_stepper_h + bottomplate_h;
