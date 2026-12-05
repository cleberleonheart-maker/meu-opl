#!/bin/sh
# Environment for building "Meu OPL" (custom Open PS2 Loader build).
# Usage: . ./ps2env.sh && make clean release IGS=1 PADEMU=1

PS2DEV_ROOT="/home/cleberleonheart/toolchains"

export PS2DEV="$PS2DEV_ROOT/ps2dev"
export PS2SDK="$PS2DEV/ps2sdk"
export GSKIT="$PS2DEV/gsKit"

export PATH="$PS2DEV_ROOT/venv/bin:$PS2DEV/bin:$PS2DEV/ee/bin:$PS2DEV/iop/bin:$PS2SDK/bin:$PATH"

export PS2MAKE="$PS2DEV/ee/bin/mips64r5900el-ps2-elf-"
export IOPMAKE="$PS2DEV/iop/bin/mipsel-none-elf-"

echo "PS2SDK   = $PS2SDK"
echo "GSKIT    = $GSKIT"
echo "compiler = $(mips64r5900el-ps2-elf-gcc --version | head -1)"
