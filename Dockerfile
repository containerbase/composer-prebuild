FROM ghcr.io/containerbase/base:15.1.43@sha256:99cccf9bbd1876d33ada37cbae5891e6a0d25a4c419ebf83be51d48bbeb6d44e

# required to test composer
# renovate: datasource=github-releases packageName=containerbase/php-prebuild
RUN install-tool php 8.6.1

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

ENV TOOL_NAME=composer

COPY bin /usr/local/bin

ARG DEBUG

RUN install-builder.sh
