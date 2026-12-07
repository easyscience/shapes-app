---
icon: material/information-slab-circle
---

# :material-information-slab-circle: Introduction

## Description

**EasyShapes** is a scientific software for generation of ordered
molecular aggregates and pre-assembled composite structures to seed
molecular dynamics (MD) simulations aimed at studying equilibration
(relaxation) processes in soft matter and biomolecular systems.

**EasyShapes** is developed as a cross-platform desktop application
based on Qt and QML.

<!--
**EasyShapes** is developed using the
[EasyScience framework](https://easyscience.org).
-->

## License

The source code of **EasyShapes** is licensed under the
[BSD 3-Clause License](https://raw.githubusercontent.com/easyscience/shapes-app/master/LICENSE).
The packaged application is distributed under the
[GNU General Public License version 3](https://raw.githubusercontent.com/easyscience/shapes-app/master/COPYING).

## Releases

{% set app_version = (vars.docs_version or 'dev').split('.post')[0] %}
{% if app_version == 'dev' %}
This documentation describes the development version of the
**EasyShapes** application.
{% else %}
This documentation describes the **EasyShapes** application
[v{{ app_version }}](https://github.com/easyscience/shapes-app/releases/tag/v{{
app_version }}).
{% endif %}

For a complete list of new features, bug fixes, and improvements, see
the
[GitHub Releases page](https://github.com/easyscience/shapes-app/releases).

## Citation

If you use **EasyShapes** application in your work, please cite
Shapespyer, which builds its structures. Its Digital Object Identifier
(DOI), for all versions, is
[10.5281/zenodo.19074587](https://doi.org/10.5281/zenodo.19074587).

Citation details in various styles (e.g., APA, MLA) and formats (e.g.,
BibTeX, JSON) are available on that Zenodo page.

The **EasyShapes** application will get its own DOI on Zenodo with its
first full release.

## Contributing

We welcome contributions of any kind!

**EasyShapes** is intended to be a community-driven, open-source project
supported by a diverse group of contributors.

The project is maintained by the
[European Spallation Source (ESS)](https://ess.eu).

If you would like to report a bug or request a new feature, please use
the
[GitHub Issue Tracker](https://github.com/easyscience/shapes-app/issues)
(A free GitHub account is required.)

To contribute code, documentation, or tests, please see our
[:material-account-plus: Contributing Guidelines](https://github.com/easyscience/shapes-app/blob/master/CONTRIBUTING.md)
for detailed development instructions.

## Questions and Feedback

Ask questions or share feedback in
[GitHub Discussions](https://github.com/easyscience/shapes/discussions),
the discussion forum for the whole EasyShapes project. To report a bug,
use the
[GitHub Issue Tracker](https://github.com/easyscience/shapes-app/issues).
