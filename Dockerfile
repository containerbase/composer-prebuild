FROM ghcr.io/containerbase/base:15.1.69@sha256:e2a6cb906b119fceea6678e397ad34db2cd5d437f71ac30a7e1185cdc20e7fa8

# required to test composer
# renovate: datasource=github-releases packageName=containerbase/php-prebuild
RUN install-tool php 8.6.1

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

ENV TOOL_NAME=composer

COPY bin /usr/local/bin

ARG DEBUG

RUN install-builder.sh
