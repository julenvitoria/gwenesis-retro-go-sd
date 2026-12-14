#!/bin/sh
# Copy the Thumb-2 68000 core from its development tree (megacd-retro-go-sd,
# where test68k/ checks it against SingleStepTests).
#   src/cpu68k/sync_from_megacd.sh /path/to/megacd-retro-go-sd
set -e
src=$1
dst=$(dirname "$0")
cp "$src"/src/cpu68k/cpu68k.c "$src"/src/cpu68k/cpu68k.h "$src"/src/cpu68k/offsets.c \
   "$src"/src/cpu68k/gen_offsets.sh "$src"/tools/gen68k.py "$dst"/
cp "$src"/src/m68k/m68k.h "$src"/src/m68k/m68kconf.h "$src"/src/m68k/m68kcpu.c "$src"/src/m68k/m68kcpu.h \
   "$src"/src/m68k/m68kops.h "$src"/src/m68k/macros.h \
   "$src"/src/m68k/m68ki_cycles_full.h "$src"/src/m68k/m68ki_instruction_jump_table_full.h "$dst"/m68k/
