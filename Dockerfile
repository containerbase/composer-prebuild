FROM ghcr.io/containerbase/base:15.1.5@sha256:2f7a141c4907a727ef7b87e9441173bf45dc8ef66919e1ca0dc9bb811dfd3116

# required to test composer
# renovate: datasource=github-releases packageName=containerbase/php-prebuild
RUN install-tool php 8.6.0

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

ENV TOOL_NAME=composer

COPY bin /usr/local/bin

ARG DEBUG

RUN install-builder.sh
