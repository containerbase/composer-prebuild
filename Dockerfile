FROM ghcr.io/containerbase/base:15.1.38@sha256:92ef3e0f192b70753bb8de06700bfef8ce5aadbe138b7db623418ae456749b0d

# required to test composer
# renovate: datasource=github-releases packageName=containerbase/php-prebuild
RUN install-tool php 8.6.0

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

ENV TOOL_NAME=composer

COPY bin /usr/local/bin

ARG DEBUG

RUN install-builder.sh
