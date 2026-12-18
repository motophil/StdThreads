// ----------------------------------------------------------------------------
// OpenSCAD library for Torx drive
// Resources used:
// https://www.wkooa.com/de/blog/torx-screwdriver-size-chart
// https://www.engineersedge.com/hardware/torx_head_fastener_basic_dimensions_15261.htm
// https://www.anzugsmoment.de/schl%C3%BCsselweite/innenvielzahn-tx-schl%C3%BCsselweite/
// ----------------------------------------------------------------------------

// ----------------------------------------------------------------------------

// Returns typical Torx size for given diameter for DIN 912-like head cap screws.

function MetricHeadCapTorxSize(d) = 

    (d ==  2  ) ?  6 : 
    (d ==  2.5) ?  8 : 
    (d ==  3  ) ? 10 :
    (d ==  3.5) ? 15 :
    (d ==  4  ) ? 20 :
    (d ==  5  ) ? 25 :
    (d ==  6  ) ? 30 :
    (d ==  8  ) ? 45 :
    (d == 10  ) ? 50 :
    (d == 12  ) ? 55 :
    (d == 14  ) ? 60 :
    (d == 16  ) ? 70 :
    (d == 18  ) ? 80 :
    (d == 20  ) ? 90 :

    assert(false, str("Unsupported diameter: ", d));

// ----------------------------------------------------------------------------

// Returns typical Torx size for given diameter for DIN 7985-like pan head screws.

function MetricPanHeadTorxSize(d) = 

    (d ==  2  ) ?  6 : 
    (d ==  2.5) ?  8 : 
    (d ==  3  ) ? 10 :
    (d ==  3.5) ? 10 :
    (d ==  4  ) ? 20 :
    (d ==  5  ) ? 25 :
    (d ==  6  ) ? 30 :
    (d ==  8  ) ? 40 :
    (d == 10  ) ? 50 :

    assert(false, str("Unsupported diameter: ", d));

// ----------------------------------------------------------------------------

// Returns typical Torx size for given diameter for DIN 7991-like countersunk screws.

function MetricCountersunkTorxSize(d) = 

    (d ==  2  ) ?  6 : 
    (d ==  2.5) ?  8 : 
    (d ==  3  ) ? 10 :
    (d ==  4  ) ? 20 :
    (d ==  5  ) ? 25 :
    (d ==  6  ) ? 30 :
    (d ==  8  ) ? 45 :
    (d == 10  ) ? 50 :
    (d == 12  ) ? 55 :

    assert(false, str("Unsupported diameter: ", d));

// ----------------------------------------------------------------------------

// Returns ISO 10664 dimension A for Torx sockets.

function _TorxA(size) =

    (size ==   5) ?  1.48 :
    (size ==   6) ?  1.75 :
    (size ==   7) ?  2.06 :
    (size ==   8) ?  2.39 :
    (size ==   9) ?  2.57 :
    (size ==  10) ?  2.82 :
    (size ==  15) ?  3.35 :
    (size ==  20) ?  3.94 :
    (size ==  25) ?  4.52 :
    (size ==  27) ?  5.08 :
    (size ==  30) ?  5.63 :
    (size ==  40) ?  6.76 :
    (size ==  45) ?  7.92 :
    (size ==  50) ?  8.94 :
    (size ==  55) ? 11.33 :
    (size ==  60) ? 13.45 :
    (size ==  70) ? 15.70 :
    (size ==  80) ? 17.75 :
    (size ==  90) ? 20.20 :
    (size == 100) ? 22.40 :

    assert(false, str("Unsupported Torx size: ", size));

// ----------------------------------------------------------------------------

// Returns ISO 10664 dimension B for Torx sockets.

function _TorxB(size) =

    (size ==   5) ?  1.07 :
    (size ==   6) ?  1.27 :
    (size ==   7) ?  1.49 :
    (size ==   8) ?  1.73 :
    (size ==   9) ?  1.86 :
    (size ==  10) ?  2.03 :
    (size ==  15) ?  2.41 :
    (size ==  20) ?  2.83 :
    (size ==  25) ?  3.24 :
    (size ==  27) ?  3.64 :
    (size ==  30) ?  4.05 :
    (size ==  40) ?  4.84 :
    (size ==  45) ?  5.65 :
    (size ==  50) ?  6.45 :
    (size ==  55) ?  8.1  :
    (size ==  60) ?  9.6  :
    (size ==  70) ?  11.2 :
    (size ==  80) ?  12.8 :
    (size ==  90) ?  14.4 :
    (size == 100) ?  16   :

    assert(false, str("Unsupported Torx size: ", size));

// ----------------------------------------------------------------------------

// Returns a scale to make sure the circles of the Torx shape meet. AI generated.

function _TorxRadiusScale(A, B) =

    let(
        p     = A / 2,
        q     = B / 2,
        root3 = sqrt(3),
        re0   = 0.1   * A,
        ri0   = 0.175 * A,
        qa    = (root3 - 2) * re0 * ri0,
        qb    = (-2 * p + root3 * q) * re0 +
                ( 2 * q - root3 * p) * ri0,
        qc    = p * p + q * q - root3 * p * q
    )

    2 * qc / (sqrt(qb * qb - 4 * qa * qc) - qb);

// ----------------------------------------------------------------------------

// Returns the radius of the circle on which the Torx shape circles meet. AI generated.

function _TorxJoinRadius(A, B) =

    let(
        re = 0.1 * A * _TorxRadiusScale(A, B),
        ri = 0.175 * A * _TorxRadiusScale(A, B),
        B1 = B / 2 + ri,
        A1 = A / 2 - re
    )

    sqrt(re * re * B1 * B1 + ri * ri * A1 * A1 + 2 * re * ri * B1 * A1 * cos(30)) / (re + ri);

// ----------------------------------------------------------------------------

// Returns 2D Torx. 

module Torx2D(size) {

    A  = _TorxA(size);
    B  = _TorxB(size);
    re = 0.1 * A * _TorxRadiusScale(A, B);
    ri = 0.175 * A * _TorxRadiusScale(A, B);

    difference() {
        circle(r = _TorxJoinRadius(A, B));
        for(a = [0 : 60 : 359])
            rotate([0, 0, a])
                translate([B / 2 + ri, 0, 0])
                    circle(r = ri);
    }

    for(a = [30 : 60 : 359])
        rotate([0, 0, a])
            translate([A / 2 - re, 0, 0])
                circle(r = re);
}

// ----------------------------------------------------------------------------

// Returns a Torx profile. 

module Torx(size, h) {

    linear_extrude(h)
        Torx2D(size); 

}

// ----------------------------------------------------------------------------
// The following code is for testing.
// ----------------------------------------------------------------------------

$fa = 1;
$fs = 0.2;

render() 
    Torx(30, 2); 
