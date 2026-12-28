FROM ghcr.io/containerbase/base:15.1.66@sha256:bfd319afafe90f25031f6dbace34fe42ff13acebe462ca28e9850aade9815da9

# required to test composer
# renovate: datasource=github-releases packageName=containerbase/php-prebuild
RUN install-tool php 8.6.1

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

ENV TOOL_NAME=composer

COPY bin /usr/local/bin

ARG DEBUG

RUN install-builder.sh
