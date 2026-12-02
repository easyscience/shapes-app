# SPDX-FileCopyrightText: 2026 EasyScience contributors <https://github.com/easyscience>
# SPDX-License-Identifier: BSD-3-Clause
# Downloads the EasyShapes installer for Windows and starts it.
$ErrorActionPreference = 'Stop'
# Windows PowerShell's progress bar makes downloads many times slower
$ProgressPreference = 'SilentlyContinue'

$version = '@VERSION@'
$name = "EasyShapes-$version-windows-x86_64.exe"
$installer = Join-Path $env:TEMP $name
Invoke-WebRequest "https://github.com/easyscience/shapes-app/releases/download/v$version/$name" -OutFile $installer
Start-Process -FilePath $installer -Wait
Remove-Item $installer
