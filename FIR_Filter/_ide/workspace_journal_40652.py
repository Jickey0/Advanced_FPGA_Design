# 2025-09-22T19:38:33.344693400
import vitis

client = vitis.create_client()
client.set_workspace(path="HLS_Test")

vitis.dispose()

