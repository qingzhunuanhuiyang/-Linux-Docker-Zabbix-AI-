#!/bin/bash
set -e

echo "===== 开始清理旧容器 ====="
bash stop_clean.sh

if [ ! -d "flask-docker" ]; then
    echo "❌ 错误：找不到 flask-docker 文件夹！"
    exit 1
fi

echo "===== 创建自定义网桥 my-bridge ====="
docker network create my-bridge || true

echo "===== 构建 Flask 后端镜像 ====="
docker build -t flask-backend flask-docker/

echo "===== 5. 启动 Flask 后端容器 ====="
docker run -d \
  --name flask-backend \
  --network my-bridge \
  flask-backend

echo "===== 6. 准备 Nginx 配置 ====="

echo "===== 7. 启动 Nginx 代理容器 ====="
docker run -d \
  --name nginx-proxy \
  --network my-bridge \
  -p 8081:80 \
  -v "$HOME/proxy-nginx/conf:/etc/nginx/conf.d" \
  -v "$HOME/proxy-nginx/html:/usr/share/nginx/html" \
  nginx

sleep 1

echo -e "\n✅ 全部启动完成！"
echo "静态页面：http://127.0.0.1:8081"
echo "接口地址：http://127.0.0.1:8081/api/hello"

echo -e "\n正在测试接口……"
curl http://127.0.0.1:8081/api/hello
echo ""

