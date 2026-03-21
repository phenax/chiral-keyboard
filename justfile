gerbers: clean gen-gerbers gen-drill zip-gerbers

svg: svg-schematic svg-pcb

@gen-gerbers:
  kicad-cli pcb export gerbers \
    -l B.Cu,B.Mask,B.Silkscreen,B.Paste,F.Cu,F.Mask,F.Silkscreen,F.Paste,Edge.Cuts \
    --precision 6 --no-x2 \
    --output ./pcb/gerber/chiral-keyboard \
    ./pcb/chiral.kicad_pcb

@gen-drill:
  kicad-cli pcb export drill \
    --format excellon --drill-origin absolute \
    --excellon-zeros-format decimal --excellon-oval-format alternate --excellon-units mm --excellon-separate-th \
    --generate-map --map-format gerberx2 \
    --output ./pcb/gerber/chiral-keyboard \
    ./pcb/chiral.kicad_pcb

pcb:
  kicad ./pcb/chiral.kicad_pro

pcb-drc:
  kicad-cli pcb drc --output --all-track-errors --schematic-parity --format=json --severity-all ./pcb/chiral.kicad_pcb

@clean:
  rm -rf ./pcb/chiral-keyboard.zip ./pcb/gerber

zip-gerbers:
  cd ./pcb/gerber && zip -r ../chiral-keyboard.zip ./chiral-keyboard

svg-schematic:
  kicad-cli sch export svg -t arcana ./pcb/chiral.kicad_sch

svg-pcb:
  kicad-cli pcb export svg --layers '*' --mode-single -o pcb.svg ./pcb/chiral.kicad_pcb
