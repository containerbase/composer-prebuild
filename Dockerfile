FROM ghcr.io/containerbase/base:15.1.7@sha256:576ac9e89330d58414447e1979f3e937bf83e99a1f383081fa94f4c5f221592e

# required to test composer
# renovate: datasource=github-releases packageName=containerbase/php-prebuild
RUN install-tool php 8.6.0

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

ENV TOOL_NAME=composer

COPY bin /usr/local/bin

ARG DEBUG

RUN install-builder.sh
