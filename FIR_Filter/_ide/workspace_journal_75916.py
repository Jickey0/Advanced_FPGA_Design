# 2025-09-22T19:54:24.552776500
import vitis

client = vitis.create_client()
client.set_workspace(path="HLS_Test")

vitis.dispose()

