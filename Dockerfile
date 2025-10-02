FROM systeminit/si-mcp-server:stable

USER root
RUN apk add --no-cache \
    curl \
    ca-certificates \
    openssl \
    stunnel \
    net-tools \
    su-exec

COPY stunnel.conf /etc/stunnel/stunnel.conf
COPY tls-proxy-wrapper.sh /usr/local/bin/tls-proxy-wrapper

RUN chmod +x /usr/local/bin/tls-proxy-wrapper

ENTRYPOINT ["/usr/local/bin/tls-proxy-wrapper"]
