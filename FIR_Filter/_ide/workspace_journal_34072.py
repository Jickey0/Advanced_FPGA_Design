# 2025-09-22T19:37:19.812891200
import vitis

client = vitis.create_client()
client.set_workspace(path="HLS_Test")

vitis.dispose()

