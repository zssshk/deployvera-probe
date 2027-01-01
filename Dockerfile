FROM alpine:3.21
RUN apk add --no-cache ca-certificates python3 curl \
 && curl -fsSL -o /usr/local/bin/cf-probe https://github.com/huilang-me/cfsm-agent/releases/download/v1.1.6/cf-probe-linux-amd64 \
 && echo "c5d0887c1fb69e53bc783915dc261544d018d38686b5a265c00a15906402eaf4  /usr/local/bin/cf-probe" | sha256sum -c - \
 && chmod +x /usr/local/bin/cf-probe \
 && apk del curl
COPY entrypoint.sh /entrypoint.sh
COPY health.py /health.py
RUN chmod +x /entrypoint.sh && mkdir -p /data
EXPOSE 3000
CMD ["/entrypoint.sh"]
