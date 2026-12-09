FROM ghcr.io/containerbase/base:15.1.22@sha256:fa28ab203fe8784bedf9d17af9d08d17b7686031f52c6088cac47e208412fde9

# required to test composer
# renovate: datasource=github-releases packageName=containerbase/php-prebuild
RUN install-tool php 8.6.0

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

ENV TOOL_NAME=composer

COPY bin /usr/local/bin

ARG DEBUG

RUN install-builder.sh
