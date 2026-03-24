FROM alpine:latest

# 设置版本号
ARG VERSION=1.2.0
RUN apk add --no-cache ca-certificates wget tar

# 下载并解压 EasyTier
RUN wget https://github.com/EasyTier/EasyTier/releases/download/v${VERSION}/easytier-linux-x86_64.tar.gz \
    && tar -xzvf easytier-linux-x86_64.tar.gz \
    && mv easytier-core /usr/local/bin/ \
    && rm easytier-linux-x86_64.tar.gz

# Render 会随机分配端口，这里声明一个默认值
EXPOSE 10000

# 启动命令：监听 WebSocket 协议，关闭默认的 UDP/TCP 监听以适应 Render 环境
CMD ["sh", "-c", "easytier-core --ipv4 ${ET_IPV4:-10.99.0.1} --network-name ${ET_NAME} --network-secret ${ET_SECRET} --listeners ws://0.0.0.0:${PORT:-10000} --private-mode true"]
