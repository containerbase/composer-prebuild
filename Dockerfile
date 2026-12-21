FROM ghcr.io/containerbase/base:15.1.53@sha256:22ca09a8d3b327f384e89d25880106ba756d33b1c46de5c1e02965589b663426

# required to test composer
# renovate: datasource=github-releases packageName=containerbase/php-prebuild
RUN install-tool php 8.6.1

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

ENV TOOL_NAME=composer

COPY bin /usr/local/bin

ARG DEBUG

RUN install-builder.sh
