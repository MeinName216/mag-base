include <BOSL2/std.scad>

//Which shape is your base supposed to have (circle/oval/rectangle)?
b_shape = "circle";
//What is the intended circular base diameter in mm?
b_c_diameter = 50;
//What length is your oval base in mm?
b_o_length = 170;
//What width is your oval base in mm?
b_o_width = 109;
//What length is your rectangular base in mm?
b_r_length = 50;
//What width is your rectangular base in mm?
b_r_width = 50;
//What is the height of your base in mm?
b_height = 4;

//How many magnets should your base have?
mag = 1;
//Which diameter do the magnets have in mm?
mag_diameter = 10;
//What is the height of the magnets in mm?
mag_height = 2;

base(b_shape, b_c_diameter, b_o_length, b_o_width, b_r_length, b_r_width, b_height, mag, mag_diameter, mag_height);

module base(
    b_shape = "round",
    b_c_diameter = 25,
    b_o_length = 75,
    b_o_width = 42,
    b_r_length = 75,
    b_r_width = 42,
    b_height = 3,
    mag = "yes",
    mag_diameter = 10,
    mag_height = 2){
    
    tolerance = 0.4;
    mag_diameter_t = mag_diameter + (tolerance * 2);
    mag_height_t = mag_height + (tolerance * 2);
        
    $fn = 256;
    
    difference(){
        union(){
            if (b_shape == "circle"){
                cylinder(h = b_height, d1 = b_c_diameter, d2 = b_c_diameter-2);
            } else if (b_shape == "oval"){
                resize([b_o_length, b_o_width, 0])
                cylinder(h = b_height, d1 = b_o_length * 0.66, d2 = (b_o_length * 0.66)-2);
            } else if (b_shape == "rectangle"){
                prismoid(size1=[b_r_length, b_r_width], size2=[b_r_length-2, b_r_width-2], h=b_height);
            }
        }
    
        if (mag == 1){
            translate([0, 0, -(tolerance/2)])
            cylinder(h = mag_height_t, d = mag_diameter_t);
        } else if (mag > 1){
            if (b_shape == "circle"){
                for ( i = [0 : mag - 1] ){
                    magnet_hole(b_c_diameter / 4, i * (360 / mag), tolerance, mag_height_t, mag_diameter_t);
                }
            } else if (b_shape == "oval"){
                if (b_o_length > b_o_width){
                    for ( i = [0 : mag - 1] ){
                        magnet_hole(b_o_width / 4, i * (360 / mag), tolerance, mag_height_t, mag_diameter_t);
                    }
                } else {
                    for ( i = [0 : mag - 1] ){
                        magnet_hole(b_o_length / 4, i * (360 / mag), tolerance, mag_height_t, mag_diameter_t);
                    }
                }
            } else if (b_shape == "rectangle"){
                if (b_o_length > b_o_width){
                    for ( i = [0 : mag - 1] ){
                        magnet_hole(b_r_width / 4, i * (360 / mag), tolerance, mag_height_t, mag_diameter_t);
                    }
                } else {
                    for ( i = [0 : mag - 1] ){
                        magnet_hole(b_r_length / 4, i * (360 / mag), tolerance, mag_height_t, mag_diameter_t);
                    }
                }
            }
        }
    }
}

module magnet_hole(offs, angle, tolerance, mag_height_t, mag_diameter_t){
    translate([offs * cos(angle), offs * sin(angle), -(tolerance/2)])
    cylinder(h = mag_height_t, d = mag_diameter_t);
}