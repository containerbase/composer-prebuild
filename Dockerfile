FROM ghcr.io/containerbase/base:15.1.50@sha256:c5ec2ef45a7059300aef296cdece64cff3bfa997d2e3ffd679a4c3df9c941b00

# required to test composer
# renovate: datasource=github-releases packageName=containerbase/php-prebuild
RUN install-tool php 8.6.1

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

ENV TOOL_NAME=composer

COPY bin /usr/local/bin

ARG DEBUG

RUN install-builder.sh
