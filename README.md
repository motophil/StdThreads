# StdThreads

StdThreads is an OpenSCAD library of parametric ISO metric thread profiles,
common metric fastener measurements, and Torx drive profiles. Dimensions are
in millimetres.

It closely follows the thread profile described in DIN 13 / ISO 724, including
the notch root radius and 6g/6H tolerances. 3D-printed nuts and bolts made with
the default mid-range tolerance fit one another and off-the-shelf fasteners
well.

Thread mesh resolution respects OpenSCAD's `$fn`, `$fa`, and `$fs` settings.

## Preview

<p align="center">
  <img src="images/thread.png" alt="Close-up render of a metric thread profile" width="48%">
</p>
<p align="center">
  <img src="images/threadExample.png" alt="Rendered example of an external thread and a matching internal thread with cutaways" width="48%">
</p>

## Contents

- `ThreadMetric.scad` — metric thread dimensions and helical geometry.
- `StdFastenerDimensions.scad` — selected screw, nut, and hex-key dimensions.
- `Torx.scad` — Torx dimensions and 2D/3D profiles.
- [`examples/basic_usage.scad`](examples/basic_usage.scad) — a small rendered
  example.

The tables cover selected standard sizes, not every possible size. Unsupported
inputs to tabulated functions raise an OpenSCAD assertion.

## API overview

### Metric threads (`ThreadMetric.scad`)

- `ThreadMetric(h, d, pitch=0, tol=0, tolAuto=true, tolPercent=50, screw=true, left=false)` creates a helical thread. `pitch=0` selects the preferred pitch. `screw=true` creates an external thread; `false` creates an internal thread profile. `left=true` selects a left-hand thread.
- `ThreadMetricPitch(d)` returns the preferred pitch for nominal diameter `d`.
- `ThreadMetricID`, `ThreadMetricOD`, `ThreadMetricFD`, and `ThreadMetricDepth` return the corresponding profile dimensions.
- With `tolAuto=true`, the tolerance is derived from the library's ISO 965 model; `tolPercent` ranges from 0 (tightest) to 100 (loosest). The calculation applies the full tolerance to the flank diameter while keeping other measurements within their allowed ranges. `tolPercent` defaults to 50. With `tolAuto=false`, `tol` supplies the tolerance directly; larger values produce looser threads.

The thread tables include preferred-series sizes from M2 to M64 and selected
popular sizes from series 2. Check the source tables for the exact supported
diameters and pitches.

### Fastener measurements (`StdFastenerDimensions.scad`)

- `MetricWidthAcrossFlats(d)`
- `MetricHeadCapAllenKey(d)` and `MetricCountersunkAllenKey(d)`
- `MetricHeadCapHeight(d)`
- `MetricNutHeight(d)` and `MetricSelfLockingNutHeight(d)`

These selected dimensions are based on the DIN/ISO standards cited in the
source comments.

### Torx (`Torx.scad`)

- `Torx2D(size)` creates a 2D profile; `Torx(size, h)` extrudes it.
- `MetricHeadCapTorxSize(d)`, `MetricPanHeadTorxSize(d)`, and `MetricCountersunkTorxSize(d)` return typical drive sizes for selected screw diameters.

## Use the library

Clone the repository:

```sh
git clone https://github.com/motophil/StdThreads.git
```

Or add it to another Git repository as a submodule:

```sh
git submodule add https://github.com/motophil/StdThreads.git lib/StdThreads
```

Import the files needed by your design with `use`:

```scad
use <lib/StdThreads/ThreadMetric.scad>
use <lib/StdThreads/StdFastenerDimensions.scad>

diameter = 8;
pitch = ThreadMetricPitch(diameter);

echo(str("M", diameter, " pitch: ", pitch, " mm"));
ThreadMetric(h = 12, d = diameter);
```

The paths in `use` are relative to the importing `.scad` file. For a standalone
installation, copy the library folder into OpenSCAD's user library directory
and adjust the path accordingly.

## Examples and tests

Open `examples/basic_usage.scad` in OpenSCAD to preview example geometry. To
compile the smoke test from the library root:

```sh
openscad --hardwarnings -o /tmp/stdthreads-smoke.csg tests/smoke.scad
```

The GitHub Actions workflow runs the smoke test and compiles the example.

## Accuracy and intended use

This library is a modeling aid, not a substitute for checking the applicable
standard, fastener specification, or manufacturing process. Printed and
machined thread fit depends on the material, machine, orientation, and process;
verify dimensions and fit for your application before relying on a part.

## Sources and references

- [Metric ISO thread (Wikipedia)](https://de.wikipedia.org/wiki/Metrisches_ISO-Gewinde)
- [ISO thread reference](https://www.iso-gewinde.at/)
- [Schrauben-Lexikon](https://www.schrauben-lexikon.de/)
- [Torx screwdriver size chart (WKO)](https://www.wkooa.com/de/blog/torx-screwdriver-size-chart)
- [Torx head fastener dimensions (Engineers Edge)](https://www.engineersedge.com/hardware/torx_head_fastener_basic_dimensions_15261.htm)
- [Torx key widths (Anzugsmoment.de)](https://www.anzugsmoment.de/schl%C3%BCsselweite/innenvielzahn-tx-schl%C3%BCsselweite/)

## Outlook

UNC and UNF threads can be added easily by supplying the necessary tables.

## License

The library is distributed under the GNU General Public License, version 3.
See [`LICENSE`](LICENSE) for the full text.

## Note

This file was generated primarily with AI assistance.
