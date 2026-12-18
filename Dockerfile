FROM ghcr.io/containerbase/base:15.1.45@sha256:b218bdf3eb0589f3cd082442981009d95857cb41f34d7c3d88798bcfb2ecf997

# required to test composer
# renovate: datasource=github-releases packageName=containerbase/php-prebuild
RUN install-tool php 8.6.1

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

ENV TOOL_NAME=composer

COPY bin /usr/local/bin

ARG DEBUG

RUN install-builder.sh
