The gate-level bench of the assembled tile (`GATES=yes make`, or `make -C ../harden gl` on the
assembled netlist): `test.py` drives the container's select and checks each tile with
checks taken from its own bench. `microcpu.py` is the MicroCPU's assembler and model
(from ttihp27a-um-pettit-microcpu-7t `tools/`), `uadpcm.py` the ADPCM codec's reference
(from ttihp27a-um-pettit-adpcm-7t `tools/`).
