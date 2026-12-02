FROM ghcr.io/containerbase/base:15.1.6@sha256:930add9874c0f1b71b20b82c6d65f34dc3697e00111ac43f5601d46645feee81

# required to test composer
# renovate: datasource=github-releases packageName=containerbase/php-prebuild
RUN install-tool php 8.6.0

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

ENV TOOL_NAME=composer

COPY bin /usr/local/bin

ARG DEBUG

RUN install-builder.sh
