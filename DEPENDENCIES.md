# Third-party open-source software

The source code of EasyShapes is licensed under the
[BSD 3-Clause License](LICENSE). The EasyShapes application built from it
is distributed under the
[GNU General Public License version 3](COPYING). The built application
carries the licence text of every package it bundles in its `licenses`
folder.

EasyShapes uses the open-source software below. If you find a licensing
problem, please open an
[issue](https://github.com/easyscience/shapes-app/issues).

## Libraries

- [shapespyer](https://gitlab.com/simnavi/shapespyer): BSD-3-Clause. Its
  own dependencies are listed in its `pyproject.toml`.
- [EasyApp](https://github.com/easyscience/EasyApp): BSD-3-Clause.
- [Qt for Python (PySide6)](https://doc.qt.io/qtforpython-6/): LGPL-3.0.
  The built application also bundles Qt modules that are GPL-3.0 only:
  Qt Quick 3D, Qt Graphs, Qt Charts, Qt Data Visualization, Qt Shader
  Tools and Qt Virtual Keyboard. Qt WebEngine is LGPL-3.0 and contains
  Chromium, which has its own licences.
- [NumPy](https://numpy.org): BSD-3-Clause.

## Fonts

These come with EasyApp. All use the
[SIL Open Font License 1.1](https://openfontlicense.org).

- [PT Sans](https://fonts.google.com/specimen/PT+Sans) and
  [PT Mono](https://fonts.google.com/specimen/PT+Mono)
- [Encode Sans](https://fonts.google.com/specimen/Encode+Sans), Encode
  Sans Condensed and Encode Sans Expanded
- [Nunito](https://fonts.google.com/specimen/Nunito)
- [Font Awesome 5 Free](https://fontawesome.com) (Solid)

## Source code

- EasyShapes: <https://github.com/easyscience/shapes-app>. Each release
  has a tag, and its release page links the source code of that version.
- shapespyer and EasyApp: their repositories, linked above.
- Qt and Qt for Python: <https://download.qt.io>
- All other packages: conda-forge (<https://conda-forge.org>) and PyPI
  (<https://pypi.org>). The file `pixi.lock` at a release's tag lists
  their versions.
