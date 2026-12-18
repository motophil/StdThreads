// ----------------------------------------------------------------------------
// ----------------------------------------------------------------------------
// OpenSCAD library for DIN/ISO compliant threads M2 to M64,
// all from preferred series 1 and some popular ones from series 2 (14-39)
// Resources used:
// https://www.schrauben-lexikon.de/
// https://de.wikipedia.org/wiki/Metrisches_ISO-Gewinde
// https://www.iso-gewinde.at/
// ----------------------------------------------------------------------------

// DIN 13 / ISO 68-1 / DIN ISO 724 metric thread pitches.

function ThreadMetricPitch(d) =

    (d ==  2  ) ? 0.4  :
    (d ==  2.5) ? 0.45 :
    (d ==  3  ) ? 0.5  :
    (d ==  4  ) ? 0.7  :
    (d ==  5  ) ? 0.8  :
    (d ==  6  ) ? 1    :
    (d ==  8  ) ? 1.25 :
    (d == 10  ) ? 1.5  :
    (d == 12  ) ? 1.75 :
    (d == 14  ) ? 2    :
    (d == 16  ) ? 2    :
    (d == 18  ) ? 2.5  :
    (d == 20  ) ? 2.5  :
    (d == 22  ) ? 2.5  :
    (d == 24  ) ? 3    :
    (d == 27  ) ? 3    :
    (d == 30  ) ? 3.5  :
    (d == 33  ) ? 3.5  :
    (d == 36  ) ? 4    :
    (d == 39  ) ? 4    :
    (d == 42  ) ? 4.5  :
    (d == 48  ) ? 5    :
    (d == 52  ) ? 5    :
    (d == 56  ) ? 5.5  :
    (d == 64  ) ? 6    :

    assert(false, str("Unsupported thread size: ", d));

// ----------------------------------------------------------------------------

// DIN ISO 965 Tolerance field position for G and g tolerances.

function ThreadMetricToleranceFieldPosGg(pitch) =

    (pitch <= 0.2 ) ? 0.017 :
    (pitch <= 0.25) ? 0.018 :
    (pitch <= 0.3 ) ? 0.018 :
    (pitch <= 0.35) ? 0.019 :
    (pitch <= 0.4 ) ? 0.019 :
    (pitch <= 0.45) ? 0.020 :
    (pitch <= 0.5 ) ? 0.020 :
    (pitch <= 0.6 ) ? 0.021 :
    (pitch <= 0.7 ) ? 0.022 :
    (pitch <= 0.75) ? 0.022 :
    (pitch <= 0.8 ) ? 0.024 :
    (pitch <= 1   ) ? 0.026 :
    (pitch <= 1.25) ? 0.028 :
    (pitch <= 1.5 ) ? 0.032 :
    (pitch <= 1.75) ? 0.034 :
    (pitch <= 2   ) ? 0.038 :
    (pitch <= 2.5 ) ? 0.042 :
    (pitch <= 3   ) ? 0.048 :
    (pitch <= 3.5 ) ? 0.053 :
    (pitch <= 4   ) ? 0.060 :
    (pitch <= 4.5 ) ? 0.063 :
    (pitch <= 5   ) ? 0.071 :
    (pitch <= 5.5 ) ? 0.075 :
    (pitch <= 6   ) ? 0.080 : 

    assert(false, str("Unsupported pitch: ", pitch));

// ----------------------------------------------------------------------------

// DIN ISO 965 Tolerance field position for H and h tolerances.

function ThreadMetricToleranceFieldPosHh(pitch) = 

    0;

// ----------------------------------------------------------------------------

// DIN ISO 965 Tolerance field 6.

