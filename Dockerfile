FROM ghcr.io/containerbase/base:15.1.0@sha256:32720b6f57f8f132f15caeff30f3cb3c359c43467a5966c43afd287595b3236c

# required to test composer
# renovate: datasource=github-releases packageName=containerbase/php-prebuild
RUN install-tool php 8.6.0

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

ENV TOOL_NAME=composer

COPY bin /usr/local/bin

ARG DEBUG

RUN install-builder.sh
