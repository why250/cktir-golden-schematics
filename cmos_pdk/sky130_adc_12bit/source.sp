** sch_path: /work/cmos_pdk/sky130_adc_12bit/reference.sch
**.subckt reference adc_comp_out adc_in adc_ena adc_reset vdda vssa vccd vssd adc_vrefH adc_vrefL
*+ adc_dac_val[11],adc_dac_val[10],adc_dac_val[9],adc_dac_val[8],adc_dac_val[7],adc_dac_val[6],adc_dac_val[5],adc_dac_val[4],adc_dac_val[3],adc_dac_val[2],adc_dac_val[1],adc_dac_val[0] adc_trim adc_vCM adc_hold
*.opin adc_comp_out
*.ipin adc_in
*.ipin adc_ena
*.ipin adc_reset
*.iopin vdda
*.iopin vssa
*.iopin vccd
*.iopin vssd
*.iopin adc_vrefH
*.iopin adc_vrefL
*.ipin
*+ adc_dac_val[11],adc_dac_val[10],adc_dac_val[9],adc_dac_val[8],adc_dac_val[7],adc_dac_val[6],adc_dac_val[5],adc_dac_val[4],adc_dac_val[3],adc_dac_val[2],adc_dac_val[1],adc_dac_val[0]
*.iopin adc_trim
*.iopin adc_vCM
*.ipin adc_hold
*  x1 -  sky130_ef_ip__cdac3v_12bit  IS MISSING !!!!
* noconn #net1
*  x2 -  sky130_ef_ip__scomp3v  IS MISSING !!!!
**.ends
.end
