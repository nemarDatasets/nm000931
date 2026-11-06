#!/usr/bin/env bash
# Re-run the BIDS conversion of doi_10_25430_researchdata_cab_unipd_it_00001405 from sourcedata/unipd_10.25430_researchdata.cab.unipd.it.00001405/ (converter commit 64eccadb13).
# usage: bash code/conversion/run.sh <deposit root (this dataset)> <new output dir> [work dir]
# Needs python 3.12 with code/conversion/requirements.txt. The converter reads the census record of the release
# (code/conversion/inputs/); reproduce.py points it at sourcedata/unipd_10.25430_researchdata.cab.unipd.it.00001405/ instead of the campaign path
# (/voyager/ceph/groups/sdp190/bpinto/fnirs-bids-20261104/raw/doi_10_25430_researchdata_cab_unipd_it_00001405). Archives are staged (extracted) into the work dir. Output is a new BIDS tree; compare with this one.
set -euo pipefail
ROOT=$(cd "$1" && pwd); OUT=$2; WORK=${3:-$(mktemp -d)}
HERE=$ROOT/code/conversion
cd "$HERE/scripts"
python "$HERE/reproduce.py" --id doi_10_25430_researchdata_cab_unipd_it_00001405 --source "$ROOT/sourcedata/unipd_10.25430_researchdata.cab.unipd.it.00001405" --inputs "$HERE/inputs" \
  --out "$OUT" --work "$WORK" --config "fnirs_bids/configs/doi_10_25430_researchdata_cab_unipd_it_00001405.json" --commit 64eccadb13
