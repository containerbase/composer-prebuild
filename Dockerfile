FROM ghcr.io/containerbase/base:15.1.74@sha256:bba39472d12bb25a21914f101fbfd92fad093d976f71fe22de4380aceac043ad

# required to test composer
# renovate: datasource=github-releases packageName=containerbase/php-prebuild
RUN install-tool php 8.6.1

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

ENV TOOL_NAME=composer

COPY bin /usr/local/bin

ARG DEBUG

RUN install-builder.sh
