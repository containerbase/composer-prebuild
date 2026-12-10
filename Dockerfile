FROM ghcr.io/containerbase/base:15.1.24@sha256:c2243b1841ec92f88fa672fb4d8c6a4d078a541eadd2c6654756e9deb0f20253

# required to test composer
# renovate: datasource=github-releases packageName=containerbase/php-prebuild
RUN install-tool php 8.6.0

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

ENV TOOL_NAME=composer

COPY bin /usr/local/bin

ARG DEBUG

RUN install-builder.sh
