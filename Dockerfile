FROM ghcr.io/containerbase/base:15.1.51@sha256:07fff451d5a6bc60b8bdb0275056653b2ffbefe9b77a91bc7e0c08f171ed036e

# required to test composer
# renovate: datasource=github-releases packageName=containerbase/php-prebuild
RUN install-tool php 8.6.1

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

ENV TOOL_NAME=composer

COPY bin /usr/local/bin

ARG DEBUG

RUN install-builder.sh
