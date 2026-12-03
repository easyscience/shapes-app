// SPDX-FileCopyrightText: 2026 EasyScience contributors <https://github.com/easyscience>
// SPDX-License-Identifier: BSD-3-Clause

// Loaded by the installer and the uninstaller alike. The uninstaller runs
// no component script, so its pages are set up here
function Controller() {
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
