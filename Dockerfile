FROM ghcr.io/containerbase/base:15.1.63@sha256:dd49e33e614d59365bb3d712b52b0658e93484ad36f553a3b9691a064ad9fcd4

# required to test composer
# renovate: datasource=github-releases packageName=containerbase/php-prebuild
RUN install-tool php 8.6.1

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

ENV TOOL_NAME=composer

COPY bin /usr/local/bin

ARG DEBUG

RUN install-builder.sh
