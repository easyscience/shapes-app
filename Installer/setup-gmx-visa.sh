#!/bin/bash
# SPDX-FileCopyrightText: 2026 EasyScience contributors <https://github.com/easyscience>
# SPDX-License-Identifier: BSD-3-Clause
# Sets up GROMACS for EasyShapes on an ESS VISA instance, once per
# instance. ESS VISA has GROMACS only inside an Apptainer image, so
# ~/bin/gmx runs it from there, and Shapespyer's config.yaml points
# EasyShapes to it.
set -euo pipefail

images_dir=/apps/containers/bin/gromacs
wrapper="$HOME/bin/gmx"
config="$HOME/.config/Shapespyer/config.yaml"

shopt -s nullglob
images=("$images_dir"/gromacs-*.sif)
if [[ ${#images[@]} -eq 0 ]]; then
    echo "No GROMACS image found in $images_dir." >&2
    exit 1
fi
# The newest version, when ESS VISA has several
image=$(printf '%s\n' "${images[@]}" | sort -V | tail -n 1)
if ! apptainer=$(command -v apptainer); then
    echo 'apptainer was not found.' >&2
    exit 1
fi

# Full paths, because the menu's PATH can be shorter than a terminal's.
# --nv gives GROMACS the graphics card, when the instance has one
mkdir -p "$(dirname "$wrapper")"
cat > "$wrapper" <<EOF
#!/bin/bash
exec "$apptainer" exec --nv "$image" gmx "\$@"
EOF
chmod +x "$wrapper"

mkdir -p "$(dirname "$config")"
if [[ -e "$config" ]]; then
    echo "$config exists. Add this line to it yourself:"
    echo "gmx_executable: $wrapper"
else
    echo "gmx_executable: $wrapper" > "$config"
fi

"$wrapper" --version | grep -E 'GROMACS version|GPU support'
