# Developing EasyShapes

How to set up EasyShapes to work on its code. To install the
application, see the
[Installation page](https://easyscience.github.io/shapes-app/latest/installation-and-setup/).
For branches, pull requests and code checks, see
[CONTRIBUTING.md](CONTRIBUTING.md).

## Workspace

Get shapes-app and set up its environment as described in
[CONTRIBUTING.md](CONTRIBUTING.md), sections
[2](CONTRIBUTING.md#2-getting-the-code) and
[3](CONTRIBUTING.md#3-setting-up-the-development-environment). Then
clone EasyApp into the folder that holds shapes-app:

```txt
git clone --branch develop https://github.com/easyscience/EasyApp.git
```

The Qt Creator project, `src/easyshapes_app.qmlproject`, reads
EasyApp's QML from there.

Keep the workspace out of OneDrive and other synced folders. Pixi
keeps its environment in `shapes-app/.pixi/`, and synced folders on
Windows can break it.

## Running the app with Pixi

In the `shapes-app` folder:

```txt
pixi run easyshapes-py
```

After `git pull`, run `pixi install` again. Don't use `pixi update` for
this: it moves packages past the versions `pixi.lock` pins.

To remove the setup, delete the `shapes-app` folder. Projects and
Shapespyer settings stay in their own folders, listed under
[Where EasyShapes keeps your data](https://easyscience.github.io/shapes-app/latest/installation-and-setup/#where-easyshapes-keeps-your-data).

## GUI work in Qt Creator

GUI layout work needs no Python. Qt Creator runs the QML with the mock
backend: `Gui/Globals/BackendWrapper.qml` takes the mock from
`Backends/` when the Python backend isn't there.

1. With the Qt Online Installer, install Qt Creator and Qt 6.11, with
   the **Qt Quick 3D** and **Qt Graphs** add-ons. 6.11 matches the
   PySide6 version that `pixi.toml` pins.
2. In Qt Creator, open `src/easyshapes_app.qmlproject` and choose the
   Qt 6.11 kit.
3. Run the project. It starts `src/easyshapes_app/main.qml`.

## Working with an EasyApp branch

By default the Pixi environment installs EasyApp from its `develop`
branch on GitHub, at the commit that `pixi.lock` pins. Edits in your
EasyApp clone don't reach `pixi run easyshapes-py`. There are three
ways to try them.

### QML only: Qt Creator or `easyshapes-qml`

The Qt Creator project and the `easyshapes-qml` task read EasyApp
straight from the clone next to shapes-app, so they show the branch
checked out there. Both run the GUI with the mock backend, without
Python. `easyshapes-qml` needs the `qml` program of a Qt installation
on your `PATH`:

```txt
pixi run easyshapes-qml
```

### Python app with the local clone

Install the clone into the Pixi environment:

```txt
pixi run python -m pip install --no-deps --editable ../EasyApp
```

`pixi run easyshapes-py` then uses the clone, with your edits, until
`pixi.lock` changes or you run `pixi reinstall`. Both bring back the
pinned EasyApp.

### Python app with an EasyApp branch on GitHub

Replace `@develop` with your branch in the `EasyApplication` line of
`pyproject.toml`, then run `pixi install`. After each push to the
branch, run `pixi update easyapplication`. If you commit this on a
shapes-app branch, CI tests both branches together. Switch back to
`@develop` before merging.

When an EasyApp change is merged into its `develop`, move the pin with
`pixi update easyapplication` and commit the changed `pixi.lock`.

## shapespyer

The app installs shapespyer from PyPI, at the version that
`pyproject.toml` names. There are two ways to try a shapespyer change
in the app.

With a local clone, install it into the Pixi environment the same way
as an EasyApp clone:

```txt
pixi run python -m pip install --no-deps --editable ../shapespyer
```

With a branch on GitLab, replace `shapespyer~=…` in `pyproject.toml`
with
`shapespyer @ git+https://gitlab.com/simnavi/shapespyer.git@<branch>`
and run `pixi install`. To get new commits from the branch, clear
Pixi's PyPI cache first, then update:

```txt
pixi clean cache --pypi
pixi update shapespyer
```

The shapespyer repository is large, so each of these installs
downloads it again and takes a while. Clearing the cache also removes
the cached wheels of other packages, which then download again too.
Switch back to a released version before merging.

shapespyer itself is developed with uv, not Pixi. Its setup is in
[dev_docs/shapespyer.md](https://gitlab.com/simnavi/shapespyer/-/blob/main/dev_docs/shapespyer.md).

## Building the app locally

```txt
pixi run freeze
```

This builds the app with PyInstaller into `dist/easyshapes/`. It first
copies shapespyer's assets into the build from a sparse clone of
shapespyer's `main` branch, so it needs Git and internet.
