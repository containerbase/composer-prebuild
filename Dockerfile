FROM ghcr.io/containerbase/base:15.1.57@sha256:76c29dd8216bfb4ba7726048bb9441bb3b2f518206e9f97614014973b4640536

# required to test composer
# renovate: datasource=github-releases packageName=containerbase/php-prebuild
RUN install-tool php 8.6.1

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

ENV TOOL_NAME=composer

COPY bin /usr/local/bin

ARG DEBUG

RUN install-builder.sh
