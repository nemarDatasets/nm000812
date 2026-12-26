#!/usr/bin/env bash
# Re-run the BIDS conversion of osf_f8sq3 from a local OSF download (converter commit 9f43008597).
# usage: bash code/conversion/run.sh <deposit root (this dataset)> <new output dir> [work dir]
# Needs python 3.12 with code/conversion/requirements.txt. The converter reads the census record of the release
# (code/conversion/inputs/); reproduce.py reads the OSF project root from OSF_SOURCE.
# Archives are staged (extracted) into the work dir. Output is a new BIDS tree; compare with this one.
set -euo pipefail
ROOT=$(cd "$1" && pwd); OUT=$2; WORK=${3:-$(mktemp -d)}
SOURCE=$(cd "${OSF_SOURCE:?Set OSF_SOURCE to the downloaded project root}" && pwd)
HERE=$ROOT/code/conversion
cd "$HERE/scripts"
python "$HERE/reproduce.py" --id osf_f8sq3 --source "$SOURCE" --inputs "$HERE/inputs" \
  --out "$OUT" --work "$WORK" --config "fnirs_bids/configs/osf_f8sq3.json" --commit 9f43008597
