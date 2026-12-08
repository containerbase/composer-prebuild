FROM ghcr.io/containerbase/base:15.1.17@sha256:5c4ee5348ce6f532313f78b54cb86181ad918c0e1fb4629d707c37eb51d6a069

# required to test composer
# renovate: datasource=github-releases packageName=containerbase/php-prebuild
RUN install-tool php 8.6.0

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

ENV TOOL_NAME=composer

COPY bin /usr/local/bin

ARG DEBUG

RUN install-builder.sh
