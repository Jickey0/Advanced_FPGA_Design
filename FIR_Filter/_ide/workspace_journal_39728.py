# 2025-09-22T10:29:43.962252100
import vitis

client = vitis.create_client()
client.set_workspace(path="HLS_Test")

comp = client.create_hls_component(name = "hls_component",cfg_file = ["hls_config.cfg"],template = "empty_hls_component")

comp = client.get_component(name="hls_component")
comp.run(operation="C_SIMULATION")

vitis.dispose()

vitis.dispose()

