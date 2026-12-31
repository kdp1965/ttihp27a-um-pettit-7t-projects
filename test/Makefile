# The gate-level bench of the assembled tile: the container's netlist and the three
# tiles', one file (make -C ../harden gl copies out/<top>.nl.v here; the gds workflow copies
# the published one), on the Verilog models of both cell libraries: the PDK's
# sg13cmos5l_stdcell and sg13cmos5l7t from the pdk/ overlay (make -C ../harden pdk).
# There is no RTL run: the tile is an assembly of hardened layouts, and the tiles'
# sources live in their own repositories (TALL_MACRO, else local_build/BUILD.json, says
# which design is in the tall slot).  The TTLC-lite's bench and flash model come from its
# repository, ttihp27a-um-pettit-ttlc-7t, beside this one by default (TTLC_REPO).
SIM ?= icarus
FST ?= -fst
TOPLEVEL_LANG ?= verilog

ifneq ($(GATES),yes)
$(error the bench runs on the assembled netlist only: GATES=yes make, or make -C ../harden gl)
endif

PDK ?= ihp-sg13cmos5l
PDK_ROOT ?= $(abspath ../pdk)
PDK_LIBS_REF = $(PDK_ROOT)/$(PDK)/libs.ref
PDK_CELL_PREFIX = $(patsubst ihp-%,%,$(PDK))
SIM_BUILD = sim_build/gl
COMPILE_ARGS += -DGL_TEST -DFUNCTIONAL -DSIM
VERILOG_SOURCES += $(PDK_LIBS_REF)/$(PDK_CELL_PREFIX)_io/verilog/$(PDK_CELL_PREFIX)_io.v
VERILOG_SOURCES += $(wildcard $(PDK_LIBS_REF)/sg13cmos5l_stdcell/verilog/*_udp.v)
VERILOG_SOURCES += $(PDK_LIBS_REF)/sg13cmos5l_stdcell/verilog/sg13cmos5l_stdcell.v
VERILOG_SOURCES += $(PDK_LIBS_REF)/sg13cmos5l7t/verilog/sg13cmos5l7t.v
VERILOG_SOURCES += $(PWD)/gate_level_netlist.v
export TTLC_REPO ?= $(abspath ../../ttihp27a-um-pettit-ttlc-7t)
VERILOG_SOURCES += $(TTLC_REPO)/test/flash_model.v $(TTLC_REPO)/test/psram_model.v
VERILOG_SOURCES += $(PWD)/tb.v
TOPLEVEL = tb
COCOTB_TEST_MODULES = test

include $(shell cocotb-config --makefiles)/Makefile.sim
