transcript on
if {[file exists rtl_work]} {
	vdel -lib rtl_work -all
}
vlib rtl_work
vmap work rtl_work

vlog -vlog01compat -work work +incdir+E:/Hais_files/hk_251/DSP_FPGA/Lab_content/btl_2/LAB_v2_DE2 {E:/Hais_files/hk_251/DSP_FPGA/Lab_content/btl_2/LAB_v2_DE2/top_filter.v}
vlog -vlog01compat -work work +incdir+E:/Hais_files/hk_251/DSP_FPGA/Lab_content/btl_2/LAB_v2_DE2 {E:/Hais_files/hk_251/DSP_FPGA/Lab_content/btl_2/LAB_v2_DE2/FIR_pipe_filter.v}

