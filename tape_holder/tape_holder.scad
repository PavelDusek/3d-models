side       = 23;
width      = 18;
rod_length = 25.2;
rod_diam   = 5.6;
corner     = 3.5;
$fn        = 60;

height = sqrt(3)*side/2;
center = sqrt(3)*side/6;


translate([0, 0, -0.5*width])
hull() {
    translate([side/2, 0, 0])
    cylinder(d = corner, h = width);

    translate([-side/2, 0, 0])
    cylinder(d = corner, h = width);

    translate([0, height, 0])
    cylinder(d = corner, h = width);
}

color([1, 0, 0])
translate([0, center, -0.5*rod_length])
cylinder(d = rod_diam, h = rod_length);