FROM ghcr.io/containerbase/base:15.1.11@sha256:c646aa91e6b5414e26d9480a04388c3a8fbe4e8bb773c4bf73de8131e518fc0a

# required to test composer
# renovate: datasource=github-releases packageName=containerbase/php-prebuild
RUN install-tool php 8.6.0

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

ENV TOOL_NAME=composer

COPY bin /usr/local/bin

ARG DEBUG

RUN install-builder.sh
