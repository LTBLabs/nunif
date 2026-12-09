#!/bin/bash
# Launch the iw3 GUI from this checkout (used by the desktop menu entry).
cd "$(dirname "$(readlink -f "$0")")" || exit 1
# Less CUDA memory fragmentation: VDA_L at native 1080p peaks at 14.9 GB instead of 18.2 GB.
export PYTORCH_CUDA_ALLOC_CONF=${PYTORCH_CUDA_ALLOC_CONF:-expandable_segments:True}
exec uv run python3 -m iw3.gui "$@"
