# SPDX-FileCopyrightText: 2026 EasyScience contributors <https://github.com/easyscience>
# SPDX-License-Identifier: BSD-3-Clause
"""conda-forge's certifi looks for the CA bundle in <prefix>/ssl."""

import certifi
from PyInstaller.utils.hooks import collect_data_files

datas = [*collect_data_files('certifi'), (certifi.where(), 'ssl')]
