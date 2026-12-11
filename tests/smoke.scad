// ----------------------------------------------------------------------------
// ----------------------------------------------------------------------------

use <../ThreadMetric.scad>
use <../StandardPartMeasurements.scad>
use <../Torx.scad>

// ----------------------------------------------------------------------------

module CutThread(d = 8, tolPercent = 50) {

    h = ThreadMetricPitch(d) * 10;

    difference() {
        ThreadMetric(h, d, tolPercent = tolPercent);
        translate([d, -d, 0])
            cube([2 * d, 2 * d, 2 * h], center = true);
    }

    difference() {
        translate([0, 0, -h / 2])
            difference() {
                cylinder(d = d * 1.25, h = h);
                color("yellow")
                    ThreadMetric(h, d, tolPercent = tolPercent, screw = false);
            }
        translate([0, -d, 0])
            cube([2 * d, 2 * d, 2 * h], center = true);
    } 
}

// ----------------------------------------------------------------------------

CutThread(64); 

for(d = [2, 2.5, 3, 4, 5, 6, 8, 10, 12, 14, 16, 18, 20, 22, 24, 27, 30, 33, 36, 39, 42, 48, 52, 56, 64]) {

    ods0   = ThreadMetricOD(d, tolPercent = 0  );
    ods50  = ThreadMetricOD(d, tolPercent = 50 );
    ods100 = ThreadMetricOD(d, tolPercent = 100);

    ids0   = ThreadMetricID(d, tolPercent = 0  );
    ids50  = ThreadMetricID(d, tolPercent = 50 );
    ids100 = ThreadMetricID(d, tolPercent = 100);

    fds0   = ThreadMetricFD(d, tolPercent = 0  );
    fds50  = ThreadMetricFD(d, tolPercent = 50 );
    fds100 = ThreadMetricFD(d, tolPercent = 100);

    odn0   = ThreadMetricOD(d, tolPercent = 0  , screw = false);
    odn50  = ThreadMetricOD(d, tolPercent = 50 , screw = false);
    odn100 = ThreadMetricOD(d, tolPercent = 100, screw = false);

    idn0   = ThreadMetricID(d, tolPercent = 0  , screw = false);
    idn50  = ThreadMetricID(d, tolPercent = 50 , screw = false);
    idn100 = ThreadMetricID(d, tolPercent = 100, screw = false);

    fdn0   = ThreadMetricFD(d, tolPercent = 0  , screw = false);
    fdn50  = ThreadMetricFD(d, tolPercent = 50 , screw = false);
    fdn100 = ThreadMetricFD(d, tolPercent = 100, screw = false);

    echo(str("M", d, "x", ThreadMetricPitch(d), 
             " Screw OD: ", ods0, "-", ods100, 
             " FD: "      , fds0, "-", fds100, 
             " ID: "      , ids0, "-", ids100, 
             " r:"        , 2 * ThreadNotchRadius(ThreadMetricPitch(d), 0, enable = true, screw = true), 
             " Nut OD: "  , odn0, "-", odn100, 
             " FD: "      , fdn0, "-", fdn100, 
             " ID: "      , idn0, "-", idn100));

    assert(ods0   >= ods50 , str("Error: Screw OD should be smaller with higher tolerance percentage. ", ods0 , " >= ", ods50 ));
    assert(ods50  >= ods100, str("Error: Screw OD should be smaller with higher tolerance percentage. ", ods50, " >= ", ods100));
    assert(ids0   >= ids50 , str("Error: Screw ID should be smaller with higher tolerance percentage. ", ids0 , " >= ", ids50 ));
    assert(ids50  >= ids100, str("Error: Screw ID should be smaller with higher tolerance percentage. ", ids50, " >= ", ids100));
    assert(fds0   >= fds50 , str("Error: Screw FD should be smaller with higher tolerance percentage. ", fds0 , " >= ", fds50 ));
    assert(fds50  >= fds100, str("Error: Screw FD should be smaller with higher tolerance percentage. ", fds50, " >= ", fds100));

    assert(ods50  >  fds50 , str("Error: Screw FD should be smaller than OD. ", ods50, " > ", fds50));
    assert(fds50  >  ids50 , str("Error: Screw ID should be smaller than FD. ", fds50, " > ", ids50));

    assert(odn0   <= odn50 , str("Error: Nut OD should be larger with higher tolerance percentage. ", odn0 , " <= ", odn50 ));
    assert(odn50  <= odn100, str("Error: Nut OD should be larger with higher tolerance percentage. ", odn50, " <= ", odn100));
    assert(idn0   <= idn50 , str("Error: Nut ID should be larger with higher tolerance percentage. ", idn0 , " <= ", idn50 ));
    assert(idn50  <= idn100, str("Error: Nut ID should be larger with higher tolerance percentage. ", idn50, " <= ", idn100));
    assert(fdn0   <= fdn50 , str("Error: Nut FD should be larger with higher tolerance percentage. ", fdn0 , " <= ", fdn50 ));
    assert(fdn50  <= fdn100, str("Error: Nut FD should be larger with higher tolerance percentage. ", fdn50, " <= ", fdn100));

    assert(odn50  >  fdn50 , str("Error: Nut FD should be smaller than OD.", odn50, " > ", fdn50));
    assert(fdn50  >  idn50 , str("Error: Nut ID should be smaller than FD.", fdn50, " > ", idn50));

}

// ----------------------------------------------------------------------------
