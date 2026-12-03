// SPDX-FileCopyrightText: 2026 EasyScience contributors <https://github.com/easyscience>
// SPDX-License-Identifier: BSD-3-Clause

function Component() {
    if (installer.isInstaller()) {
        component.loaded.connect(this, Component.prototype.loaded);
        if (systemInfo.kernelType === "darwin")
            installer.installationFinished.connect(clearQuarantine);
    }
}

// macOS may refuse to start an installed app that still carries the download mark
function clearQuarantine() {
    installer.execute("/usr/bin/xattr",
        ["-r", "-d", "com.apple.quarantine", installer.value("TargetDir")]);
}

Component.prototype.loaded = function () {
    if (systemInfo.kernelType === "winnt") {
        installer.addWizardPage(component, "ShortcutWidget", QInstaller.StartMenuSelection);
    } else if (systemInfo.kernelType === "linux") {
        installer.addWizardPage(component, "SymlinkWidget", QInstaller.StartMenuSelection);
    }
}

Component.prototype.createOperations = function () {
    component.createOperations();
    if (systemInfo.kernelType === "winnt") {
        var page = component.userInterface("ShortcutWidget");
        if (page && page.createDesktopShortcut.checked) {
            component.addOperation("CreateShortcut", "@TargetDir@/easyshapes.exe",
                "@DesktopDir@/EasyShapes.lnk");
        }
        if (page && page.createStartMenuShortcut.checked) {
            component.addOperation("CreateShortcut", "@TargetDir@/easyshapes.exe",
                "@StartMenuDir@/EasyShapes.lnk",
                "workingDirectory=@TargetDir@");
            component.addOperation("CreateShortcut", "@TargetDir@/@MaintenanceToolName@.exe",
                "@StartMenuDir@/Uninstall EasyShapes.lnk", "--start-uninstaller",
                "workingDirectory=@TargetDir@");
        }
    } else if (systemInfo.kernelType === "linux") {
        var page = component.userInterface("SymlinkWidget");
        if (page && page.createMenuEntry.checked) {
            component.addOperation("Mkdir", "@HomeDir@/.local/share/applications");
            component.addOperation("CreateDesktopEntry",
                "@HomeDir@/.local/share/applications/EasyShapes.desktop",
                "Type=Application\nName=EasyShapes\nExec=@TargetDir@/easyshapes\n" +
                "Icon=@TargetDir@/_internal/Gui/Resources/Logos/App.png\nCategories=Science;");
        }
        if (page && page.createUserLink.checked) {
            component.addOperation("Mkdir", "@HomeDir@/.local/bin");
            component.addOperation("CreateLink", "@HomeDir@/.local/bin/easyshapes",
                "@TargetDir@/easyshapes");
        }
    }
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
