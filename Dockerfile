FROM ghcr.io/containerbase/base:15.1.2@sha256:2eb59855d323a61641a7880a14a3556670e899f05e9c63dbbf4a60b985987131

# required to test composer
# renovate: datasource=github-releases packageName=containerbase/php-prebuild
RUN install-tool php 8.6.0

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

ENV TOOL_NAME=composer

COPY bin /usr/local/bin

ARG DEBUG

RUN install-builder.sh
