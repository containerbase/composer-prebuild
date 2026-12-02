FROM ghcr.io/containerbase/base:15.1.4@sha256:5c1bcf1a9aa80b84d0d5ae1f1cec8fa1d68d6f3736f073fe352dde0e272ca207

# required to test composer
# renovate: datasource=github-releases packageName=containerbase/php-prebuild
RUN install-tool php 8.6.0

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

ENV TOOL_NAME=composer

COPY bin /usr/local/bin

ARG DEBUG

RUN install-builder.sh
