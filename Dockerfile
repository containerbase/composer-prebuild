FROM ghcr.io/containerbase/base:15.1.25@sha256:7f58ce88c8fab3a547b4d7d2d7d310646ff65cc2a1e2f92625a6552165162c79

# required to test composer
# renovate: datasource=github-releases packageName=containerbase/php-prebuild
RUN install-tool php 8.6.0

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

ENV TOOL_NAME=composer

COPY bin /usr/local/bin

ARG DEBUG

RUN install-builder.sh
