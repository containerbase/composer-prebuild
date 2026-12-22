FROM ghcr.io/containerbase/base:15.1.54@sha256:840600b6b59f8343b61b41572d0c69624f5a59ac9bf731bf82bebc0dd39e61bf

# required to test composer
# renovate: datasource=github-releases packageName=containerbase/php-prebuild
RUN install-tool php 8.6.1

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

ENV TOOL_NAME=composer

COPY bin /usr/local/bin

ARG DEBUG

RUN install-builder.sh
