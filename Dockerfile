FROM ghcr.io/containerbase/base:15.1.34@sha256:aeb0419cdff9b1cc7614dd42b640e430cbf9bf68e868ebfad4396ab2e82ed40f

# required to test composer
# renovate: datasource=github-releases packageName=containerbase/php-prebuild
RUN install-tool php 8.6.0

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

ENV TOOL_NAME=composer

COPY bin /usr/local/bin

ARG DEBUG

RUN install-builder.sh
