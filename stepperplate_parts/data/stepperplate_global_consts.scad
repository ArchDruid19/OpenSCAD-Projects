percent_const = 1.02;

// Baseplate and hole measurements 
stepper_cyn_d = 28.75;
baseplate_l = stepper_cyn_d + 7.5;
baseplate_half_l = baseplate_l / 2;
baseplate_fillet = 6;

// Back wire connector measurements
connector_square_l = getClearanceSize(17.5, percent_const);
connector_square_overhang = 6;

// Ear measurements
ear_cut_h = 0.85;
ear_cut_w = getClearanceSize(7, percent_const);
ear_screw_hole_d = getClearanceSize(4, percent_const);
ear_screw_hole_h = 10.5;
mounting_screw_offset = 1;
wire_protector_cut_h = 4;

top_cap_h = getClearanceSize(2, percent_const);

// Total height of the entire part
total_stepper_h = 19.3;
bottomplate_h = 5;
total_part_h = getTotalPartHeight();
