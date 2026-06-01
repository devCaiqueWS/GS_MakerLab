
// PBML - Braço Robótico Docking & Retrieval
// Modelo paramétrico atualizado com engrenagens no estilo da referência enviada.
// Unidades: milímetros
$fn = 72;

servo_sg90_w = 23.3;
servo_sg90_d = 12.7;
servo_sg90_h = 29;
folga = 0.5;
furo_m3 = 3.2;

module gear(teeth=16, root_r=17, outer_r=23, bore=5, thick=6){
    difference(){
        linear_extrude(height=thick, twist=0)
        polygon(points=[for(i=[0:teeth*2-1])
            let(a=360*i/(teeth*2), r=(i%2==0?outer_r:root_r))
            [r*cos(a), r*sin(a)]
        ]);
        translate([0,0,-1]) cylinder(h=thick+2, d=bore);
    }
    // frisos laterais para parecer com a engrenagem da referência
    for(i=[0:teeth-1]) rotate([0,0,360*i/teeth])
        translate([root_r-1,-1,thick]) cube([outer_r-root_r+2,2,1.2]);
}

module base(){
    difference(){
        cylinder(h=25, d=120);
        for(a=[0,90,180,270]) rotate([0,0,a]) translate([45,0,-1]) cylinder(h=27,d=furo_m3);
        translate([0,0,-1]) cylinder(h=27,d=6);
    }
}

module suporte_servo(){
    difference(){
        union(){
            cube([48,40,5], center=true);
            translate([-18,0,20]) cube([6,40,35], center=true);
            translate([18,0,20]) cube([6,40,35], center=true);
            translate([0,-17,20]) cube([34,6,35], center=true);
        }
        translate([0,0,18]) cube([servo_sg90_w+folga, servo_sg90_d+folga, servo_sg90_h+folga], center=true);
        for(x=[-18,18]) for(y=[-14,14]) translate([x,y,-4]) cylinder(h=12,d=furo_m3);
        rotate([90,0,0]) translate([0,20,-25]) cylinder(h=50,d=5);
    }
}

module braco(len=140){
    difference(){
        hull(){
            translate([-len/2+10,0,0]) cylinder(h=8,d=20);
            translate([len/2-10,0,0]) cylinder(h=8,d=20);
        }
        translate([-len/2+10,0,-1]) cylinder(h=10,d=furo_m3);
        translate([len/2-10,0,-1]) cylinder(h=10,d=furo_m3);
        translate([-28,0,-1]) linear_extrude(10) polygon([[-20,-5],[10,0],[-20,5]]);
        translate([18,0,-1]) linear_extrude(10) polygon([[-10,-5],[20,0],[-10,5]]);
    }
}

module garra(mirror_side=false){
    pts = concat(
        [for(i=[0:36]) let(a=205+(315-205)*i/36) [60*cos(a),60*sin(a)]],
        [for(i=[36:-1:0]) let(a=205+(315-205)*i/36, r=46-((i%3==0)?2:0)) [r*cos(a),r*sin(a)]]
    );
    module claw_shape(){
        difference(){
            union(){
                linear_extrude(6) polygon(pts);
                translate([60*cos(205),60*sin(205),0]) cylinder(h=6,d=12);
            }
            translate([60*cos(205),60*sin(205),-1]) cylinder(h=8,d=furo_m3);
        }
    }
    if(mirror_side) mirror([1,0,0]) claw_shape(); else claw_shape();
}

module suporte_arduino(){
    difference(){
        cube([75,55,3], center=true);
        for(x=[-30,30]) for(y=[-20,20]) translate([x,y,-3]) cylinder(h=8,d=furo_m3);
    }
    for(x=[-30,30]) for(y=[-20,20]) translate([x,y,5.5]) cylinder(h=8,d=6);
}

// Altere a peça aqui para exportar STL no OpenSCAD/FreeCAD
// base();
// suporte_servo();
// braco(140);
// braco(120);
// garra(false);
// garra(true);
// gear(16,17,23,10,8);
// gear(12,11,16,5,6);
// suporte_arduino();

// Montagem visual
base();
translate([0,0,27]) suporte_servo();
translate([22,0,62]) rotate([0,90,0]) gear(16,17,23,10,8);
translate([50,0,70]) rotate([0,0,60]) braco(140);
translate([120,65,105]) rotate([0,0,-35]) braco(120);
translate([170,25,80]) suporte_servo();
translate([190,25,105]) rotate([0,90,0]) gear(12,11,16,5,6);
translate([210,15,84]) garra(false);
translate([210,35,84]) garra(true);
