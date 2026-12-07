FROM ghcr.io/containerbase/base:15.1.16@sha256:c6224192d4c6b3f3c418ea17d37b0f4000672bddcf273fc3d9c0d99043b9e2c5

# required to test composer
# renovate: datasource=github-releases packageName=containerbase/php-prebuild
RUN install-tool php 8.6.0

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

ENV TOOL_NAME=composer

COPY bin /usr/local/bin

ARG DEBUG

RUN install-builder.sh
