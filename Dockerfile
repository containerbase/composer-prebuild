FROM ghcr.io/containerbase/base:15.1.62@sha256:ae7ab9e6efedb3bd8658d773b960d7c6d52e6f17eb4d7035eca4b62db2c17780

# required to test composer
# renovate: datasource=github-releases packageName=containerbase/php-prebuild
RUN install-tool php 8.6.1

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

ENV TOOL_NAME=composer

COPY bin /usr/local/bin

ARG DEBUG

RUN install-builder.sh
