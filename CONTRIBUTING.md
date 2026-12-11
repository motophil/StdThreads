# Contributing

Bug reports and pull requests are welcome.

## Reporting an issue

Include the OpenSCAD version, the library file and function or module involved,
the inputs that reproduce the problem, and the expected and actual results.
For dimension or standards-related reports, include a reliable reference when
possible.

## Pull requests

- Keep changes focused and preserve the existing OpenSCAD naming and formatting
  conventions.
- Document behavior or supported-dimension changes in the README or source
  comments.
- Run the smoke test and compile the example before opening a pull request:

  ```sh
  openscad --hardwarnings -o /tmp/stdthreads-smoke.csg tests/smoke.scad
  openscad --hardwarnings -o /tmp/stdthreads-example.csg examples/basic_usage.scad
  ```

- Include a short explanation of the change and any relevant standard or
  measurement source.

## Note

This file is AI generated.
