FROM ghcr.io/containerbase/base:15.1.20@sha256:bbf6602adbbd0c244eaa78cba5b12c3d1cbb5e8ed6309c693dbe5dc7a596cdbc

# required to test composer
# renovate: datasource=github-releases packageName=containerbase/php-prebuild
RUN install-tool php 8.6.0

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

ENV TOOL_NAME=composer

COPY bin /usr/local/bin

ARG DEBUG

RUN install-builder.sh
