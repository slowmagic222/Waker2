#!/bin/bash
# sweep.sh PFX STATE... : a full 360 turn of the camera (right stick held, ~140 frames a turn) in each state, 8 window shots a turn, one sheet
R=/Volumes/ssd1/phantom-research; P=$1; shift
export PH_BIN_DIR=${PH_BIN_DIR:-$R/tmp/v80c/games/ph/build/macos-release/frontend} DATA=$R/run/data2 TMPDIR=$R/tmp PH_TEST_SETTINGS=$R/run/data3/settings.ini PH_TEST_WINDOW=640x400
for s in "$@"; do
  { echo "40 rstick 1,0 160"; for k in 0 1 2 3 4 5 6 7; do echo "$((40+k*18)) wSHOTr$k.png"; done; } | sort -n | timeout 300 $R/scripts/step.sh $R/ck/$s.state ${P}_$s 200 --wide1610 >/dev/null 2>&1
done
$R/venv/bin/python -I - "$P" "$@" <<'Q'
import sys,os
from PIL import Image, ImageDraw
R='/Volumes/ssd1/phantom-research/shots/step'; P=sys.argv[1]; S=sys.argv[2:]
out=Image.new('RGB',(240*8,150*len(S)+0)); d=ImageDraw.Draw(out)
for j,s in enumerate(S):
    for k in range(8):
        p=f'{R}/{P}_{s}_r{k}.png'
        if os.path.exists(p): out.paste(Image.open(p).convert('RGB').resize((240,150)),(k*240,j*150))
    d.text((4,j*150+138),s,fill=(255,255,0))
out.save(f'/Volumes/ssd1/phantom-research/tmp/{P}.jpg',quality=80)
Q
