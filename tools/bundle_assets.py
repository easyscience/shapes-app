# SPDX-FileCopyrightText: 2026 EasyScience contributors <https://github.com/easyscience>
# SPDX-License-Identifier: BSD-3-Clause
"""
Copy shapespyer's asset library into the build.

pixi run freeze runs this first. The asset index and its files come
from shapespyer's main branch and go into build/LocalAssets. On a first
start, the app copies them to where shapespyer's library keeps its
downloads, so it works without GitLab.
"""

import hashlib
import shutil
import subprocess  # noqa: S404 - only runs git
import sys
import tempfile
from pathlib import Path

import yaml

ROOT = Path(__file__).resolve().parents[1]
TARGET = ROOT / 'build' / 'LocalAssets'
REPO_URL = 'https://gitlab.com/simnavi/shapespyer.git'
# Where the index's URLs point: the files of shapespyer's main branch
RAW_PREFIX = 'https://gitlab.com/simnavi/shapespyer/-/raw/main/'


def copy_assets(repo, target=TARGET):
    """
    Copy the asset index and its files from a checkout of shapespyer.

    The index becomes remote_index.yml, and each file goes to
    <type>/<name>/<file>, as the library downloads it. Stop if a URL
    in the index doesn't point into the repository, or a file doesn't
    match its hash: the app would then download the file again.
    """
    index_file = repo / 'assets' / 'index.yml'
    index = yaml.safe_load(index_file.read_text(encoding='utf-8'))
    shutil.rmtree(target, ignore_errors=True)
    target.mkdir(parents=True)
    shutil.copy2(index_file, target / 'remote_index.yml')
    for asset_type, records in index.items():
        for record in records:
            folder = target / asset_type / record['name']
            folder.mkdir(parents=True)
            for file in record['remote']:
                url = file['url']
                if not url.startswith(RAW_PREFIX):
                    sys.exit(f"Not a file of shapespyer's main branch: {url}")
                source = repo / url.removeprefix(RAW_PREFIX)
                if hashlib.sha256(source.read_bytes()).hexdigest() != file['hash']:
                    sys.exit(f'{source} does not match its hash in the index')
                shutil.copy2(source, folder / file['fname'])


def main(target=TARGET):
    """
    Fill build/LocalAssets from shapespyer's main branch.

    The repository is big, so the clone fetches only assets/ and the
    files at its top. It keeps line endings as they are: CRLF would
    break the hashes. GitLab doesn't count clones against its limit.
    """
    with tempfile.TemporaryDirectory() as repo:
        options = ['--depth=1', '--branch=main', '--filter=blob:none', '--sparse']
        subprocess.run(  # noqa: S603 - fixed arguments
            ['git', 'clone', *options, '--config=core.autocrlf=false', REPO_URL, repo],  # noqa: S607
            check=True,
        )
        subprocess.run(  # noqa: S603 - fixed arguments
            ['git', '-C', repo, 'sparse-checkout', 'set', 'assets'],  # noqa: S607
            check=True,
        )
        copy_assets(Path(repo), target)


if __name__ == '__main__':
    main()
