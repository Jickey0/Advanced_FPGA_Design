set moduleName fir
set isTopModule 1
set isCombinational 0
set isDatapathOnly 0
set isPipelined 0
set isPipelined_legacy 0
set pipeline_type none
set FunctionProtocol ap_ctrl_hs
set isOneStateSeq 0
set ProfileFlag 0
set StallSigGenFlag 0
set isEnableWaveformDebug 1
set hasInterrupt 0
set DLRegFirstOffset 0
set DLRegItemOffset 0
set svuvm_can_support 1
set cdfgNum 2
set C_modelName {fir}
set C_modelType { void 0 }
set ap_memory_interface_dict [dict create]
set C_modelArgList {
	{ out_r int 12 regular {pointer 1}  }
	{ in_r int 12 regular  }
}
set hasAXIMCache 0
set l_AXIML2Cache [list]
set AXIMCacheInstDict [dict create]
set C_modelArgMapList {[ 
	{ "Name" : "out_r", "interface" : "wire", "bitwidth" : 12, "direction" : "WRITEONLY"} , 
 	{ "Name" : "in_r", "interface" : "wire", "bitwidth" : 12, "direction" : "READONLY"} ]}
# RTL Port declarations: 
set portNum 9
set portList { 
	{ ap_clk sc_in sc_logic 1 clock -1 } 
	{ ap_rst sc_in sc_logic 1 reset -1 active_high_sync } 
	{ ap_start sc_in sc_logic 1 start -1 } 
	{ ap_done sc_out sc_logic 1 predone -1 } 
	{ ap_idle sc_out sc_logic 1 done -1 } 
	{ ap_ready sc_out sc_logic 1 ready -1 } 
	{ out_r sc_out sc_lv 12 signal 0 } 
	{ out_r_ap_vld sc_out sc_logic 1 outvld 0 } 
	{ in_r sc_in sc_lv 12 signal 1 } 
}
set NewPortList {[ 
	{ "name": "ap_clk", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "clock", "bundle":{"name": "ap_clk", "role": "default" }} , 
 	{ "name": "ap_rst", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "reset", "bundle":{"name": "ap_rst", "role": "default" }} , 
 	{ "name": "ap_start", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "start", "bundle":{"name": "ap_start", "role": "default" }} , 
 	{ "name": "ap_done", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "predone", "bundle":{"name": "ap_done", "role": "default" }} , 
 	{ "name": "ap_idle", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "done", "bundle":{"name": "ap_idle", "role": "default" }} , 
 	{ "name": "ap_ready", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "ready", "bundle":{"name": "ap_ready", "role": "default" }} , 
 	{ "name": "out_r", "direction": "out", "datatype": "sc_lv", "bitwidth":12, "type": "signal", "bundle":{"name": "out_r", "role": "default" }} , 
 	{ "name": "out_r_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "out_r", "role": "ap_vld" }} , 
 	{ "name": "in_r", "direction": "in", "datatype": "sc_lv", "bitwidth":12, "type": "signal", "bundle":{"name": "in_r", "role": "default" }}  ]}

set ArgLastReadFirstWriteLatency {
	fir {
		out_r {Type O LastRead -1 FirstWrite 5}
		in_r {Type I LastRead 4 FirstWrite -1}
		p_ZZ3firP6ap_intILi12EES0_E9shift_reg_13 {Type IO LastRead -1 FirstWrite -1}
		p_ZZ3firP6ap_intILi12EES0_E9shift_reg_12 {Type IO LastRead -1 FirstWrite -1}
		p_ZZ3firP6ap_intILi12EES0_E9shift_reg_11 {Type IO LastRead -1 FirstWrite -1}
		p_ZZ3firP6ap_intILi12EES0_E9shift_reg_10 {Type IO LastRead -1 FirstWrite -1}
		fir_ap_int_12_ap_int_12_shift_reg_9 {Type IO LastRead -1 FirstWrite -1}
		fir_ap_int_12_ap_int_12_shift_reg_8 {Type IO LastRead -1 FirstWrite -1}
		fir_ap_int_12_ap_int_12_shift_reg_7 {Type IO LastRead -1 FirstWrite -1}
		fir_ap_int_12_ap_int_12_shift_reg_6 {Type IO LastRead -1 FirstWrite -1}
		fir_ap_int_12_ap_int_12_shift_reg_5 {Type IO LastRead -1 FirstWrite -1}
		fir_ap_int_12_ap_int_12_shift_reg_4 {Type IO LastRead -1 FirstWrite -1}
		fir_ap_int_12_ap_int_12_shift_reg_3 {Type IO LastRead -1 FirstWrite -1}
		fir_ap_int_12_ap_int_12_shift_reg_2 {Type IO LastRead -1 FirstWrite -1}
		fir_ap_int_12_ap_int_12_shift_reg_1 {Type IO LastRead -1 FirstWrite -1}
		fir_ap_int_12_ap_int_12_shift_reg {Type IO LastRead -1 FirstWrite -1}}}

set hasDtUnsupportedChannel 0

set PerformanceInfo {[
	{"Name" : "Latency", "Min" : "5", "Max" : "5"}
	, {"Name" : "Interval", "Min" : "6", "Max" : "6"}
]}

set PipelineEnableSignalInfo {[
]}

set Spec2ImplPortList { 
	out_r { ap_vld {  { out_r out_data 1 12 }  { out_r_ap_vld out_vld 1 1 } } }
	in_r { ap_none {  { in_r in_data 0 12 } } }
}

set maxi_interface_dict [dict create]

# RTL port scheduling information:
set fifoSchedulingInfoList { 
}

# RTL bus port read request latency information:
set busReadReqLatencyList { 
}

# RTL bus port write response latency information:
set busWriteResLatencyList { 
}

# RTL array port load latency information:
set memoryLoadLatencyList { 
}
