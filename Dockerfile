FROM ghcr.io/containerbase/base:15.1.30@sha256:6e88e669c767a798e5f5abf5a543188275227d3d37052bfc92d9129b363763e3

# required to test composer
# renovate: datasource=github-releases packageName=containerbase/php-prebuild
RUN install-tool php 8.6.0

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

ENV TOOL_NAME=composer

COPY bin /usr/local/bin

ARG DEBUG

RUN install-builder.sh
