#!/usr/bin/env csh

source /opt/tools/env/cshrc.synopsys

set echo

setenv PROJ_ROOT `git rev-parse --show-toplevel`

# Clean previous outputs
rm -rf csrc simv simv.daidir ucli.key

# Compile with VCS
vcs -full64 -sverilog +v2k \
  -debug_access+all \
  -timescale=1ns/1ps \
  -o simv \
  -f ${PROJ_ROOT}/SIM/tb_clark_park_tr.f || exit 1

# Run simulation
./simv || exit 1
