# SPDX-FileCopyrightText: 2026 EasyScience contributors <https://github.com/easyscience>
# SPDX-License-Identifier: BSD-3-Clause

import pytest

from easyshapes_app.Backends.real_py.logic.examples import make_examples


@pytest.mark.fast
def test_same_version_keeps_the_examples(tmp_path):
    (tmp_path / 'MLV').mkdir()
    (tmp_path / 'MLV' / 'marker.txt').write_text('old', encoding='utf-8')
    (tmp_path / 'version.txt').write_text('1.0.0', encoding='utf-8')

    make_examples(tmp_path, ['MLV'], version='1.0.0')

    assert (tmp_path / 'MLV' / 'marker.txt').is_file()


@pytest.mark.fast
def test_failed_rebuild_keeps_the_old_example_and_note(tmp_path):
    (tmp_path / 'MLV').mkdir()
    (tmp_path / 'MLV' / 'marker.txt').write_text('old', encoding='utf-8')
    (tmp_path / 'version.txt').write_text('1.0.0', encoding='utf-8')

    # The offline library has no lipids, so building MLV fails
    with pytest.raises((OSError, ValueError, LookupError)):
        make_examples(tmp_path, ['MLV'], version='1.1.0')

    assert (tmp_path / 'MLV' / 'marker.txt').is_file()
    assert (tmp_path / 'version.txt').read_text(encoding='utf-8') == '1.0.0'
