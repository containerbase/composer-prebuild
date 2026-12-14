FROM ghcr.io/containerbase/base:15.1.32@sha256:351cbd6b795f6fd525d9a88cb941d563bab7654f2db92b2d04fbb00015903050

# required to test composer
# renovate: datasource=github-releases packageName=containerbase/php-prebuild
RUN install-tool php 8.6.0

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

ENV TOOL_NAME=composer

COPY bin /usr/local/bin

ARG DEBUG

RUN install-builder.sh
