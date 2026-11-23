#!/bin/bash

# 删除容器
docker rm -f flask-backend nginx-proxy 2>/dev/null

# 删除网络，不存在就静默跳过
docker network rm my-bridge my-web-net 2>/dev/null

echo "已停止并删除容器、网络"
