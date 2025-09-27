# 2025-09-27T12:37:07.968896
import vitis

client = vitis.create_client()
client.set_workspace(path="HLS_Test")

comp = client.get_component(name="hls_component")
comp.run(operation="C_SIMULATION")

comp.run(operation="C_SIMULATION")

comp.run(operation="SYNTHESIS")

comp.run(operation="CO_SIMULATION")

comp.run(operation="CO_SIMULATION")

comp.run(operation="SYNTHESIS")

comp = client.clone_component(name="hls_component",new_name="FIR_V2")

comp = client.get_component(name="FIR_V2")
comp.run(operation="C_SIMULATION")

comp.run(operation="SYNTHESIS")

comp = client.clone_component(name="FIR_V2",new_name="FIR_IF_ELSE")

comp = client.get_component(name="FIR_IF_ELSE")
comp.run(operation="SYNTHESIS")

comp = client.clone_component(name="FIR_V2",new_name="FIR_Shift_Label")

comp = client.get_component(name="FIR_Shift_Label")
comp.run(operation="SYNTHESIS")

comp.run(operation="SYNTHESIS")

