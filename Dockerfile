FROM ghcr.io/containerbase/base:15.1.60@sha256:d2c74a0f7a8723464979d6f546151d0c08805bab0a61a03b9b27587bb3673126

# required to test composer
# renovate: datasource=github-releases packageName=containerbase/php-prebuild
RUN install-tool php 8.6.1

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

ENV TOOL_NAME=composer

COPY bin /usr/local/bin

ARG DEBUG

RUN install-builder.sh
