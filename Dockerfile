FROM ghcr.io/containerbase/base:15.1.41@sha256:e396a197adf5bd64f2905bc8c567999b2c6336be80e464de1d3607400373614f

# required to test composer
# renovate: datasource=github-releases packageName=containerbase/php-prebuild
RUN install-tool php 8.6.0

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

ENV TOOL_NAME=composer

COPY bin /usr/local/bin

ARG DEBUG

RUN install-builder.sh
