FROM ghcr.io/containerbase/base:15.1.10@sha256:2d5b2a50b9df7535cb1bfac8cd4b16069e1dbf4260832590d7aa8e382ee8dc2c

# required to test composer
# renovate: datasource=github-releases packageName=containerbase/php-prebuild
RUN install-tool php 8.6.0

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

ENV TOOL_NAME=composer

COPY bin /usr/local/bin

ARG DEBUG

RUN install-builder.sh
