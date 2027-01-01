FROM ghcr.io/containerbase/base:15.1.73@sha256:c1505246f77b2e288a4e0950ac14153be44e422abdb0be3f169ed321dc580063

# required to test composer
# renovate: datasource=github-releases packageName=containerbase/php-prebuild
RUN install-tool php 8.6.1

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

ENV TOOL_NAME=composer

COPY bin /usr/local/bin

ARG DEBUG

RUN install-builder.sh
