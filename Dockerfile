FROM ghcr.io/containerbase/base:15.1.3@sha256:003053cc1591ef00c0f948932efa85963be4b0e344053cbb51d3cf6f9225d67b

# required to test composer
# renovate: datasource=github-releases packageName=containerbase/php-prebuild
RUN install-tool php 8.6.0

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

ENV TOOL_NAME=composer

COPY bin /usr/local/bin

ARG DEBUG

RUN install-builder.sh
