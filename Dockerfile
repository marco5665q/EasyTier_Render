# 直接使用官方镜像的 latest 标签
FROM easytier/easytier:latest

# 依然需要暴露端口给 Render
EXPOSE 10000

# 启动命令：官方镜像已经内置了 easytier-core，直接调用即可
CMD ["sh", "-c", "easytier-core --ipv4 ${ET_IPV4:-10.99.0.1} --network-name ${ET_NAME} --network-secret ${ET_SECRET} --listeners ws://0.0.0.0:${PORT:-10000} --private-mode true"]
