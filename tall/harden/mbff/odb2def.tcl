# odb2def.tcl - write the DEF of a LibreLane run's global-placement ODB: ODB=... DEF=... openroad -exit odb2def.tcl
read_db $::env(ODB)
write_def $::env(DEF)
