# 使用官方镜像
FROM easytier/easytier:latest

# 清除原镜像自带的 ENTRYPOINT
ENTRYPOINT []

# 暴露端口
EXPOSE 10000

# 【关键修改】：在最后加上 --no-tun 
CMD ["sh", "-c", "easytier-core --ipv4 ${ET_IPV4:-10.99.0.1} --network-name ${ET_NAME} --network-secret ${ET_SECRET} --listeners ws://0.0.0.0:${PORT:-10000} --private-mode true --no-tun"]
