FROM ghcr.io/containerbase/base:15.1.27@sha256:a39e58ff4dab03e6ab48594052bb4d22548af97b9955f10199ad191534669360

# required to test composer
# renovate: datasource=github-releases packageName=containerbase/php-prebuild
RUN install-tool php 8.6.0

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

ENV TOOL_NAME=composer

COPY bin /usr/local/bin

ARG DEBUG

RUN install-builder.sh