function ThreadMetricToleranceField6(d, pitch, screw = true) =

    assert(d <= 64, str("Unsupported thread size: ", d))
    assert(pitch <= 6, str("Unsupported pitch: ", pitch))

    screw ? (
        (d <   2.8) ? ((pitch <= 0.2 ) ? 0.050 :     
                       (pitch <= 0.25) ? 0.056 :     
                       (pitch <= 0.35) ? 0.063 :     
                       (pitch <= 0.4 ) ? 0.067 : 
                                         0.071 ) :    
        (d <   5.6) ? ((pitch <= 0.35) ? 0.067 :     
                       (pitch <= 0.5 ) ? 0.075 :     
                       (pitch <= 0.6 ) ? 0.085 :     
                       (pitch <= 0.7 ) ? 0.090 :     
                       (pitch <= 0.75) ? 0.090 :            
                                         0.095 ) :    
        (d <  11.2) ? ((pitch <= 0.75) ? 0.100 :     
                       (pitch <= 1   ) ? 0.112 :     
                       (pitch <= 1.25) ? 0.118 :           
                                         0.132 ) :    
        (d <  22.4) ? ((pitch <= 1   ) ? 0.118 :     
                       (pitch <= 1.25) ? 0.132 :     
                       (pitch <= 1.5 ) ? 0.140 :     
                       (pitch <= 1.75) ? 0.150 :     
                       (pitch <= 2   ) ? 0.160 :
                                         0.170 ) :    
        (d <  45  ) ? ((pitch <= 1   ) ? 0.125 :     
                       (pitch <= 1.5 ) ? 0.150 :     
                       (pitch <= 2   ) ? 0.170 :     
                       (pitch <= 3   ) ? 0.200 :     
                       (pitch <= 3.5 ) ? 0.212 :     
                       (pitch <= 4   ) ? 0.224 :
                                         0.236 ) :    
                      ((pitch <= 1.5 ) ? 0.160 :     
                       (pitch <= 2   ) ? 0.180 :     
                       (pitch <= 3   ) ? 0.212 :     
                       (pitch <= 4   ) ? 0.236 :     
                       (pitch <= 5   ) ? 0.250 :     
                       (pitch <= 5.5 ) ? 0.265 :
                                         0.280 )     
    ) : (
        (d <   2.8) ? ((pitch <= 0.2 ) ? 0.000 :
                       (pitch <= 0.25) ? 0.000 :
                       (pitch <= 0.35) ? 0.085 : 
                       (pitch <= 0.4 ) ? 0.090 :
                                         0.095 ) :
        (d <   5.6) ? ((pitch <= 0.35) ? 0.090 : 
                       (pitch <= 0.5 ) ? 0.100 :
                       (pitch <= 0.6 ) ? 0.112 :
                       (pitch <= 0.7 ) ? 0.118 :
                       (pitch <= 0.75) ? 0.118 :
                                         0.125 ) :
        (d <  11.2) ? ((pitch <= 0.75) ? 0.132 :
                       (pitch <= 1   ) ? 0.150 :
                       (pitch <= 1.25) ? 0.160 :
                                         0.180 ) :
        (d <  22.4) ? ((pitch <= 1   ) ? 0.160 :
                       (pitch <= 1.25) ? 0.180 :
                       (pitch <= 1.5 ) ? 0.190 :
                       (pitch <= 1.75) ? 0.200 :
                       (pitch <= 2   ) ? 0.212 :
                                         0.224 ) :
        (d <  45  ) ? ((pitch <= 1   ) ? 0.170 :
                       (pitch <= 1.5 ) ? 0.200 :
                       (pitch <= 2   ) ? 0.224 :
                       (pitch <= 3   ) ? 0.265 :
                       (pitch <= 3.5 ) ? 0.280 :
                       (pitch <= 4   ) ? 0.300 :
                                         0.315 ) :
                      ((pitch <= 1.5 ) ? 0.212 :
                       (pitch <= 2   ) ? 0.236 :
                       (pitch <= 3   ) ? 0.280 :
                       (pitch <= 4   ) ? 0.315 :
                       (pitch <= 5   ) ? 0.335 :
                       (pitch <= 5.5 ) ? 0.355 :
                                         0.375 ) 
    );

// ----------------------------------------------------------------------------

// Returns the radius of the thread trapezoid at the bottom (eighths = 0), top (eighths = 8) or anything inbetween. 
// See also https://de.wikipedia.org/wiki/Metrisches_ISO-Gewinde#/media/Datei:ISO_and_UTS_Thread_Dimensions.de.svg

function _ThreadTrapezoid(d, pitch, eighths) = 

    assert(eighths >= 0, str("eighths ", eighths, " < 0"))
    assert(eighths <= 8, str("eighths ", eighths, " > 8"))

    d / 2 - tan(60) * pitch * (7 - eighths) / 16;

// ----------------------------------------------------------------------------

// Returns the offset from the trapezoid for notch bottom radius of the thread, -1 <= a <= 1 

function _ThreadNotchRadius(pitch, a, enable, screw) = 

    enable ? 
        (cos(asin(a * sin(60))) - 0.5) * pitch / (cos(30) * (screw ? 8 : 16)) : 
        0; 

// ----------------------------------------------------------------------------

// Returns the radius of a metric thread at a given angle. a = 0 is 0 degrees, a = 1 is 360 degrees. 0 <= a <= 1 
// See also https://de.wikipedia.org/wiki/Metrisches_ISO-Gewinde#/media/Datei:ISO_and_UTS_Thread_Dimensions.de.svg

function _ThreadProfile(d, pitch, a, screw) = 

    assert(a >= 0, str("a ", a, " < 0"))
    assert(a <= 1, str("a ", a, " > 1"))

    (a <= 1 /  8) ? 
        _ThreadTrapezoid(d, pitch, 2) - _ThreadNotchRadius(pitch, a * 8, enable = screw, screw = screw) :
    (a <= 7 / 16) ? 
        _ThreadTrapezoid(d, pitch, a * 16) :
    (a <= 1 /  2) ? 
        _ThreadTrapezoid(d, pitch, 7) + _ThreadNotchRadius(pitch, 8 - a * 16, enable = !screw, screw = screw) :
 // (a >  1 /  2), recurse mirrored
        _ThreadProfile(d, pitch, 1 - a, screw);

