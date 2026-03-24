# 使用官方镜像
FROM easytier/easytier:latest

USER root
# 关键步骤：安装 socat（自动兼容 Debian 或 Alpine 系统）
RUN apt-get update && apt-get install -y socat || apk add --no-cache socat

# 清除自带的 ENTRYPOINT
ENTRYPOINT []

# 暴露端口
EXPOSE 10000

# 启动逻辑大改造：
# 1. 获取容器的真实内网 IP (ETH0_IP)
# 2. 用 socat 监听 Render 的端口，并将流量伪装成内网 IP 转发给 10001 端口
# 3. 让 EasyTier 监听 10001 端口，完美绕过 loopback 检查
CMD ["sh", "-c", "ETH0_IP=$(hostname -i | cut -d' ' -f1) && socat TCP6-LISTEN:${PORT:-10000},ipv6only=0,fork,reuseaddr TCP4:$ETH0_IP:10001,bind=$ETH0_IP & easytier-core --ipv4 ${ET_IPV4:-10.99.0.1} --network-name ${ET_NAME} --network-secret ${ET_SECRET} --listeners ws://0.0.0.0:10001 --private-mode true --no-tun"]
