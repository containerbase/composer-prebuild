FROM ghcr.io/containerbase/base:15.1.42@sha256:55bad2aab2c323eb7e3c72c344b33cc51fb2c991c043ea5207f5454c74ab6379

# required to test composer
# renovate: datasource=github-releases packageName=containerbase/php-prebuild
RUN install-tool php 8.6.1

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

ENV TOOL_NAME=composer

COPY bin /usr/local/bin

ARG DEBUG

RUN install-builder.sh
