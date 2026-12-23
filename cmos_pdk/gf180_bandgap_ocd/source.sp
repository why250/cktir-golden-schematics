** sch_path: /work/cmos_pdk/gf180_bandgap_ocd/reference.sch
**.subckt reference
*+ trim[15],trim[14],trim[13],trim[12],trim[11],trim[10],trim[9],trim[8],trim[7],trim[6],trim[5],trim[4],trim[3],trim[2],trim[1],trim[0] ena vbg ibias2_1u ibias1_250n dvdd dvss
*.ipin
*+ trim[15],trim[14],trim[13],trim[12],trim[11],trim[10],trim[9],trim[8],trim[7],trim[6],trim[5],trim[4],trim[3],trim[2],trim[1],trim[0]
*.ipin ena
*.opin vbg
*.iopin ibias2_1u
*.iopin ibias1_250n
*.iopin dvdd
*.iopin dvss
*  x1 -  bandgap_unbuffered  IS MISSING !!!!
*  x3 -  gf180mcu_ocd_ip__classab_buffer  IS MISSING !!!!
**.ends
.end
