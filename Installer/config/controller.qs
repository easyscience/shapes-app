// SPDX-FileCopyrightText: 2026 EasyScience contributors <https://github.com/easyscience>
// SPDX-License-Identifier: BSD-3-Clause

// The folders the box on the Finished page deletes; empty when it can't
var dataFolders = [];

// Loaded by the installer and the uninstaller alike. The uninstaller runs
// no component script, so its pages are set up here
function Controller() {
    if (installer.isUninstaller())
        installer.finishButtonClicked.connect(removeShapespyerData);
}

// Shapespyer's settings folder and its default data folder (app_path), as
// shapespyer's platformdirs finds them
function shapespyerDirs() {
    var home = installer.value("HomeDir");
    if (systemInfo.kernelType === "winnt") {
        var winDir = installer.environmentVariable("APPDATA") + "\\SimNavi\\Shapespyer";
        return { config: winDir, data: winDir };
    }
    if (systemInfo.kernelType === "darwin") {
        var macDir = home + "/Library/Application Support/Shapespyer";
        return { config: macDir, data: macDir };
    }
    return {
        config: (installer.environmentVariable("XDG_CONFIG_HOME") || home + "/.config")
            + "/Shapespyer",
        data: (installer.environmentVariable("XDG_DATA_HOME") || home + "/.local/share")
            + "/Shapespyer"
    };
}

// Both modes: "Click Finish" instead of QtIFW's "Select Finish".
// Uninstall: the Finished page's "run it" box, which QtIFW hides there,
// offers to delete Shapespyer's default folders, unticked. Greyed when
// config.yaml moves app_path: that folder is the user's to delete
Controller.prototype.FinishedPageCallback = function () {
    var page = gui.currentPageWidget();
    page.FinishText.text = page.FinishText.text.replace("Select", "Click");
    if (!installer.isUninstaller())
        return;
    var dirs = shapespyerDirs();
    var configFile = dirs.config + "/config.yaml";
    var moved = installer.fileExists(configFile)
        && /^app_path:[ \t]*(\S.*?)[ \t]*$/m.exec(installer.readFile(configFile, "UTF-8"));
    dataFolders = moved ? [] : [dirs.data, dirs.config].filter(function (dir, i, all) {
        return all.indexOf(dir) === i && installer.fileExists(dir);
    });
    if (!moved && !dataFolders.length)
        return;
    page.RunItCheckBox.text = "Delete Shapespyer assets and configuration";
    page.RunItCheckBox.checked = false;
    page.RunItCheckBox.enabled = !moved;
    page.RunItCheckBox.visible = true;
    page.MessageLabel.text += moved
        ? "\n\nEasyShapes' data is set to " + moved[1] + " and can't be deleted by the uninstaller."
        : "\n\nEasyShapes' data stays in " + dataFolders.join(" and ")
            + ", with the projects saved there.";
};

// Finish clicked after an uninstall: deletes the folders the Finished
// page's box named, if it is ticked. QtIFW has no operation that deletes
// a folder with files in it, so the system's own command does
function removeShapespyerData() {
    if (!gui.pageById(QInstaller.InstallationFinished).RunItCheckBox.checked)
        return;
    dataFolders.forEach(function (dir) {
        if (systemInfo.kernelType === "winnt")
            installer.execute("cmd", ["/c", "rmdir", "/s", "/q", dir]);
        else
            installer.execute("/bin/rm", ["-rf", dir]);
    });
}
