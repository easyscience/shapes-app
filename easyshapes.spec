# SPDX-FileCopyrightText: 2026 EasyScience contributors <https://github.com/easyscience>
# SPDX-License-Identifier: BSD-3-Clause
# PyInstaller build of the app, run by: pixi run freeze

import os
import sys

from PyInstaller.utils.hooks import collect_all

ICON = 'src/easyshapes_app/Gui/Resources/Logos/App.png'
# On Linux the app uses the system's own libraries, which match its desktop
# and graphics driver; only these helpers, which desktops may lack, ship
SHIPPED_SYSTEM_LIBRARIES = (
    'libxcb-cursor',
    'libxcb-icccm',
    'libxcb-image',
    'libxcb-keysyms',
    'libxcb-render-util',
    'libxcb-util',
)

easyapp_datas, easyapp_binaries, easyapp_hiddenimports = collect_all('EasyApplication')

a = Analysis(
    ['src/easyshapes_app/main.py'],
    pathex=['src/easyshapes_app'],
    binaries=easyapp_binaries,
    # shapespyer's assets, from pixi run freeze-assets: main.py copies
    # them on a first start
    datas=[('src/easyshapes_app', '.'), ('build/LocalAssets', 'LocalAssets'), *easyapp_datas],
    hiddenimports=easyapp_hiddenimports,
    hookspath=['tools/pyinstaller_hooks'],
)
if sys.platform.startswith('linux'):
    a.binaries = [
        (name, source, kind)
        for name, source, kind in a.binaries
        if not source.startswith(('/lib/', '/usr/lib/'))
        or name.startswith(SHIPPED_SYSTEM_LIBRARIES)
    ]

pyz = PYZ(a.pure)
exe = EXE(
    pyz,
    a.scripts,
    exclude_binaries=True,
    name='easyshapes',
    console=os.environ.get('EASYSHAPES_CONSOLE') == '1',
    icon=ICON,
    codesign_identity=os.environ.get('CODESIGN_MAC_IDENTITY') or None,
    entitlements_file='easyshapes.entitlements',
)
coll = COLLECT(exe, a.binaries, a.datas, name='easyshapes')
if sys.platform == 'darwin':
    app = BUNDLE(coll, name='EasyShapes.app', icon=ICON)
