
pcb:
  kicad ./pcb/chiral.kicad_pro

pcb-drc:
  kicad-cli pcb drc --output --all-track-errors --schematic-parity --format=json --severity-all ./pcb/chiral.kicad_pcb

@gen-gerbers:
  kicad-cli pcb export gerbers --cl --board-plot-params \
    --output ./pcb/gerber/chiral-keyboard \
    ./pcb/chiral.kicad_pcb

@gen-drill:
  kicad-cli pcb export drill \
    --output ./pcb/gerber/chiral-keyboard \
    ./pcb/chiral.kicad_pcb

gerbers:
  #!/usr/bin/env sh
  rm -rf ./pcb/chiral-keyboard.zip ./pcb/gerber
  just gen-gerbers gen-drill
  cd ./pcb/gerber
  zip -r ../chiral-keyboard.zip ./chiral-keyboard

svg-schematic:
  kicad-cli sch export svg -t arcana ./pcb/chiral.kicad_sch

svg-pcb:
  kicad-cli pcb export svg --layers '*' --mode-single -o pcb.svg ./pcb/chiral.kicad_pcb

svg: svg-schematic svg-pcb
