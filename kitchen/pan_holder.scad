slit     = 13;
rod_diam = 21;
length   = 40;
width    = 20;
height   = 23;
hole     =  4;
$fn      = 60;

difference() {
    translate([0, -0.5*length, -height+slit])
    cube([width, length, height]);

    //rod
    translate([-width, 0, -0.5*rod_diam])
    rotate([0, 90, 0])
    cylinder(h = 3*width, d = rod_diam);
    
    //screws
    translate([-width, -0.75 * rod_diam, 0])
    rotate([0, 90, 0])
    cylinder( h = 3*width, d = hole);    

    translate([-width, -0.75 * rod_diam, 0.5*slit])
    rotate([0, 90, 0])
    cylinder( h = 3*width, d = hole);    

    translate([-width, 0.75 * rod_diam, 0])
    rotate([0, 90, 0])
    cylinder( h = 3*width, d = hole);    

    translate([-width, 0.75 * rod_diam, 0.5*slit])
    rotate([0, 90, 0])
    cylinder( h = 3*width, d = hole);    
   
}
