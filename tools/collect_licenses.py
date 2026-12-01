# SPDX-FileCopyrightText: 2026 EasyScience contributors <https://github.com/easyscience>
# SPDX-License-Identifier: BSD-3-Clause
"""
Copy the licence files of every package in the built app.

Run after pixi run freeze. The files go into dist/easyshapes/licenses,
one folder per package, with the app's own LICENSE, COPYING,
COPYING.LESSER and DEPENDENCIES.md.
"""

import ast
import json
import shutil
import sys
import sysconfig
from importlib.metadata import distributions
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
BUILD = ROOT / 'build' / 'easyshapes'
DIST = ROOT / 'dist' / 'easyshapes'
MANUAL = ROOT / 'tools' / 'licenses'
LICENCE_NAMES = ('LICEN', 'COPYING', 'NOTICE')


def bundled_sources(build=BUILD):
    """
    Return the source paths of everything PyInstaller put in the build.

    They come from its lists in the build folder: the collected files
    and the packed Python modules.
    """
    collected = ast.literal_eval((build / 'COLLECT-00.toc').read_text(encoding='utf-8'))[0]
    modules = ast.literal_eval((build / 'PYZ-00.toc').read_text(encoding='utf-8'))[1]
    return {Path(source) for _, source, _ in [*collected, *modules] if source != '-'}


def licence_files(sources, prefix):
    """
    Find the package owning each bundled file, and its licence files.

    Only files inside the environment at prefix need an owner. Return
    the licence files by package name, as (path, path in the package's
    folder) pairs, and the bundled files no package owns.
    """
    rest = {path for path in sources if path.is_relative_to(prefix)}
    found = {}
    for record in (prefix / 'conda-meta').glob('*.json'):
        meta = json.loads(record.read_text(encoding='utf-8'))
        owned = rest & {prefix / name for name in meta['files']}
        if owned:
            rest -= owned
            source = meta.get('link', {}).get('source')
            folder = Path(source) / 'info' / 'licenses' if source else None
            files = sorted(folder.rglob('*')) if folder and folder.is_dir() else []
            found[meta['name']] = [(f, f.relative_to(folder)) for f in files if f.is_file()]
    site_packages = sysconfig.get_path('purelib', vars={'base': str(prefix)})
    for dist in distributions(path=[site_packages]):
        names = dist.files or []
        owned = rest & {Path(dist.locate_file(name)) for name in names}
        if owned:
            rest -= owned
            found[dist.metadata['Name']] = [
                (Path(dist.locate_file(name)), Path(*name.parts[1:]))
                for name in names
                if name.parts[0].endswith('.dist-info')
                and ('licenses' in name.parts or name.name.upper().startswith(LICENCE_NAMES))
            ]
    return found, rest


def main(build=BUILD, dist=DIST, prefix=Path(sys.prefix)):
    """
    Fill the build's licenses folder.

    Stop with their names if a package has no licence files, or if a
    bundled file has no owner. A package's files can also come from
    tools/licenses/<package>, written by hand.
    """
    found, unowned = licence_files(bundled_sources(build), prefix)
    missing = [name for name, files in found.items() if not files and not (MANUAL / name).is_dir()]
    if missing or unowned:
        sys.exit(f'No licence files: {sorted(missing)}. No owner: {sorted(map(str, unowned))}')
    target = dist / 'licenses'
    shutil.rmtree(target, ignore_errors=True)
    for name, files in found.items():
        if not files:
            shutil.copytree(MANUAL / name, target / name)
        for file, relative in files:
            (target / name / relative).parent.mkdir(parents=True, exist_ok=True)
            shutil.copy2(file, target / name / relative)
    for own in ('LICENSE', 'COPYING', 'COPYING.LESSER', 'DEPENDENCIES.md'):
        shutil.copy2(ROOT / own, target)


if __name__ == '__main__':
    main()
