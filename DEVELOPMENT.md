# Developing EasyShapes

How to set up EasyShapes to work on its code. To install the
application, see the
[Installation page](https://easyscience.github.io/shapes-app/latest/installation-and-setup/).
For branches, pull requests and code checks, see
[CONTRIBUTING.md](CONTRIBUTING.md).

## Workspace

Clone shapes-app and EasyApp into the same folder:

```txt
git clone --branch develop https://github.com/easyscience/shapes-app.git
git clone --branch develop https://github.com/easyscience/EasyApp.git
```

The Qt Creator project, `src/easyshapes_app.qmlproject`, reads
EasyApp's QML from the EasyApp folder next to shapes-app.

Keep the workspace out of OneDrive and other synced folders. Pixi
keeps its environment in `shapes-app/.pixi/`, and synced folders on
Windows can break it.

## Running the app with Pixi

Install [Git](https://git-scm.com/downloads) and
[Pixi](https://pixi.prefix.dev/latest/installation). Then, in the
`shapes-app` folder:

```txt
pixi install
pixi run post-install
pixi run easyshapes-py
```

`pixi install` installs Python and every package, including the tools
for tests and documentation. `pixi run post-install` adds prettier,
which the format checks use.

After `git pull`, run `pixi install` again. Don't use `pixi update` for
this: it moves packages past the versions `pixi.lock` pins.

To remove the setup, delete the `shapes-app` folder. Projects and
Shapespyer settings stay in their own folders, listed under
[Where EasyShapes keeps your data](https://easyscience.github.io/shapes-app/latest/installation-and-setup/#where-easyshapes-keeps-your-data).
