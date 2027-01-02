FROM ghcr.io/containerbase/base:15.1.75@sha256:49849c38944503a2d161896e9e22656f3308e55a9c1b2f9f8df9f9f54eba9296

# required to test composer
# renovate: datasource=github-releases packageName=containerbase/php-prebuild
RUN install-tool php 8.6.1

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

ENV TOOL_NAME=composer

COPY bin /usr/local/bin

ARG DEBUG

RUN install-builder.sh
