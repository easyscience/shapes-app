---
icon: material/cog-box
---

# :material-cog-box: Installation & Setup

**EasyShapes** is a desktop application for Windows, macOS and Linux.

## Installing the application

{% set app_version = (vars.docs_version or 'dev').split('.post')[0] %}
{% if app_version == 'dev' %}
This page describes the development version, which has no packaged
application. Download the latest release from the
[GitHub Releases page](https://github.com/easyscience/shapes-app/releases).
{% else %}
#### Downloading the installer

- Windows (64-bit):
  [EasyShapes-{{ app_version }}-windows-x86_64.exe](https://github.com/easyscience/shapes-app/releases/download/v{{
  app_version }}/EasyShapes-{{ app_version }}-windows-x86_64.exe)
- macOS 14 or newer on Apple Silicon:
  [EasyShapes-{{ app_version }}-macos-arm64.dmg](https://github.com/easyscience/shapes-app/releases/download/v{{
  app_version }}/EasyShapes-{{ app_version }}-macos-arm64.dmg)
- Linux (x86-64, glibc 2.35 or newer, e.g. Ubuntu 22.04+):
  [EasyShapes-{{ app_version }}-linux-x86_64.zip](https://github.com/easyscience/shapes-app/releases/download/v{{
  app_version }}/EasyShapes-{{ app_version }}-linux-x86_64.zip)

Then start the installer:

- Windows: run the `.exe`. If Windows shows "Windows protected your PC",
  select **More info**, then **Run anyway**.
- macOS: open the `.dmg`, then the installer inside it.
- Linux: unzip the `.zip`, then run the `.run` file inside it. It
  installs into `~/EasyShapes` in your home folder.

#### Installing from a terminal

One line downloads the installer for your system and starts it.

<!-- prettier-ignore-start -->

=== ":fontawesome-brands-apple: macOS"

    ```txt
    curl -LsSf https://github.com/easyscience/shapes-app/releases/download/v{{ app_version }}/install.sh | sh
    ```

=== ":fontawesome-brands-linux: Linux"

    If `unzip` is missing, install it first:

    ```txt
    sudo apt install unzip
    ```

    Then:

    ```txt
    curl -LsSf https://github.com/easyscience/shapes-app/releases/download/v{{ app_version }}/install.sh | sh
    ```

=== ":fontawesome-brands-windows: Windows"

    ```txt
    powershell -ExecutionPolicy ByPass -c "irm https://github.com/easyscience/shapes-app/releases/download/v{{ app_version }}/install.ps1 | iex"
    ```

    Antivirus software on managed computers may block this line. Then
    download the installer above instead.

<!-- prettier-ignore-end -->

#### Updating and uninstalling

- To update, uninstall the earlier version first. The installer doesn't
  install over an existing installation.
- To uninstall on Windows, use **Settings** › **Apps**. On macOS and
  Linux, run **Uninstall EasyShapes** in the installation folder.
- Uninstalling keeps EasyShapes' data, including the projects saved in
  its folder. To delete it too, tick **Delete Shapespyer assets and
  configuration** on the uninstaller's last page. Leave it unticked when
  you update.
{% endif %}

## Where EasyShapes keeps your data

EasyShapes saves your projects and the Shapespyer settings in:

- Windows: `%APPDATA%\SimNavi\Shapespyer\`
- macOS: `~/Library/Application Support/Shapespyer/`
- Linux: `~/.local/share/Shapespyer/` (projects) and
  `~/.config/Shapespyer/` (settings)

## GROMACS <small>optional</small> { #gromacs data-toc-label="GROMACS" }

EasyShapes builds structures on its own. To equilibrate them
(**Analysis** › **Equilibration**), it runs
[GROMACS](https://www.gromacs.org), which you install yourself.

- Install GROMACS by following the
  [GROMACS installation guide](https://manual.gromacs.org/current/install-guide/index.html).
  On Linux and macOS, package managers offer it (for example apt,
  Homebrew or conda-forge). On Windows, GROMACS has to be built from
  source; running EasyShapes inside WSL (Linux on Windows) is simpler.
- EasyShapes runs `gmx` from your `PATH`. The **Engine** item in the
  status bar shows the GROMACS version it found, or why it can't run it.
- If your GROMACS program has another name or is not on `PATH` (for
  example `gmx_mpi`), set it in the Shapespyer `config.yaml`, in the
  settings folder listed under
  [Where EasyShapes keeps your data](#where-easyshapes-keeps-your-data).
  Create the file if it isn't there:
  ```yaml
  gmx_executable: /path/to/gmx
  ```

#### GROMACS on ESS VISA

On ESS VISA, GROMACS runs only inside an Apptainer image, so EasyShapes
can't find `gmx`. On each new ESS VISA instance, run this once in a
terminal:

{% if app_version == 'dev' %}
Download `setup-gmx-visa.sh` from the latest release on the
[GitHub Releases page](https://github.com/easyscience/shapes-app/releases),
then run `bash setup-gmx-visa.sh`.
{% else %}
```txt
curl -LsSf https://github.com/easyscience/shapes-app/releases/download/v{{ app_version }}/setup-gmx-visa.sh | bash
```
{% endif %}

It creates `~/bin/gmx`, which runs GROMACS from the image, and sets it
as `gmx_executable` in `config.yaml`. If `config.yaml` already exists,
it prints the line to add yourself. Restart EasyShapes if it is open.

## Development Setup

To work on the EasyShapes code itself (tests, formatting,
documentation), see the
[Contributing Guidelines](https://github.com/easyscience/shapes-app/blob/master/CONTRIBUTING.md).
