# 使用官方镜像
FROM easytier/easytier:latest

# 【关键】清除原镜像自带的 ENTRYPOINT
# 否则它会将 CMD 里的内容全部塞给 easytier-core 导致报错
ENTRYPOINT []

# 暴露端口
EXPOSE 10000

# 启动命令：现在 sh 可以正常工作了，能正确读取环境变量和 $PORT
CMD ["sh", "-c", "easytier-core --ipv4 ${ET_IPV4:-10.99.0.1} --network-name ${ET_NAME} --network-secret ${ET_SECRET} --listeners ws://0.0.0.0:${PORT:-10000} --private-mode true"]
