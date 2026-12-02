# SPDX-FileCopyrightText: 2026 EasyScience contributors <https://github.com/easyscience>
# SPDX-License-Identifier: BSD-3-Clause
"""PyInstaller's QtNetwork rule, without the system OpenSSL on Linux.

On Linux it would bundle the system's OpenSSL, older than the one
Python's ssl module needs.
"""

from PyInstaller import compat
from PyInstaller.utils.hooks.qt import add_qt6_dependencies
from PyInstaller.utils.hooks.qt import pyside6_library_info

hiddenimports, binaries, datas = add_qt6_dependencies(__file__)
if not compat.is_linux:
    binaries += pyside6_library_info.collect_qtnetwork_files()
