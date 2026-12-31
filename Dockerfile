FROM ghcr.io/containerbase/base:15.1.72@sha256:a4f01ad46f6bc21f1640cad588b4f777555cc30fe23620517e0724ad4b7a2ba2

# required to test composer
# renovate: datasource=github-releases packageName=containerbase/php-prebuild
RUN install-tool php 8.6.1

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

ENV TOOL_NAME=composer

COPY bin /usr/local/bin

ARG DEBUG

RUN install-builder.sh
