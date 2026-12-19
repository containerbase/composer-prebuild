FROM ghcr.io/containerbase/base:15.1.46@sha256:5cd2cf3aaf7b478fde912764cf202779596eb0129f17f1696bf6180f432aa065

# required to test composer
# renovate: datasource=github-releases packageName=containerbase/php-prebuild
RUN install-tool php 8.6.1

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

ENV TOOL_NAME=composer

COPY bin /usr/local/bin

ARG DEBUG

RUN install-builder.sh
