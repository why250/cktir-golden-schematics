** sch_path: /work/cmos_pdk/gf180_biasgen_ocd/reference.sch
**.subckt reference avdd avss dvdd dvss ena ref_in vbg ref_sel_vbg bandgap_sink1[2],bandgap_sink1[1],bandgap_sink1[0]
*+ voltgen_sink1[2],voltgen_sink1[1],voltgen_sink1[0] voltgen_sink2[2],voltgen_sink2[1],voltgen_sink2[0] bandgap_sink1_ibias voltgen_sink1_ibias voltgen_sink2_ibias ref_sel_fine
*+ ref_sel_coarse voltgen_source_ibias voltgen_source[4],voltgen_source[3],voltgen_source[2],voltgen_source[1],voltgen_source[0]
*+ bandgap_sink2[1],bandgap_sink2[0] bandgap_sink2_ibias idac1_source_ibias idac1_source[4],idac1_source[3],idac1_source[2],idac1_source[1],idac1_source[0]
*+ idac2_source_ibias idac2_source[4],idac2_source[3],idac2_source[2],idac2_source[1],idac2_source[0]
*.iopin avdd
*.iopin avss
*.iopin dvdd
*.iopin dvss
*.ipin ena
*.ipin ref_in
*.ipin vbg
*.ipin ref_sel_vbg
*.ipin bandgap_sink1[2],bandgap_sink1[1],bandgap_sink1[0]
*.ipin voltgen_sink1[2],voltgen_sink1[1],voltgen_sink1[0]
*.ipin voltgen_sink2[2],voltgen_sink2[1],voltgen_sink2[0]
*.iopin bandgap_sink1_ibias
*.iopin voltgen_sink1_ibias
*.iopin voltgen_sink2_ibias
*.ipin ref_sel_fine
*.ipin ref_sel_coarse
*.iopin voltgen_source_ibias
*.ipin voltgen_source[4],voltgen_source[3],voltgen_source[2],voltgen_source[1],voltgen_source[0]
*.ipin bandgap_sink2[1],bandgap_sink2[0]
*.iopin bandgap_sink2_ibias
*.iopin idac1_source_ibias
*.ipin idac1_source[4],idac1_source[3],idac1_source[2],idac1_source[1],idac1_source[0]
*.iopin idac2_source_ibias
*.ipin idac2_source[4],idac2_source[3],idac2_source[2],idac2_source[1],idac2_source[0]
*  x1 -  bias_generator_fe  IS MISSING !!!!
* noconn #net1
* noconn #net2
*  x13 -  bias_generator_be0p  IS MISSING !!!!
*  x8[4],x8[3],x8[2],x8[1],x8[0] -  bias_nstack  IS MISSING !!!!
*  x9[4],x9[3],x9[2],x9[1],x9[0] -  bias_pstack  IS MISSING !!!!
* noconn #net4
* noconn #net3
*  x8 -  bias_generator_ben1um  IS MISSING !!!!
*  x3 -  bias_generator_ben1um  IS MISSING !!!!
*  x4 -  bias_generator_ben1um  IS MISSING !!!!
*  x2 -  bias_generator_ben250nm  IS MISSING !!!!
*  x5 -  bias_generator_be0p  IS MISSING !!!!
*  x6 -  bias_generator_be0p  IS MISSING !!!!
**.ends
.end
