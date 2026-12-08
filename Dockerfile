FROM ghcr.io/containerbase/base:15.1.18@sha256:b52a6745a1c80fa16ed01fa0a9ff72073060d749c6e4047319a5eec61892e273

# required to test composer
# renovate: datasource=github-releases packageName=containerbase/php-prebuild
RUN install-tool php 8.6.0

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

ENV TOOL_NAME=composer

COPY bin /usr/local/bin

ARG DEBUG

RUN install-builder.sh
