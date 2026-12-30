# The 1x1 tile that holds the 1x2 micro tile and two micro tiles, built on this machine with
# this repository's container (tall_container.py, on the shuttle's ../tt/micro_container.py)
# and LibreLane:
#
#   make pdk                 ../pdk: the ciel PDK by symlinks + the 7T library from ../lib (for the
#                            7T cells' SPICE and Verilog models: LVS and the gate-level bench)
#   make prepare             build/: the container's configuration with the two placeholders (wipes build/)
#   make check               the three tiles of ../macros against their slots (pins, straps, power labels)
#                            (TALL=<macro> names the 1x2 tile's design for check, assemble and lvs:
#                            tt_um_pettit_ttlc_7t, the TTLC-lite, by default, tt_um_pettit_tall_test the
#                            slot's test design; the designs' own repositories publish the views, see
#                            macros/SOURCES.md)
#   make container TAG=c1    LibreLane on the container (three placeholder slots), the PDK's cells
#   make collect             the run checked, build/ihp-sg13cmos5l/views/ written
#   make assemble            out/: the container with the three tiles of ../macros in the slots
#   make lvs                 netgen LVS of out/ against the netlists, both libraries' models
#   make precheck            the shuttle's precheck on out/ (a 1x1 project)
#   make gl                  the gate-level bench (../test) on out/'s netlist
#   make promote             out/ -> ../local_build/ (what the gds workflow publishes)
#   make status RUN=build/ihp-sg13cmos5l/tt_um_pettit_7t_projects/src/runs/c1 ; make clean
#
# LibreLane and the tools come from the dev shell of a LibreLane checkout (LIBRELANE,
# 3.1.0rc1, the shuttle's); the PDK is the one ciel installed under PDK_ROOT, read through
# the overlay with --manual-pdk. The container tooling needs TT_VENV (klayout, yaml).
LIBRELANE ?= $(HOME)/projects/tiny_tapeout/librelane-3.1.0rc1
export PDK_ROOT ?= $(HOME)/projects/fossi
PDK = ihp-sg13cmos5l
SCL = sg13cmos5l_stdcell
OVERLAY_PDK = $(abspath ../pdk)
TOP = tt_um_pettit_7t_projects
TALL ?= tt_um_pettit_ttlc_7t
PYTHON ?= python3
TAG ?= $(shell date +%Y%m%d-%H%M%S)
TO ?=
# flow.py: LibreLane's Classic flow with the cut-rows step replaced (by overlap only)
FLOW = python3 $(CURDIR)/flow.py --pdk-root $(OVERLAY_PDK) --pdk $(PDK) --scl $(SCL) --run-tag $(TAG) $(if $(TO),--to $(TO),)

ifeq ($(IN_NIX_SHELL),)
NIX_RUN = nix-shell $(LIBRELANE)/shell.nix --run
else
NIX_RUN = sh -c
endif

TT_VENV ?= $(HOME)/projects/tiny_tapeout/ttihp27a/ttihp27a-um-pettit-flying-prisms/.venv-tt
TT_PDK_ROOT = $(or $(shell ls -d $(PDK_ROOT)/ciel/ihp-sg13/versions/*/ 2>/dev/null | head -1),$(PDK_ROOT))
TT_ENV = export PDK_ROOT=$(TT_PDK_ROOT) PDK=$(PDK) PATH=\$$PATH:$(TT_VENV)/bin GIT_PYTHON_REFRESH=quiet TALL_MACRO=$(TALL);
# the tools import gitpython, which needs a git the x86 venv can run: the nix shell's (NIX_RUN)
build = $(NIX_RUN) "$(TT_ENV) $(TT_VENV)/bin/python build.py $(1)"

OVERLAY_OK = $(OVERLAY_PDK)/$(PDK)/libs.tech/librelane/sg13cmos5l7t/config.tcl
BUILD = build/$(PDK)
CONTAINER_SRC = $(BUILD)/$(TOP)/src

pdk:
	$(PYTHON) ../tools/pdk_overlay.py --pdk-root $(PDK_ROOT)

$(OVERLAY_OK):
	$(MAKE) pdk

prepare:
	$(call build,prepare)

check:
	$(call build,check)

container: $(OVERLAY_OK)
	cd $(CONTAINER_SRC) && $(NIX_RUN) "$(FLOW) config_merged.json" 2>&1 | tee $(CURDIR)/container-$(TAG).log

collect:
	$(call build,collect)

assemble:
	$(call build,assemble)

lvs:
	$(call build,lvs) 2>&1 | tee lvs.log

promote:
	$(call build,promote)

RUN ?=
status:
	python3 status.py $(RUN)

clean:
	rm -rf build out lvs precheck_tmp *.log

.PHONY: pdk prepare check container collect assemble lvs promote status clean

# The shuttle's precheck on the assembled tile, from a submission-shaped copy (the powered
# netlist as the .v, as the tool's own checks read it)
PRECHECK_DIR = $(abspath precheck_tmp)
precheck:
	@test -f out/$(TOP).gds || (echo "no out/$(TOP).gds: make assemble"; exit 1)
	rm -rf $(PRECHECK_DIR) && mkdir -p $(PRECHECK_DIR)/gds $(PRECHECK_DIR)/lef
	cp out/$(TOP).gds $(PRECHECK_DIR)/gds/ && cp out/$(TOP).lef $(PRECHECK_DIR)/lef/ && cp out/$(TOP).pnl.v $(PRECHECK_DIR)/gds/$(TOP).v
	cp ../info.yaml $(PRECHECK_DIR)/info.yaml
	cd ../tt/precheck && $(NIX_RUN) "$(TT_ENV) $(TT_VENV)/bin/python precheck.py --gds $(PRECHECK_DIR)/gds/$(TOP).gds --tech $(PDK)" 2>&1 | tee $(CURDIR)/precheck.log

# The gate-level bench on the assembled netlist, with both libraries' Verilog models (the overlay)
COCOTB ?= $(HOME)/venvs/cocotb/bin
# (the tall slot's design is the assembled one, out/BUILD.json's)
TALL_ASSEMBLED = $(shell $(PYTHON) -c "import json; print(json.load(open('out/BUILD.json'))['slots']['tall']['macro'])" 2>/dev/null)
gl: $(OVERLAY_OK)
	cp out/$(TOP).nl.v ../test/gate_level_netlist.v
	cd ../test && PATH=$(COCOTB):$$PATH PDK_ROOT=$(OVERLAY_PDK) PDK=$(PDK) GATES=yes TALL_MACRO=$(TALL_ASSEMBLED) $(MAKE) -B

.PHONY: precheck gl