// ----------------------------------------------------------------------------

// Returns the tolerance of the flank d of a thread, either with a given tolerance (tol), 
// or, with tolAuto = true, according to ISO 965, where tolPercent = 0 is the tightest allowed, tolPercent = 100 is the most loose.
// Standard for screws is 6g, for internal threads 6H.

function _ThreadMetricTolerance(d, pitch, tol = 0, tolAuto = true, tolPercent = 50, screw = true) = 

    assert(pitch > 0, str("pitch ", pitch, " <= 0"))
    assert(tolPercent >= 0, str("tolPercent ", tolPercent, " < 0"))
    assert(tolPercent <= 100, str("tolPercent ", tolPercent, " > 100"))

    let(
        tolFieldScrew = !tolAuto ? 0 : ThreadMetricToleranceFieldPosGg(pitch) + ThreadMetricToleranceField6(d, pitch       ) * tolPercent / 100,
        tolFieldNut   = !tolAuto ? 0 : ThreadMetricToleranceFieldPosHh(pitch) + ThreadMetricToleranceField6(d, pitch, false) * tolPercent / 100
    )

    (screw ? -1 : 1) * (!tolAuto ? tol : screw ? tolFieldScrew : tolFieldNut);

// ----------------------------------------------------------------------------

// Returns the radius of a metric thread including given tolerances at a given angle. a = 0 is 0 degrees, a = 1 is 360 degrees. 0 <= a <= 1 
// See also https://de.wikipedia.org/wiki/Metrisches_ISO-Gewinde#/media/Datei:ISO_and_UTS_Thread_Dimensions.de.svg

function _ThreadMetricProfile(d, pitch = 0, a, tol = 0, tolAuto = true, tolPercent = 50, screw = true) = 

    let(
        p = (pitch > 0) ? pitch : ThreadMetricPitch(d)
    )

    _ThreadProfile(d, p, a, screw) + _ThreadMetricTolerance(d, p, tol, tolAuto, tolPercent, screw) / 2;

// ----------------------------------------------------------------------------

// Returns the inner d of a given thread.

function ThreadMetricID(d, pitch = 0, tol = 0, tolAuto = true, tolPercent = 50, screw = true) = 

    2 * _ThreadMetricProfile(d, pitch, 0, tol, tolAuto, tolPercent, screw);

// ----------------------------------------------------------------------------

// Returns the outer d of a given thread. For screws and tol >= 0, this will not exceed the nominal diameterd.

function ThreadMetricOD(d, pitch = 0, tol = 0, tolAuto = true, tolPercent = 50, screw = true) = 

    2 * _ThreadMetricProfile(d, pitch, 0.5, tol, tolAuto, tolPercent, screw);

// ----------------------------------------------------------------------------

// Returns the flank d of a given thread. 

function ThreadMetricFD(d, pitch = 0, tol = 0, tolAuto = true, tolPercent = 50, screw = true) = 

    2 * _ThreadMetricProfile(d, pitch, 0.25, tol, tolAuto, tolPercent, screw);

// ----------------------------------------------------------------------------

// Returns the thread depth of a given thread.

function ThreadMetricDepth(d, pitch = 0, tol = 0, tolAuto = true, tolPercent = 50, screw = true) = 

    _ThreadMetricProfile(d, pitch, 0.5, tol, tolAuto, tolPercent, screw) - _ThreadMetricProfile(d, pitch, 0, tol, tolAuto, tolPercent, screw);

// ----------------------------------------------------------------------------

// Returns a DIN 13 / ISO 68-1 / DIN ISO 724 metric thread. 

module ThreadMetric(h, d, pitch = 0, tol = 0, tolAuto = true, tolPercent = 50, screw = true, left = false) {

    steps_s = PI * d / $fs;
    steps_a = 360 / $fa;
    steps   = $fn > 0 ? $fn : (steps_s > steps_a ? steps_a : steps_s);
    p       = (pitch > 0) ? pitch : ThreadMetricPitch(d);

    assert(steps > 0, str("steps ", steps, " <= 0"));
    assert(p     > 0, str("pitch ", p    , " <= 0"));

    linear_extrude(h, twist = (left ? 1 : -1) * 360 * h / p)
        polygon([
            for(a = [0 : 1 / steps : 1]) 
                [sin(a * 360), cos(a * 360)] * _ThreadMetricProfile(d, p, a, tol, tolAuto, tolPercent, screw)
        ]);
}

// ----------------------------------------------------------------------------
// ----------------------------------------------------------------------------
