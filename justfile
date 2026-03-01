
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

alias gerbers := pcb-export

svg-schematic:
  kicad-cli sch export svg -t arcana ./pcb/chiral.kicad_sch

svg-pcb:
  kicad-cli pcb export svg --layers '*' --mode-single -o pcb.svg ./pcb/chiral.kicad_pcb

svg: svg-schematic svg-pcb
