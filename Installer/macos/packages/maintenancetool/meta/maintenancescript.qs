// SPDX-FileCopyrightText: 2026 EasyScience contributors <https://github.com/easyscience>
// SPDX-License-Identifier: BSD-3-Clause

function Component() {
    if (installer.isInstaller())
        installer.setInstallerBaseBinary("@TargetDir@/maintenancetool/Uninstall EasyShapes.app");
}

Component.prototype.createOperations = function () {
    if (installer.isInstaller())
        component.createOperations();
};
