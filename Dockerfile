FROM alpine:3.24.4 AS alpine

COPY ./bin/genversion /tmp/genversion

RUN apk update && apk add --no-cache \
        bash \
        busybox \ 
        git \
        openssh-client \
        zlib \
        # Fix CVEs
        libcrypto3=3.5.9-r1 \
        zlib=1.4-r0; \
    mv /tmp/genversion /usr/local/bin/genversion \
    && chmod 744 /usr/local/bin/genversion \
    && mkdir /app
WORKDIR /app

ENTRYPOINT [ "/bin/bash", "/usr/local/bin/genversion" ]
