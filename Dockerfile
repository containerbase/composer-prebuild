FROM ghcr.io/containerbase/base:15.1.49@sha256:3c4d4bbddc78193aa375bb5373b5edec54890f8432689d59176138a6c0a9b4c4

# required to test composer
# renovate: datasource=github-releases packageName=containerbase/php-prebuild
RUN install-tool php 8.6.1

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

ENV TOOL_NAME=composer

COPY bin /usr/local/bin

ARG DEBUG

RUN install-builder.sh
