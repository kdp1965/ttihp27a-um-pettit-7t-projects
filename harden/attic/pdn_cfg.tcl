# LibreLane's power grid plus one pair of straps on the horizontal layer (Metal3) across the
# strip above the slots, to tie the vertical Metal4 stripes over the tall tile, the spine and
# the right column together. The generic container has this for sky130 (tt/microtile/
# container/src/pdn_cfg.tcl); on IHP it gets by without, because the standard cell rows
# above the slots run the whole width and their Metal1 rails do the tying. Here the tall
# slot's box reaches 140.03 um (its top-edge jumpers), too close to the core top for
# OpenROAD's cut_rows to keep any row above it (it wants three rows between a macro's halo
# and the core top), so the rows of the top strip start at the spine and the left stripes
# would hang on the tall tile's straps alone. PDN_MULTILAYER would add the straps as pins too.
source $::env(SCRIPTS_DIR)/openroad/common/pdn_cfg.tcl

add_pdn_stripe \
    -grid stdcell_grid \
    -layer $::env(PDN_HORIZONTAL_LAYER) \
    -width $::env(PDN_HWIDTH) \
    -pitch $::env(PDN_HPITCH) \
    -offset $::env(PDN_HOFFSET) \
    -spacing $::env(PDN_HSPACING) \
    -starts_with POWER

add_pdn_connect \
    -grid stdcell_grid \
    -layers "$::env(PDN_VERTICAL_LAYER) $::env(PDN_HORIZONTAL_LAYER)"
