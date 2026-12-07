FROM ghcr.io/containerbase/base:15.1.15@sha256:697fa4b0eda839342478995061babd63a4625c81f0f88590de298a5f1b229acb

# required to test composer
# renovate: datasource=github-releases packageName=containerbase/php-prebuild
RUN install-tool php 8.6.0

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

ENV TOOL_NAME=composer

COPY bin /usr/local/bin

ARG DEBUG

RUN install-builder.sh
