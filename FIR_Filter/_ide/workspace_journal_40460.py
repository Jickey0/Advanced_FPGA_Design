# 2025-09-22T19:40:13.645891
import vitis

client = vitis.create_client()
client.set_workspace(path="HLS_Test")

vitis.dispose()

