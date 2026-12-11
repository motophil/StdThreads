// ----------------------------------------------------------------------------
// ----------------------------------------------------------------------------

use <../ThreadMetric.scad>
use <../StdFastenerDimensions.scad>
use <../Torx.scad>

// ----------------------------------------------------------------------------

diameter = 8;
thread_height = 15;

// ----------------------------------------------------------------------------

module HexHead(d = diameter) {

    h  = MetricNutHeight(d);
    di = MetricWidthAcrossFlats(d);
    do = di / cos(30);

    intersection() {
        cylinder(h = h, d = do, $fn = 6);
        cylinder(h = h, d1 = di, d2 = di + 2 * h);
        cylinder(h = h, d1 = di + 2 * h, d2 = di);
    }

}

// ----------------------------------------------------------------------------

module TorxScrew(h = thread_height, d = diameter) {

    hh = MetricHeadCapHeight(d);
    di = ThreadMetricID(d);
    difference() {
        cylinder(h = hh, d = MetricWidthAcrossFlats(d));
        Torx(size = MetricHeadCapTorxSize(d), h = 0.75 * hh);
    }

    echo(MetricHeadCapTorxSize(d));
    translate([0, 0, hh]) 
        intersection() {
            ThreadMetric(h = h, d = d);
            cylinder(h = h, d1 = di + 2 * h, d2 = di);
        }
}

// ----------------------------------------------------------------------------

module HexNut(d = diameter) {

    h  = MetricNutHeight(d);
    do = ThreadMetricOD(d, screw = false);
    difference() {
        HexHead(d);
        ThreadMetric(h = h, d = d, screw = false);
        for(i = [0, 1])
            translate([0, 0, h * i])
                mirror([0, 0, i])
                    cylinder(h = do / 2, d1 = do, d2 = 0);
    }
}

// ----------------------------------------------------------------------------
// ----------------------------------------------------------------------------

$fa = 1;
$fs = 0.2;

TorxScrew(h = thread_height, d = diameter);
translate([2 * diameter, 0, 0])
    HexNut(diameter);

// ----------------------------------------------------------------------------

