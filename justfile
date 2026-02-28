
pcb:
  kicad ./pcb/chiral.kicad_pro

pcb-drc:
  kicad-cli pcb drc --output --all-track-errors --schematic-parity --format=json --severity-all ./pcb/chiral.kicad_pcb

pcb-export:
  #!/usr/bin/env sh
  rm -rf ./pcb/chiral-keyboard.zip ./pcb/gerber
  kicad-cli pcb export gerbers --output ./pcb/gerber/chiral-keyboard ./pcb/chiral.kicad_pcb
  kicad-cli pcb export drill --output ./pcb/gerber/chiral-keyboard ./pcb/chiral.kicad_pcb
  cd ./pcb/gerber
  zip -r ../chiral-keyboard.zip ./chiral-keyboard

